
const db = require("../database/db");
const { generateAnswer } = require("../services/ollamaService");

// Gửi dữ liệu theo định dạng SSE
const sendEvent = (res, data) => {
    res.write(`data: ${JSON.stringify(data)}\n\n`);
};

// Xử lý câu hỏi trò chuyện với AI
const chat = async (req, res) => {
    const { message, conversationId } = req.body;
    const userId = req.user.id;
    const [dbInfo] = await db.promise().query(`
        SELECT
            DATABASE() AS database_name,
            @@hostname AS hostname,
            @@port AS port,
            @@server_uuid AS server_uuid,
            @@datadir AS data_directory,
            CONNECTION_ID() AS connection_id,
            @@autocommit AS autocommit
    `);

    console.log("BACKEND DATABASE:", dbInfo);

    console.log("BACKEND DATABASE:", dbInfo);
    console.log("CHAT USER:", req.user);
    console.log("CHAT USER ID:", userId);

    if (!message || !message.trim()) {
        return res.status(400).json({
            message: "Vui lòng nhập câu hỏi"
        });
    }

    const question = message.trim();

    try {
        // Kiểm tra hoặc tạo cuộc trò chuyện
        let currentConversationId;

        if (conversationId) {
            const id = Number(conversationId);

            if (!Number.isInteger(id) || id <= 0) {
                return res.status(400).json({
                    message: "ID cuộc trò chuyện không hợp lệ"
                });
            }

            const [conversations] = await db.promise().query(
                `SELECT id
                 FROM chat_conversations
                 WHERE id = ? AND user_id = ?`,
                [id, userId]
            );

            if (conversations.length === 0) {
                return res.status(404).json({
                    message: "Không tìm thấy cuộc trò chuyện"
                });
            }

            currentConversationId = id;

        } else {
            // Tạo cuộc trò chuyện mới
            const [result] = await db.promise().query(
                `INSERT INTO chat_conversations
                 (user_id, title)
                 VALUES (?, ?)`,
                [userId, question.substring(0, 250)]
            );
            console.log("CREATED CONVERSATION ID:", result.insertId);

            currentConversationId = result.insertId;
        }

        // Lưu câu hỏi của người dùng
        await db.promise().query(
            `INSERT INTO chat_messages
             (conversation_id, role, content)
             VALUES (?, 'user', ?)`,
            [currentConversationId, question]
        );
        console.log("SAVED USER MESSAGE:", currentConversationId);
        const [savedConversations] = await db.promise().query(
            "SELECT * FROM chat_conversations WHERE id = ?",
            [currentConversationId]
        );

        const [savedMessages] = await db.promise().query(
            "SELECT * FROM chat_messages WHERE conversation_id = ?",
            [currentConversationId]
        );

        console.log("CHECK CONVERSATION:", savedConversations);
        console.log("CHECK MESSAGES:", savedMessages);

        // Thiết lập kết nối Streaming
        res.setHeader("Content-Type", "text/event-stream; charset=utf-8");
        res.setHeader("Cache-Control", "no-cache, no-transform");
        res.setHeader("Connection", "keep-alive");
        res.flushHeaders();

        const dbStart = Date.now();

        // Tách từ khóa tìm kiếm
        const stopWords = [
            "là", "gì", "của", "và", "có", "như", "thế", "nào",
            "cho", "biết", "về", "trong", "một", "những", "các"
        ];

        const keywords = question
            .replace(/[?!.,;:]/g, "")
            .split(/\s+/)
            .filter(word => word.length >= 2)
            .filter(word => !stopWords.includes(word.toLowerCase()));

        let knowledge = [];

        // Tìm kiến thức trong MySQL
        if (keywords.length > 0) {
            const conditions = keywords
                .map(() => "(kc.title LIKE ? OR kc.content LIKE ?)")
                .join(" OR ");

            const values = keywords.flatMap(word => [
                `%${word}%`,
                `%${word}%`
            ]);

            const sql = `
                SELECT
                    kc.title,
                    kc.content,
                    ks.source_name,
                    ks.source_url
                FROM knowledge_chunks kc
                JOIN knowledge_sources ks
                    ON kc.source_id = ks.id
                WHERE ${conditions}
                LIMIT 5
            `;

            knowledge = await new Promise((resolve, reject) => {
                db.query(sql, values, (err, results) => {
                    if (err) reject(err);
                    else resolve(results);
                });
            });
        }

        console.log(
            "Thời gian tìm MySQL:",
            ((Date.now() - dbStart) / 1000).toFixed(2),
            "giây"
        );

        // Chuẩn bị kiến thức cho Qwen
        const context = knowledge.map((item, index) => `
            Kiến thức ${index + 1}: ${item.title}
            Nội dung: ${item.content}
            Nguồn: ${item.source_name}
            Đường dẫn: ${item.source_url}
        `).join("\n");

        const prompt = `
            Câu hỏi của người dùng: ${question}

            Kiến thức tìm được trong cơ sở dữ liệu:
            ${context || "Không tìm thấy kiến thức liên quan trong cơ sở dữ liệu."}

            Hãy trả lời bằng tiếng Việt, dễ hiểu và đúng trọng tâm.
            Ưu tiên sử dụng kiến thức được cung cấp.
            Không tự bịa ra dữ kiện hoặc nguồn tham khảo.
            Nếu dữ liệu không đủ để trả lời chính xác, hãy nói rõ điều đó.
            Nếu sử dụng kiến thức được cung cấp, hãy nêu tên nguồn tham khảo.
        `;

        // Gửi token đến website và nhận toàn bộ câu trả lời
        const aiStart = Date.now();

        const answer = await generateAnswer(prompt, (token) => {
            if (!res.destroyed) {
                sendEvent(res, {
                    type: "token",
                    content: token
                });
            }
        });

        console.log(
            "Thời gian Qwen:",
            ((Date.now() - aiStart) / 1000).toFixed(2),
            "giây"
        );

        // Lưu câu trả lời của AI
        if (answer && answer.trim()) {
            await db.promise().query(
                `INSERT INTO chat_messages
                 (conversation_id, role, content)
                 VALUES (?, 'assistant', ?)`,
                [currentConversationId, answer]
            );
        }

        // Cập nhật thời gian hoạt động
        await db.promise().query(
            `UPDATE chat_conversations
             SET updated_at = CURRENT_TIMESTAMP
             WHERE id = ? AND user_id = ?`,
            [currentConversationId, userId]
        );

        // Báo hoàn thành và gửi nguồn tham khảo
        if (!res.destroyed) {
            sendEvent(res, {
                type: "done",
                conversationId: currentConversationId,
                sources: knowledge.map(item => ({
                    name: item.source_name,
                    url: item.source_url
                }))
            });

            res.end();
        }

    } catch (error) {
        console.error("Lỗi xử lý Chat AI:", error);

        if (!res.headersSent) {
            return res.status(500).json({
                message: "Không thể xử lý câu hỏi. Vui lòng thử lại."
            });
        }

        if (!res.destroyed && !res.writableEnded) {
            sendEvent(res, {
                type: "error",
                message: "Không thể xử lý câu hỏi. Vui lòng thử lại."
            });

            res.end();
        }
    }
};

module.exports = { chat };

// LẤY DANH SÁCH CUỘC TRÒ CHUYỆN

const getConversations = async (req, res) => {
    try {
        const userId = req.user.id;

        const [conversations] = await db.promise().query(
            `SELECT
                id,
                title,
                created_at,
                updated_at
             FROM chat_conversations
             WHERE user_id = ?
             ORDER BY updated_at DESC`,
            [userId]
        );

        res.status(200).json({
            success: true,
            conversations
        });

    } catch (error) {
        console.error("Lỗi lấy lịch sử trò chuyện:", error.message);

        res.status(500).json({
            success: false,
            message: "Không thể lấy lịch sử trò chuyện"
        });
    }
};

// LẤY TIN NHẮN CỦA MỘT CUỘC TRÒ CHUYỆN

const getMessages = async (req, res) => {
    try {
        const userId = req.user.id;
        const conversationId = Number(req.params.id);

        if (!Number.isInteger(conversationId) || conversationId <= 0) {
            return res.status(400).json({
                success: false,
                message: "ID cuộc trò chuyện không hợp lệ"
            });
        }

        // Kiểm tra quyền sở hữu cuộc trò chuyện
        const [conversations] = await db.promise().query(
            `SELECT id, title, created_at, updated_at
             FROM chat_conversations
             WHERE id = ? AND user_id = ?`,
            [conversationId, userId]
        );

        if (conversations.length === 0) {
            return res.status(404).json({
                success: false,
                message: "Không tìm thấy cuộc trò chuyện"
            });
        }

        // Lấy toàn bộ tin nhắn
        const [messages] = await db.promise().query(
            `SELECT
                id,
                role,
                content,
                created_at
             FROM chat_messages
             WHERE conversation_id = ?
             ORDER BY id ASC`,
            [conversationId]
        );

        res.status(200).json({
            success: true,
            conversation: conversations[0],
            messages
        });

    } catch (error) {
        console.error("Lỗi lấy tin nhắn:", error.message);

        res.status(500).json({
            success: false,
            message: "Không thể tải tin nhắn"
        });
    }
};

// XUẤT CÁC HÀM XỬ LÝ

module.exports = {
    chat,
    getConversations,
    getMessages
};
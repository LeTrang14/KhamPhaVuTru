
const db = require("../database/db");
const { generateAnswer } = require("../services/ollamaService");

// Xử lý câu hỏi trò chuyện với AI
const chat = async (req, res) => {
    const { message } = req.body;

    if (!message || !message.trim()) {
        return res.status(400).json({
            message: "Vui lòng nhập câu hỏi"
        });
    }

    try {
        const question = message.trim();

        // Tách từ khóa để tìm kiến thức liên quan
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
                    if (err) {
                        reject(err);
                    } else {
                        resolve(results);
                    }
                });
            });
        }

        // Chuẩn bị nội dung kiến thức gửi cho AI
        const context = knowledge.map((item, index) => {
            return `
                Kiến thức ${index + 1}: ${item.title}
                Nội dung: ${item.content}
                Nguồn: ${item.source_name}
                Đường dẫn: ${item.source_url}
            `;
        }).join("\n");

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

        // Gửi câu hỏi và kiến thức cho Qwen
        const reply = await generateAnswer(prompt);

        res.status(200).json({
            reply,
            sources: knowledge.map(item => ({
                name: item.source_name,
                url: item.source_url
            }))
        });

    } catch (error) {
        console.error("Lỗi xử lý Chat AI:", error.message);

        res.status(500).json({
            message: "Không thể xử lý câu hỏi. Vui lòng thử lại."
        });
    }
};

// Xuất hàm xử lý
module.exports = {
    chat
};

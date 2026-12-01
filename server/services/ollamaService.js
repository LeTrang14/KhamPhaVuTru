
const OLLAMA_URL = "http://localhost:11434/api/chat";
const MODEL_NAME = "qwen3:4b-instruct";

// Gửi câu hỏi đến Qwen và nhận câu trả lời theo từng token
const generateAnswer = async (question, onToken) => {
    try {
        const response = await fetch(OLLAMA_URL, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                model: MODEL_NAME,
                messages: [
                    {
                        role: "system",
                        content: "Bạn là trợ lý AI chuyên giải đáp các câu hỏi về thiên văn học và vũ trụ. Hãy trả lời bằng tiếng Việt, chính xác, dễ hiểu."
                    },
                    {
                        role: "user",
                        content: question
                    }
                ],
                stream: true,
                options: {
                    num_predict: 2048,
                    temperature: 0.5
                }
            })
        });

        if (!response.ok) {
            throw new Error("Không thể kết nối với mô hình Qwen.");
        }

        if (!response.body) {
            throw new Error("Ollama không trả về dữ liệu streaming.");
        }

        const reader = response.body.getReader();
        const decoder = new TextDecoder();

        let buffer = "";
        let fullAnswer = "";

        while (true) {
            const { value, done } = await reader.read();

            if (done) break;

            buffer += decoder.decode(value, { stream: true });

            const lines = buffer.split("\n");
            buffer = lines.pop() || "";

            for (const line of lines) {
                if (!line.trim()) continue;

                const data = JSON.parse(line);

                if (data.message?.content) {
                    const token = data.message.content;

                    fullAnswer += token;

                    // Gửi token ngay khi nhận được
                    if (onToken) {
                        onToken(token);
                    }
                }

                if (data.done) {
                    console.log("Lý do kết thúc:", data.done_reason);
                    console.log("Token đầu vào:", data.prompt_eval_count);
                    console.log("Token đầu ra:", data.eval_count);
                    console.log(
                        "Thời gian xử lý:",
                        (data.total_duration / 1e9).toFixed(2),
                        "giây"
                    );
                }
            }
        }

        // Xử lý dữ liệu còn lại trong buffer
        buffer += decoder.decode();

        if (buffer.trim()) {
            const data = JSON.parse(buffer);

            if (data.message?.content) {
                fullAnswer += data.message.content;

                if (onToken) {
                    onToken(data.message.content);
                }
            }
        }

        return fullAnswer;

    } catch (error) {
        console.error("Lỗi Ollama:", error.message);
        throw error;
    }
};

module.exports = {
    generateAnswer
};

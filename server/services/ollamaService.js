
const OLLAMA_URL = "http://localhost:11434/api/chat";
const MODEL_NAME = "qwen3:4b";

// Gửi câu hỏi đến mô hình Qwen
const generateAnswer = async (question) => {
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
                stream: false,
                options: {
                    num_predict: 250,
                    temperature: 0.7
                }
            })
        });

        if (!response.ok) {
            throw new Error("Không thể kết nối với mô hình Qwen.");
        }

        const data = await response.json();

        return data.message.content;

    } catch (error) {
        console.error("Lỗi Ollama:", error.message);
        throw error;
    }
};

// Xuất hàm xử lý
module.exports = {
    generateAnswer
};


import UIManager from "./UIManager.js";

class AIChatbot {
    constructor() {
        this.ui = new UIManager();
        this.isLoading = false;

        this.init();
    }

    init() {
        this.ui.chatForm.addEventListener("submit", (event) => {
            event.preventDefault();
            this.sendMessage();
        });
    }

    async sendMessage() {
        const question = this.ui.chatInput.value.trim();

        if (!question || this.isLoading) {
            return;
        }

        // Hiển thị câu hỏi của người dùng
        this.ui.addMessage(question, "user");
        this.ui.clearInput();
        this.ui.setLoading(true);
        this.isLoading = true;

        try {
            const response = await fetch("http://localhost:3000/api/chat", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    message: question
                })
            });

            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.message || "Không thể nhận câu trả lời.");
            }

            this.ui.addMessage(data.reply, "bot");

        } catch (error) {
            console.error("Chat AI Error:", error);

            this.ui.addMessage(
                "Xin lỗi, hiện tại mình chưa thể trả lời. Bạn hãy thử lại sau nhé!",
                "bot"
            );

        } finally {
            this.ui.setLoading(false);
            this.isLoading = false;
            this.ui.chatInput.focus();
        }
    }
}

new AIChatbot();

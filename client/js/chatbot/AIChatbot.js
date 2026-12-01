
import UIManager from "./UIManager.js";

class AIChatbot {
    constructor() {
        this.ui = new UIManager();
        this.isLoading = false;

        // ID cuộc trò chuyện hiện tại
        this.conversationId = null;

        this.init();
    }

    init() {
        // Gửi câu hỏi
        this.ui.chatForm.addEventListener("submit", (event) => {
            event.preventDefault();
            this.sendMessage();
        });

        // Mở chat: tải lịch sử
        this.ui.onChatOpen = () => {
            this.loadConversations();
        };

        // Tạo cuộc trò chuyện mới
        this.ui.onNewChat = () => {
            this.createNewChat();
        };

        // Chọn cuộc trò chuyện cũ
        this.ui.onConversationSelect = (id) => {
            this.loadConversation(id);
        };
    }

    // Lấy token đăng nhập
    getToken() {
        return localStorage.getItem("token");
    }

    // Tải danh sách cuộc trò chuyện
    async loadConversations() {
        const token = this.getToken();

        if (!token) {
            this.ui.chatHistoryList.innerHTML =
                '<p class="history-empty">Vui lòng đăng nhập để xem lịch sử.</p>';
            return;
        }

        this.ui.showHistoryLoading();

        try {
            const response = await fetch(
                "http://localhost:3000/api/chat/conversations",
                {
                    headers: {
                        "Authorization": `Bearer ${token}`
                    }
                }
            );

            if (!response.ok) {
                throw new Error("Không thể tải lịch sử trò chuyện.");
            }

            const data = await response.json();

            this.ui.renderConversations(
                data.conversations,
                this.conversationId
            );

        } catch (error) {
            console.error("Load Conversations Error:", error);

            this.ui.chatHistoryList.innerHTML =
                '<p class="history-empty">Không thể tải lịch sử trò chuyện.</p>';
        }
    }

    // Tải tin nhắn của một cuộc trò chuyện
    async loadConversation(id) {
        if (this.isLoading) return;

        const token = this.getToken();

        if (!token) return;

        try {
            const response = await fetch(
                `http://localhost:3000/api/chat/conversations/${id}/messages`,
                {
                    headers: {
                        "Authorization": `Bearer ${token}`
                    }
                }
            );

            if (!response.ok) {
                throw new Error("Không thể tải nội dung cuộc trò chuyện.");
            }

            const data = await response.json();

            this.conversationId = data.conversation.id;

            // Hiển thị tin nhắn cũ
            this.ui.renderMessages(data.messages);

            // Đánh dấu cuộc trò chuyện đang chọn
            await this.loadConversations();

        } catch (error) {
            console.error("Load Messages Error:", error);
            alert("Không thể tải cuộc trò chuyện này.");
        }
    }

    // Tạo cuộc trò chuyện mới
    createNewChat() {
        if (this.isLoading) return;

        // Bắt đầu cuộc trò chuyện mới
        this.conversationId = null;

        // Xóa tin nhắn đang hiển thị, không xóa lịch sử
        this.ui.showWelcomeMessage();

        // Giữ nguyên danh sách lịch sử bên trái
        this.ui.renderConversations(
            this.ui.currentConversations || [],
            null
        );

        this.ui.chatInput.focus();
    }

    // Gửi câu hỏi đến AI
    async sendMessage() {
        const question = this.ui.chatInput.value.trim();

        if (!question || this.isLoading) {
            return;
        }

        const token = this.getToken();

        if (!token) {
            alert("Vui lòng đăng nhập để sử dụng Chat AI.");
            return;
        }

        this.ui.addMessage(question, "user");
        this.ui.clearInput();
        this.ui.setLoading(true);

        this.isLoading = true;

        const botMessage = this.ui.addMessage("", "bot");

        try {
            const response = await fetch(
                "http://localhost:3000/api/chat",
                {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json",
                        "Authorization": `Bearer ${token}`
                    },
                    body: JSON.stringify({
                        message: question,
                        conversationId: this.conversationId
                    })
                }
            );

            if (!response.ok) {
                const errorData = await response.json();

                throw new Error(
                    errorData.message || "Không thể nhận câu trả lời."
                );
            }

            if (!response.body) {
                throw new Error("Trình duyệt không hỗ trợ Streaming.");
            }

            const reader = response.body.getReader();
            const decoder = new TextDecoder();

            let buffer = "";

            // Xử lý từng sự kiện SSE
            const processEvent = (event) => {
                const line = event
                    .split("\n")
                    .find(item => item.startsWith("data: "));

                if (!line) return;

                const data = JSON.parse(line.slice(6));

                if (data.type === "token") {
                    botMessage.textContent += data.content;
                    this.ui.scrollToBottom();
                }

                if (data.type === "done") {
                    this.conversationId = data.conversationId;
                }

                if (data.type === "error") {
                    throw new Error(data.message);
                }
            };

            // Nhận dữ liệu Streaming
            while (true) {
                const { value, done } = await reader.read();

                if (done) break;

                buffer += decoder.decode(value, { stream: true });

                const events = buffer.split("\n\n");
                buffer = events.pop() || "";

                for (const event of events) {
                    if (event.trim()) {
                        processEvent(event);
                    }
                }
            }

            // Xử lý dữ liệu còn lại
            buffer += decoder.decode();

            if (buffer.trim()) {
                processEvent(buffer);
            }

            if (!botMessage.textContent.trim()) {
                botMessage.textContent =
                    "Xin lỗi, AI chưa tạo được câu trả lời.";
            }

        } catch (error) {
            console.error("Chat AI Error:", error);

            if (!botMessage.textContent.trim()) {
                botMessage.textContent =
                    "Xin lỗi, hiện tại mình chưa thể trả lời. Bạn hãy thử lại sau nhé!";
            } else {
                botMessage.textContent +=
                    "\n\n[Đã xảy ra lỗi khi nhận câu trả lời.]";
            }

        } finally {
            this.ui.setLoading(false);
            this.isLoading = false;
            this.ui.chatInput.focus();

            // Cập nhật lịch sử sau khi gửi câu hỏi
            if (this.conversationId) {
                await this.loadConversations();
            }
        }
    }
}

new AIChatbot();

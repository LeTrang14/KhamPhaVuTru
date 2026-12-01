
class UIManager {

    constructor() {
        this.chatToggle = document.getElementById("chat-toggle");
        this.chatContainer = document.getElementById("chat-container");
        this.chatClose = document.getElementById("chat-close");

        this.chatMessages = document.getElementById("chat-messages");
        this.chatForm = document.getElementById("chat-form");
        this.chatInput = document.getElementById("chat-input");
        this.chatSend = document.getElementById("chat-send");

        // Các thành phần lịch sử chat
        this.chatHistoryList = document.getElementById("chat-history-list");
        this.newChatButton = document.getElementById("new-chat-button");

        // Các hàm xử lý sẽ được AIChatbot đăng ký
        this.onChatOpen = null;
        this.onNewChat = null;
        this.onConversationSelect = null;

        this.init();
    }

    // Khởi tạo sự kiện giao diện
    init() {
        this.chatToggle.addEventListener("click", () => {
            this.openChat();
        });

        this.chatClose.addEventListener("click", () => {
            this.closeChat();
        });

        this.newChatButton.addEventListener("click", () => {
            if (this.onNewChat) {
                this.onNewChat();
            }
        });

        this.chatHistoryList.addEventListener("click", (event) => {
            const item = event.target.closest(".history-item");

            if (!item) return;

            const conversationId = Number(item.dataset.id);

            if (this.onConversationSelect) {
                this.onConversationSelect(conversationId);
            }
        });
    }

    // Mở khung chat
    openChat() {
        this.chatContainer.classList.add("active");
        this.chatInput.focus();

        if (this.onChatOpen) {
            this.onChatOpen();
        }
    }

    // Đóng khung chat
    closeChat() {
        this.chatContainer.classList.remove("active");
    }

    // Hiển thị tin nhắn
    addMessage(message, sender) {
        const messageElement = document.createElement("div");

        if (sender === "user") {
            messageElement.className = "user-message";
        } else {
            messageElement.className = "bot-message";
        }

        messageElement.textContent = message;

        this.chatMessages.appendChild(messageElement);

        this.scrollToBottom();

        return messageElement;
    }

    // Xóa toàn bộ tin nhắn
    clearMessages() {
        this.chatMessages.innerHTML = "";
    }

    // Hiển thị tin nhắn chào mừng
    showWelcomeMessage() {
        this.clearMessages();

        this.addMessage(
            "Xin chào! Mình là trợ lý vũ trụ.\nBạn muốn khám phá điều gì?",
            "bot"
        );
    }

    // Hiển thị danh sách cuộc trò chuyện
    renderConversations(conversations, activeId = null) {
        this.chatHistoryList.innerHTML = "";
        this.currentConversations = conversations || [];

        if (!conversations || conversations.length === 0) {
            const emptyMessage = document.createElement("p");

            emptyMessage.className = "history-empty";
            emptyMessage.textContent = "Chưa có cuộc trò chuyện nào.";

            this.chatHistoryList.appendChild(emptyMessage);
            return;
        }

        conversations.forEach((conversation) => {
            const button = document.createElement("button");

            button.type = "button";
            button.className = "history-item";
            button.dataset.id = conversation.id;

            button.textContent =
                conversation.title || "Cuộc trò chuyện mới";

            if (Number(conversation.id) === Number(activeId)) {
                button.classList.add("active");
            }

            this.chatHistoryList.appendChild(button);
        });
    }

    // Hiển thị tin nhắn của cuộc trò chuyện cũ
    renderMessages(messages) {
        this.clearMessages();

        messages.forEach((message) => {
            const sender =
                message.role === "user" ? "user" : "bot";

            this.addMessage(message.content, sender);
        });

        this.scrollToBottom();
    }

    // Hiển thị trạng thái đang tải lịch sử
    showHistoryLoading() {
        this.chatHistoryList.innerHTML = "";

        const loadingMessage = document.createElement("p");
        loadingMessage.className = "history-empty";
        loadingMessage.textContent = "Đang tải lịch sử...";

        this.chatHistoryList.appendChild(loadingMessage);
    }

    // Cuộn xuống tin nhắn cuối cùng
    scrollToBottom() {
        this.chatMessages.scrollTop =
            this.chatMessages.scrollHeight;
    }

    // Xóa nội dung ô nhập
    clearInput() {
        this.chatInput.value = "";
    }

    // Khóa nút gửi khi đang xử lý
    setLoading(isLoading) {
        this.chatSend.disabled = isLoading;
        this.chatInput.disabled = isLoading;

        this.chatSend.textContent = isLoading ? "..." : "Gửi";
    }
}

export default UIManager;

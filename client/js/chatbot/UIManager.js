
class UIManager {

    constructor() {
        this.chatToggle = document.getElementById("chat-toggle");
        this.chatContainer = document.getElementById("chat-container");
        this.chatClose = document.getElementById("chat-close");
        this.chatMessages = document.getElementById("chat-messages");
        this.chatForm = document.getElementById("chat-form");
        this.chatInput = document.getElementById("chat-input");
        this.chatSend = document.getElementById("chat-send");

        this.init();
    }

    // Khoi tao cac su kien giao dien
    init() {
        this.chatToggle.addEventListener("click", () => {
            this.openChat();
        });

        this.chatClose.addEventListener("click", () => {
            this.closeChat();
        });
    }

    // Mo khung chat
    openChat() {
        this.chatContainer.classList.add("active");
        this.chatInput.focus();
    }

    // Dong khung chat
    closeChat() {
        this.chatContainer.classList.remove("active");
    }

    // Hien thi tin nhan
    addMessage(message, sender) {
        const messageElement = document.createElement("div");

        if (sender === "user") {
            messageElement.className = "user-message";
        } else {
            messageElement.className = "bot-message";
        }

        messageElement.textContent = message;

        this.chatMessages.appendChild(messageElement);

        // Tu dong cuon xuong tin nhan moi
        this.chatMessages.scrollTop = this.chatMessages.scrollHeight;
    }

    // Xoa noi dung o nhap
    clearInput() {
        this.chatInput.value = "";
    }

    // Khoa nut gui khi dang xu ly
    setLoading(isLoading) {
        this.chatSend.disabled = isLoading;
        this.chatInput.disabled = isLoading;

        this.chatSend.textContent = isLoading ? "..." : "Gửi";
    }
}

export default UIManager;

const express = require("express");
const router = express.Router();

const {
    chat,
    getConversations,
    getMessages
} = require("../controllers/chatController");

const authMiddleware = require("../middleware/authMiddleware");

// Gửi câu hỏi đến AI (yêu cầu đăng nhập)
router.post("/", authMiddleware, chat);

// Lấy danh sách cuộc trò chuyện
router.get("/conversations", authMiddleware, getConversations);

// Lấy tin nhắn của một cuộc trò chuyện
router.get(
    "/conversations/:id/messages",
    authMiddleware,
    getMessages
);

module.exports = router;
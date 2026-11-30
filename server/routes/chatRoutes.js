
const express = require("express");
const router = express.Router();

const { chat } = require("../controllers/chatController");

// Gửi câu hỏi đến AI
router.post("/", chat);

module.exports = router;

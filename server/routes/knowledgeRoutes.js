
const express = require("express");
const router = express.Router();

const {
    searchKnowledge
} = require("../controllers/knowledgeController");

// Tìm kiếm kiến thức
router.get("/search", searchKnowledge);

module.exports = router;

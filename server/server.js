const express = require("express");
const cors = require("cors");

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Kết nối các API tài khoản
const authRoutes = require("./routes/authRoutes");
app.use("/api/auth", authRoutes);
const celestialRoutes = require("./routes/celestialRoutes");
app.use("/api/celestial-bodies", celestialRoutes);
const knowledgeRoutes = require("./routes/knowledgeRoutes");
app.use("/api/knowledge", knowledgeRoutes);
const chatRoutes = require("./routes/chatRoutes");
app.use("/api/chat", chatRoutes);

// Trang kiểm tra Server
app.get("/", (req, res) => {
    res.send("Chao mung den voi Khong Gian Vu Tru!");
});

// Khoi dong Server
app.listen(PORT, () => {
    console.log(`Server dang chay tai http://localhost:${PORT}`);
});

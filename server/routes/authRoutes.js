const express = require("express");
const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");
const db = require("../database/db");

const router = express.Router();

// API đăng ký tài khoản
router.post("/register", async (req, res) => {
    try {
        const { fullname, username, email, password } = req.body;

        // Kiểm tra dữ liệu
        if (!fullname || !username || !email || !password) {
            return res.status(400).json({
                success: false,
                message: "Vui lòng nhập đầy đủ thông tin!"
            });
        }

        // Kiểm tra tài khoản hoặc email đã tồn tại
        const [existingUsers] = await db.promise().query(
            "SELECT id FROM users WHERE username = ? OR email = ?",
            [username, email]
        );

        if (existingUsers.length > 0) {
            return res.status(409).json({
                success: false,
                message: "Tên đăng nhập hoặc email đã tồn tại!"
            });
        }

        // Mã hóa mật khẩu
        const hashedPassword = await bcrypt.hash(password, 10);

        // Lưu tài khoản vào Database
        await db.promise().query(
            `INSERT INTO users (fullname, username, email, password)
             VALUES (?, ?, ?, ?)`,
            [fullname, username, email, hashedPassword]
        );

        return res.status(201).json({
            success: true,
            message: "Đăng ký tài khoản thành công!"
        });

    } catch (error) {
        console.error("Lỗi đăng ký:", error);

        return res.status(500).json({
            success: false,
            message: "Lỗi máy chủ, vui lòng thử lại!"
        });
    }
});

// API đăng nhập tài khoản

// API đăng nhập tài khoản
router.post("/login", async (req, res) => {
    try {
        const { username, password } = req.body;

        if (!username || !password) {
            return res.status(400).json({
                success: false,
                message: "Vui lòng nhập đầy đủ thông tin!"
            });
        }

        const [users] = await db.promise().query(
            `SELECT id, fullname, username, email, password
             FROM users
             WHERE username = ? OR email = ?`,
            [username, username]
        );

        if (users.length === 0) {
            return res.status(401).json({
                success: false,
                message: "Tài khoản hoặc mật khẩu không chính xác!"
            });
        }

        const user = users[0];

        const isMatch = await bcrypt.compare(password, user.password);

        if (!isMatch) {
            return res.status(401).json({
                success: false,
                message: "Tài khoản hoặc mật khẩu không chính xác!"
            });
        }

        // Tạo JWT cho người dùng
        const token = jwt.sign(
            {
                id: user.id,
                username: user.username
            },
            process.env.JWT_SECRET,
            {
                expiresIn: "7d"
            }
        );

        return res.status(200).json({
            success: true,
            message: "Đăng nhập thành công!",
            token: token,
            user: {
                id: user.id,
                fullname: user.fullname,
                username: user.username,
                email: user.email
            }
        });

    } catch (error) {
        console.error("Lỗi đăng nhập:", error);

        return res.status(500).json({
            success: false,
            message: "Lỗi máy chủ, vui lòng thử lại!"
        });
    }
});

module.exports = router;
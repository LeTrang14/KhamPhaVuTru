
const jwt = require("jsonwebtoken");

// Xác thực JWT
const authMiddleware = (req, res, next) => {
    try {
        // Lấy token từ Header
        const authHeader = req.headers.authorization;

        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return res.status(401).json({
                success: false,
                message: "Vui lòng đăng nhập để tiếp tục!"
            });
        }

        const token = authHeader.split(" ")[1];

        // Xác minh token
        const decoded = jwt.verify(
            token,
            process.env.JWT_SECRET
        );

        // Lưu thông tin người dùng vào request
        req.user = decoded;

        next();

    } catch (error) {
        return res.status(401).json({
            success: false,
            message: "Phiên đăng nhập không hợp lệ hoặc đã hết hạn!"
        });
    }
};

module.exports = authMiddleware;

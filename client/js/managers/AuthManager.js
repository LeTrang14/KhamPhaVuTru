
/* =========================================
   QUAN LY TAI KHOAN
========================================= */

class AuthManager {

    // Kiem tra du lieu dang ky
    static validateRegister(data) {

        const {
            fullname,
            username,
            email,
            password,
            confirmPassword
        } = data;

        if (!fullname || !username || !email ||
            !password || !confirmPassword) {
            return {
                success: false,
                message: "Vui lòng nhập đầy đủ thông tin!"
            };
        }

        if (fullname.trim().length < 2) {
            return {
                success: false,
                message: "Họ và tên phải có ít nhất 2 ký tự!"
            };
        }

        if (!/^[a-zA-Z0-9_]{3,20}$/.test(username)) {
            return {
                success: false,
                message: "Tên đăng nhập phải từ 3-20 ký tự, chỉ gồm chữ, số và dấu gạch dưới!"
            };
        }

        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!emailRegex.test(email)) {
            return {
                success: false,
                message: "Địa chỉ email không hợp lệ!"
            };
        }

        if (password.length < 8) {
            return {
                success: false,
                message: "Mật khẩu phải có ít nhất 8 ký tự!"
            };
        }

        if (password !== confirmPassword) {
            return {
                success: false,
                message: "Mật khẩu xác nhận không khớp!"
            };
        }

        return {
            success: true,
            message: "Thông tin hợp lệ!"
        };
    }


    // Kiem tra du lieu dang nhap
    static validateLogin(data) {

        const { username, password } = data;

        if (!username || !password) {
            return {
                success: false,
                message: "Vui lòng nhập tên đăng nhập và mật khẩu!"
            };
        }

        return {
            success: true,
            message: "Thông tin hợp lệ!"
        };
    }
    // Lấy thông tin người dùng đang đăng nhập
    static getCurrentUser() {
        const user = localStorage.getItem("currentUser");
        return user ? JSON.parse(user) : null;
    }

    // Lấy JWT
    static getToken() {
        return localStorage.getItem("token");
    }

    // Kiểm tra trạng thái đăng nhập
    static isLoggedIn() {
        return this.getCurrentUser() !== null && this.getToken() !== null;
    }

    // Đăng xuất
    static logout() {
        localStorage.removeItem("currentUser");
        localStorage.removeItem("token");
    }

}

export default AuthManager;


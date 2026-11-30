
const db = require("../database/db");

// Lấy danh sách tất cả thiên thể
const getAllCelestialBodies = (req, res) => {
    const sql = `
        SELECT
            id,
            name_vi,
            name_en,
            alternative_names,
            body_type,
            description,
            parent_body_id,
            discovery_date,
            discovery_details,
            diameter_km,
            mass_kg,
            average_distance_km,
            orbital_period_days,
            rotation_period_hours,
            average_temperature_c,
            physical_properties,
            orbital_properties,
            image_url
        FROM celestial_bodies
        ORDER BY id
    `;

    db.query(sql, (err, results) => {
        if (err) {
            console.error("Lỗi lấy dữ liệu thiên thể:", err.message);
            return res.status(500).json({
                message: "Không thể lấy dữ liệu thiên thể"
            });
        }

        res.status(200).json(results);
    });
};

// Lấy thông tin chi tiết thiên thể theo ID
const getCelestialBodyById = (req, res) => {
    const { id } = req.params;

    const sql = `
        SELECT *
        FROM celestial_bodies
        WHERE id = ?
    `;

    db.query(sql, [id], (err, results) => {
        if (err) {
            console.error("Lỗi lấy thông tin thiên thể:", err.message);
            return res.status(500).json({
                message: "Không thể lấy thông tin thiên thể"
            });
        }

        if (results.length === 0) {
            return res.status(404).json({
                message: "Không tìm thấy thiên thể"
            });
        }

        res.status(200).json(results[0]);
    });
};

// Xuất các hàm xử lý

// Tìm kiếm thiên thể theo tên
const searchCelestialBodies = (req, res) => {
    const { keyword } = req.query;

    if (!keyword || !keyword.trim()) {
        return res.status(400).json({
            message: "Vui lòng nhập từ khóa tìm kiếm"
        });
    }

    const searchValue = `%${keyword.trim()}%`;

    const sql = `
        SELECT *
        FROM celestial_bodies
        WHERE name_vi LIKE ?
           OR name_en LIKE ?
           OR alternative_names LIKE ?
        ORDER BY id
    `;

    db.query(
        sql,
        [searchValue, searchValue, searchValue],
        (err, results) => {
            if (err) {
                console.error("Lỗi tìm kiếm thiên thể:", err.message);

                return res.status(500).json({
                    message: "Không thể tìm kiếm thiên thể"
                });
            }

            res.status(200).json(results);
        }
    );
};

// Xuất các hàm xử lý
module.exports = {
    getAllCelestialBodies,
    getCelestialBodyById,
    searchCelestialBodies
};


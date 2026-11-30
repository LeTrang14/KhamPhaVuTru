
const express = require("express");
const router = express.Router();

const {
    getAllCelestialBodies,
    getCelestialBodyById,
    searchCelestialBodies
} = require("../controllers/celestialController");

// Lấy danh sách tất cả thiên thể
router.get("/", getAllCelestialBodies);

// Tìm kiếm thiên thể
router.get("/search", searchCelestialBodies);

// Lấy thông tin chi tiết theo ID
router.get("/id/:id", getCelestialBodyById);

module.exports = router;


const db = require("../database/db");

// Tìm kiếm kiến thức trong kho dữ liệu
const searchKnowledge = (req, res) => {
    const { keyword } = req.query;

    if (!keyword || !keyword.trim()) {
        return res.status(400).json({
            message: "Vui lòng nhập từ khóa tìm kiếm"
        });
    }

    const searchValue = keyword.trim();

    
    const sql = `
        SELECT
            kc.id,
            kc.title,
            kc.category,
            kc.language,
            kc.content,
            kc.metadata,
            ks.source_name,
            ks.organization,
            ks.source_url,
            MATCH(kc.content)
            AGAINST(? IN NATURAL LANGUAGE MODE) AS relevance
        FROM knowledge_chunks kc
        JOIN knowledge_sources ks
            ON kc.source_id = ks.id
        WHERE
            kc.title LIKE ?
            OR kc.content LIKE ?
            OR MATCH(kc.content)
            AGAINST(? IN NATURAL LANGUAGE MODE)
        ORDER BY
            CASE
                WHEN kc.content LIKE ? THEN 2
                WHEN kc.title LIKE ? THEN 1
                ELSE 0
            END DESC,
            relevance DESC
        LIMIT 10
    `;

    db.query(
        sql,
        [
            searchValue,
            `%${searchValue}%`,
            `%${searchValue}%`,
            searchValue,
            `%${searchValue}%`,
            `%${searchValue}%`
        ],
        (err, results) => {
            if (err) {
                console.error("Lỗi tìm kiếm kiến thức:", err.message);

                return res.status(500).json({
                    message: "Không thể tìm kiếm kiến thức"
                });
            }

            res.status(200).json({
                keyword: searchValue,
                total: results.length,
                results: results
            });
        }
    );
};

// Xuất các hàm xử lý
module.exports = {
    searchKnowledge
};

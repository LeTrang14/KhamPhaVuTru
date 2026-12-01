CREATE DATABASE IF NOT EXISTS kham_pha_vu_tru
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE kham_pha_vu_tru;

-- 1. USERS

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    username VARCHAR(30) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. CELESTIAL BODIES

CREATE TABLE IF NOT EXISTS celestial_bodies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name_vi VARCHAR(150) NOT NULL,
    name_en VARCHAR(150),
    alternative_names JSON,
    body_type VARCHAR(50) NOT NULL,
    description TEXT,
    parent_body_id INT NULL,
    discovery_date VARCHAR(100),
    discovery_details TEXT,
    diameter_km DECIMAL(20,4),
    mass_kg DOUBLE,
    average_distance_km DOUBLE,
    orbital_period_days DOUBLE,
    rotation_period_hours DOUBLE,
    average_temperature_c DECIMAL(10,2),
    physical_properties JSON,
    orbital_properties JSON,
    image_url VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_body_parent
        FOREIGN KEY (parent_body_id)
        REFERENCES celestial_bodies(id)
        ON DELETE SET NULL ON UPDATE CASCADE,

    INDEX idx_body_name_vi (name_vi),
    INDEX idx_body_name_en (name_en),
    INDEX idx_body_type (body_type),
    INDEX idx_body_parent (parent_body_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. PLANETARY SYSTEMS

CREATE TABLE IF NOT EXISTS planetary_systems (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name_vi VARCHAR(150) NOT NULL,
    name_en VARCHAR(150) NOT NULL,
    system_type VARCHAR(50) DEFAULT 'planetary_system',
    central_star_id INT NULL,
    description TEXT,
    formation_details TEXT,
    age_years DOUBLE,
    distance_from_earth_ly DOUBLE,
    structure_description TEXT,
    image_url VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_system_central_star
        FOREIGN KEY (central_star_id)
        REFERENCES celestial_bodies(id)
        ON DELETE SET NULL ON UPDATE CASCADE,

    UNIQUE KEY uq_system_name_en (name_en),
    INDEX idx_system_name_vi (name_vi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. SYSTEM BODIES

CREATE TABLE IF NOT EXISTS system_bodies (
    system_id INT NOT NULL,
    body_id INT NOT NULL,
    membership_role VARCHAR(100),
    notes TEXT,

    PRIMARY KEY (system_id, body_id),

    CONSTRAINT fk_system_bodies_system
        FOREIGN KEY (system_id)
        REFERENCES planetary_systems(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_system_bodies_body
        FOREIGN KEY (body_id)
        REFERENCES celestial_bodies(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    INDEX idx_system_bodies_body (body_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. SCIENTISTS

CREATE TABLE IF NOT EXISTS scientists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    alternative_names JSON,
    birth_date DATE,
    death_date DATE,
    nationality VARCHAR(100),
    profession VARCHAR(200),
    biography TEXT,
    contributions TEXT,
    achievements TEXT,
    image_url VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_scientist_name (full_name),
    INDEX idx_scientist_nationality (nationality)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. SPACECRAFT

CREATE TABLE IF NOT EXISTS spacecraft (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    alternative_names JSON,
    spacecraft_type VARCHAR(100),
    operating_agency VARCHAR(200),
    country VARCHAR(100),
    manufacturer VARCHAR(200),
    launch_date DATE,
    launch_vehicle VARCHAR(200),
    current_status VARCHAR(100),
    mission_purpose TEXT,
    description TEXT,
    instruments JSON,
    collected_data TEXT,
    collected_samples TEXT,
    image_url VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_spacecraft_name (name),
    INDEX idx_spacecraft_type (spacecraft_type),
    INDEX idx_spacecraft_status (current_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 7. SPACE MISSIONS

CREATE TABLE IF NOT EXISTS space_missions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    alternative_names JSON,
    mission_type VARCHAR(100),
    organization VARCHAR(200),
    country VARCHAR(100),
    launch_date DATE,
    end_date DATE,
    mission_status VARCHAR(100),
    objectives TEXT,
    description TEXT,
    mission_process LONGTEXT,
    results LONGTEXT,
    failure_details TEXT,
    scientific_discoveries TEXT,
    image_url VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_mission_name (name),
    INDEX idx_mission_type (mission_type),
    INDEX idx_mission_status (mission_status),
    INDEX idx_mission_launch_date (launch_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 8. MISSION SCIENTISTS

CREATE TABLE IF NOT EXISTS mission_scientists (
    mission_id INT NOT NULL,
    scientist_id INT NOT NULL,
    participation_role VARCHAR(150) NOT NULL,
    contribution TEXT,

    PRIMARY KEY (mission_id, scientist_id, participation_role),

    CONSTRAINT fk_ms_mission
        FOREIGN KEY (mission_id)
        REFERENCES space_missions(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_ms_scientist
        FOREIGN KEY (scientist_id)
        REFERENCES scientists(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 9. MISSION SPACECRAFT

CREATE TABLE IF NOT EXISTS mission_spacecraft (
    mission_id INT NOT NULL,
    spacecraft_id INT NOT NULL,
    participation_role VARCHAR(150) NOT NULL,
    contribution TEXT,

    PRIMARY KEY (mission_id, spacecraft_id, participation_role),

    CONSTRAINT fk_msc_mission
        FOREIGN KEY (mission_id)
        REFERENCES space_missions(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_msc_spacecraft
        FOREIGN KEY (spacecraft_id)
        REFERENCES spacecraft(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 10. MISSION TARGETS

CREATE TABLE IF NOT EXISTS mission_targets (
    mission_id INT NOT NULL,
    body_id INT NOT NULL,
    target_role VARCHAR(100) NOT NULL,
    research_objectives TEXT,

    PRIMARY KEY (mission_id, body_id, target_role),

    CONSTRAINT fk_mt_mission
        FOREIGN KEY (mission_id)
        REFERENCES space_missions(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_mt_body
        FOREIGN KEY (body_id)
        REFERENCES celestial_bodies(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 11. SPACECRAFT TARGETS

CREATE TABLE IF NOT EXISTS spacecraft_targets (
    spacecraft_id INT NOT NULL,
    body_id INT NOT NULL,
    interaction_type VARCHAR(100) NOT NULL,
    details TEXT,

    PRIMARY KEY (spacecraft_id, body_id, interaction_type),

    CONSTRAINT fk_st_spacecraft
        FOREIGN KEY (spacecraft_id)
        REFERENCES spacecraft(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_st_body
        FOREIGN KEY (body_id)
        REFERENCES celestial_bodies(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 12. KNOWLEDGE SOURCES

CREATE TABLE IF NOT EXISTS knowledge_sources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    source_name VARCHAR(255) NOT NULL,
    source_type VARCHAR(100),
    organization VARCHAR(200),
    source_url TEXT NOT NULL,
    language VARCHAR(30),
    reliability_level VARCHAR(50),
    published_at DATE,
    accessed_at DATETIME,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_source_name (source_name),
    INDEX idx_source_type (source_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 13. KNOWLEDGE CHUNKS

CREATE TABLE IF NOT EXISTS knowledge_chunks (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    source_id INT NOT NULL,
    chunk_order INT NOT NULL,
    title VARCHAR(500),
    category VARCHAR(100),
    language VARCHAR(30) DEFAULT 'vi',
    content LONGTEXT NOT NULL,
    token_count INT,
    embedding_ref VARCHAR(255),
    metadata JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_chunk_source
        FOREIGN KEY (source_id)
        REFERENCES knowledge_sources(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    UNIQUE KEY uq_source_chunk (source_id, chunk_order),
    INDEX idx_chunk_category (category),
    INDEX idx_chunk_language (language),
    FULLTEXT INDEX ft_chunk_content (content)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 14. KNOWLEDGE CHUNK ENTITIES

CREATE TABLE IF NOT EXISTS knowledge_chunk_entities (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    chunk_id BIGINT NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id INT NOT NULL,
    relationship_description VARCHAR(255),

    CONSTRAINT fk_chunk_entity_chunk
        FOREIGN KEY (chunk_id)
        REFERENCES knowledge_chunks(id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    UNIQUE KEY uq_chunk_entity (chunk_id, entity_type, entity_id),
    INDEX idx_entity_lookup (entity_type, entity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 15. DATABASE USER

CREATE USER IF NOT EXISTS 'khampha_user'@'localhost'
IDENTIFIED BY 'abc1234';

GRANT SELECT, INSERT, UPDATE, DELETE
ON kham_pha_vu_tru.*
TO 'khampha_user'@'localhost';

-- 16. SUN

INSERT INTO celestial_bodies (
    name_vi, name_en, body_type, description
)
SELECT
    'Mặt Trời',
    'Sun',
    'star',
    'Mặt Trời là ngôi sao nằm ở trung tâm Hệ Mặt Trời. Đây là nguồn cung cấp ánh sáng và năng lượng chủ yếu cho các hành tinh.'
WHERE NOT EXISTS (
    SELECT 1 FROM celestial_bodies WHERE name_en = 'Sun'
);

-- 17. EIGHT PLANETS

INSERT INTO celestial_bodies (
    name_vi, name_en, body_type, description
)
SELECT data.name_vi, data.name_en, 'planet', data.description
FROM (
    SELECT
        'Sao Thủy' AS name_vi,
        'Mercury' AS name_en,
        'Sao Thủy là hành tinh nhỏ nhất trong Hệ Mặt Trời và nằm gần Mặt Trời nhất. Bề mặt có nhiều miệng hố va chạm.' AS description

    UNION ALL SELECT
        'Sao Kim', 'Venus',
        'Sao Kim có kích thước gần giống Trái Đất. Bầu khí quyển dày đặc khiến hành tinh này có nhiệt độ bề mặt rất cao.'

    UNION ALL SELECT
        'Trái Đất', 'Earth',
        'Trái Đất là hành tinh chúng ta đang sinh sống. Đây là nơi duy nhất hiện nay được biết đến có sự sống và có lượng nước lỏng phong phú trên bề mặt.'

    UNION ALL SELECT
        'Sao Hỏa', 'Mars',
        'Sao Hỏa có bề mặt màu đỏ đặc trưng do các khoáng chất chứa sắt bị oxy hóa. Đây cũng là mục tiêu quan trọng trong việc tìm kiếm dấu hiệu sự sống ngoài Trái Đất.'

    UNION ALL SELECT
        'Sao Mộc', 'Jupiter',
        'Sao Mộc là hành tinh lớn nhất trong Hệ Mặt Trời. Đây là một hành tinh khí khổng lồ với những dải mây đặc trưng.'

    UNION ALL SELECT
        'Sao Thổ', 'Saturn',
        'Sao Thổ là hành tinh khí khổng lồ nổi bật với hệ thống vành đai rộng lớn được tạo thành chủ yếu từ băng, đá và bụi.'

    UNION ALL SELECT
        'Sao Thiên Vương', 'Uranus',
        'Sao Thiên Vương là một hành tinh băng khổng lồ có màu xanh nhạt và trục quay nghiêng rất lớn.'

    UNION ALL SELECT
        'Sao Hải Vương', 'Neptune',
        'Sao Hải Vương là hành tinh xa Mặt Trời nhất trong tám hành tinh. Nó có màu xanh lam và thường xuất hiện những cơn gió rất mạnh.'
) AS data
WHERE NOT EXISTS (
    SELECT 1
    FROM celestial_bodies existing
    WHERE existing.name_en = data.name_en
);

-- 18. SOLAR SYSTEM

INSERT INTO planetary_systems (
    name_vi,
    name_en,
    system_type,
    central_star_id,
    description,
    structure_description
)
SELECT
    'Hệ Mặt Trời',
    'Solar System',
    'planetary_system',
    (SELECT id FROM celestial_bodies WHERE name_en = 'Sun' LIMIT 1),
    'Hệ hành tinh có Mặt Trời làm ngôi sao trung tâm.',
    'Phạm vi dữ liệu hiện tại gồm Mặt Trời, tám hành tinh và Mặt Trăng.'
WHERE NOT EXISTS (
    SELECT 1 FROM planetary_systems WHERE name_en = 'Solar System'
);

-- 19. PLANET PARENT

UPDATE celestial_bodies
SET parent_body_id = (
    SELECT sun.id
    FROM (
        SELECT id FROM celestial_bodies
        WHERE name_en = 'Sun'
        LIMIT 1
    ) AS sun
)
WHERE name_en IN (
    'Mercury', 'Venus', 'Earth', 'Mars',
    'Jupiter', 'Saturn', 'Uranus', 'Neptune'
);

-- 20. SUN DATA

UPDATE celestial_bodies
SET
    description = 'Mặt Trời là ngôi sao nằm ở trung tâm Hệ Mặt Trời. Đây là nguồn cung cấp ánh sáng và năng lượng chủ yếu cho các hành tinh.',
    diameter_km = 1390000,
    average_temperature_c = 5500,
    physical_properties = JSON_OBJECT(
        'distance_display', 'Trung tâm Hệ Mặt Trời',
        'period_display', 'Khoảng 225–250 triệu năm quanh Ngân Hà',
        'temperature_display', 'Khoảng 5.500°C ở bề mặt',
        'fact', 'Ánh sáng từ Mặt Trời mất khoảng 8 phút 20 giây để đến Trái Đất.'
    )
WHERE name_en = 'Sun';

-- 21. MERCURY DATA

UPDATE celestial_bodies
SET
    description = 'Sao Thủy là hành tinh nhỏ nhất trong Hệ Mặt Trời và nằm gần Mặt Trời nhất. Bề mặt của nó có nhiều miệng hố va chạm.',
    diameter_km = 4879,
    average_distance_km = 57900000,
    orbital_period_days = 88,
    physical_properties = JSON_OBJECT(
        'temperature_display', 'Khoảng -180°C đến 430°C',
        'fact', 'Sao Thủy không có vệ tinh tự nhiên và có sự chênh lệch nhiệt độ ngày đêm rất lớn.'
    )
WHERE name_en = 'Mercury';

-- 22. VENUS DATA

UPDATE celestial_bodies
SET
    description = 'Sao Kim có kích thước gần giống Trái Đất. Bầu khí quyển dày đặc khiến hành tinh này có nhiệt độ bề mặt rất cao.',
    diameter_km = 12104,
    average_distance_km = 108200000,
    orbital_period_days = 225,
    average_temperature_c = 465,
    physical_properties = JSON_OBJECT(
        'temperature_display', 'Khoảng 465°C',
        'fact', 'Sao Kim là hành tinh nóng nhất trong Hệ Mặt Trời.'
    )
WHERE name_en = 'Venus';

-- 23. EARTH DATA

UPDATE celestial_bodies
SET
    description = 'Trái Đất là hành tinh chúng ta đang sinh sống. Đây là nơi duy nhất hiện nay được biết đến có sự sống và có lượng nước lỏng phong phú trên bề mặt.',
    diameter_km = 12742,
    average_distance_km = 149600000,
    orbital_period_days = 365.25,
    average_temperature_c = 15,
    physical_properties = JSON_OBJECT(
        'temperature_display', 'Trung bình khoảng 15°C',
        'fact', 'Khoảng 71% bề mặt Trái Đất được bao phủ bởi nước.'
    )
WHERE name_en = 'Earth';

-- 24. MARS DATA

UPDATE celestial_bodies
SET
    description = 'Sao Hỏa có bề mặt màu đỏ đặc trưng do các khoáng chất chứa sắt bị oxy hóa. Đây cũng là một trong những mục tiêu nghiên cứu quan trọng trong việc tìm kiếm dấu hiệu sự sống ngoài Trái Đất.',
    diameter_km = 6779,
    average_distance_km = 227900000,
    orbital_period_days = 687,
    average_temperature_c = -65,
    physical_properties = JSON_OBJECT(
        'temperature_display', 'Trung bình khoảng -65°C',
        'fact', 'Sao Hỏa có ngọn núi lửa Olympus Mons, một trong những núi lửa lớn nhất được biết đến trong Hệ Mặt Trời.'
    )
WHERE name_en = 'Mars';

-- 25. JUPITER DATA

UPDATE celestial_bodies
SET
    description = 'Sao Mộc là hành tinh lớn nhất trong Hệ Mặt Trời. Đây là một hành tinh khí khổng lồ với những dải mây đặc trưng.',
    diameter_km = 139820,
    average_distance_km = 778600000,
    orbital_period_days = 4331.865,
    average_temperature_c = -110,
    physical_properties = JSON_OBJECT(
        'period_display', 'Khoảng 11,86 năm',
        'temperature_display', 'Khoảng -110°C ở tầng mây',
        'fact', 'Vết Đỏ Lớn của Sao Mộc là một cơn bão khổng lồ đã tồn tại trong thời gian rất dài.'
    )
WHERE name_en = 'Jupiter';

-- 26. SATURN DATA

UPDATE celestial_bodies
SET
    description = 'Sao Thổ là hành tinh khí khổng lồ nổi bật với hệ thống vành đai rộng lớn được tạo thành chủ yếu từ băng, đá và bụi.',
    diameter_km = 116460,
    average_distance_km = 1430000000,
    orbital_period_days = 10738.35,
    average_temperature_c = -140,
    physical_properties = JSON_OBJECT(
        'period_display', 'Khoảng 29,4 năm',
        'temperature_display', 'Khoảng -140°C ở tầng mây',
        'fact', 'Sao Thổ có mật độ trung bình thấp hơn nước.'
    )
WHERE name_en = 'Saturn';

-- 27. URANUS DATA

UPDATE celestial_bodies
SET
    description = 'Sao Thiên Vương là một hành tinh băng khổng lồ có màu xanh nhạt. Hành tinh này có trục quay nghiêng rất lớn so với mặt phẳng quỹ đạo.',
    diameter_km = 50724,
    average_distance_km = 2870000000,
    orbital_period_days = 30681,
    average_temperature_c = -195,
    physical_properties = JSON_OBJECT(
        'period_display', 'Khoảng 84 năm',
        'temperature_display', 'Khoảng -195°C',
        'fact', 'Sao Thiên Vương gần như quay nghiêng trên một bên khi chuyển động quanh Mặt Trời.'
    )
WHERE name_en = 'Uranus';

-- 28. NEPTUNE DATA

UPDATE celestial_bodies
SET
    description = 'Sao Hải Vương là hành tinh xa Mặt Trời nhất trong tám hành tinh. Nó có màu xanh lam và thường xuất hiện những cơn gió rất mạnh.',
    diameter_km = 49244,
    average_distance_km = 4500000000,
    orbital_period_days = 60266.25,
    average_temperature_c = -200,
    physical_properties = JSON_OBJECT(
        'period_display', 'Khoảng 165 năm',
        'temperature_display', 'Khoảng -200°C',
        'fact', 'Sao Hải Vương được phát hiện nhờ các tính toán toán học trước khi được quan sát trực tiếp.'
    )
WHERE name_en = 'Neptune';

-- 29. MOON

INSERT INTO celestial_bodies (
    name_vi,
    name_en,
    body_type,
    description,
    parent_body_id,
    diameter_km,
    average_distance_km,
    orbital_period_days,
    physical_properties
)
SELECT
    'Mặt Trăng',
    'Moon',
    'moon',
    'Mặt Trăng là vệ tinh tự nhiên duy nhất của Trái Đất. Bề mặt của nó có nhiều miệng hố được hình thành do va chạm với các thiên thể.',
    (SELECT id FROM celestial_bodies WHERE name_en = 'Earth' LIMIT 1),
    3475,
    384400,
    27.3,
    JSON_OBJECT(
        'distance_display', 'Khoảng 384.400 km từ Trái Đất',
        'period_display', 'Khoảng 27,3 ngày quanh Trái Đất',
        'temperature_display', 'Khoảng -173°C đến 127°C',
        'fact', 'Mặt Trăng luôn hướng gần như cùng một mặt về phía Trái Đất.'
    )
WHERE NOT EXISTS (
    SELECT 1 FROM celestial_bodies WHERE name_en = 'Moon'
);

-- 30. MOON PARENT

UPDATE celestial_bodies
SET parent_body_id = (
    SELECT earth.id
    FROM (
        SELECT id FROM celestial_bodies
        WHERE name_en = 'Earth'
        LIMIT 1
    ) AS earth
)
WHERE name_en = 'Moon';

-- 31. SYSTEM MEMBERS

INSERT IGNORE INTO system_bodies (
    system_id,
    body_id,
    membership_role,
    notes
)
SELECT
    ps.id,
    cb.id,
    CASE
        WHEN cb.name_en = 'Sun' THEN 'central_star'
        WHEN cb.name_en = 'Moon' THEN 'natural_satellite'
        ELSE 'planet'
    END,
    CASE
        WHEN cb.name_en = 'Moon' THEN 'Ve tinh tu nhien cua Trai Dat'
        ELSE NULL
    END
FROM planetary_systems ps
CROSS JOIN celestial_bodies cb
WHERE ps.name_en = 'Solar System'
AND cb.name_en IN (
    'Sun', 'Mercury', 'Venus', 'Earth', 'Moon',
    'Mars', 'Jupiter', 'Saturn', 'Uranus', 'Neptune'
);

-- 32. NASA KNOWLEDGE SOURCE

INSERT INTO knowledge_sources (
    source_name,
    source_type,
    organization,
    source_url,
    language,
    reliability_level,
    accessed_at,
    description
)
SELECT
    'Solar System Exploration',
    'Official Website',
    'NASA',
    'https://science.nasa.gov/solar-system/',
    'en',
    'High',
    NOW(),
    'Trang kiến thức chính thức của NASA về Hệ Mặt Trời, các hành tinh, vệ tinh và những thiên thể khác.'
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_sources
    WHERE source_url = 'https://science.nasa.gov/solar-system/'
);

-- 33. INITIAL KNOWLEDGE CHUNKS

SET @nasa_source_id = (
    SELECT id
    FROM knowledge_sources
    WHERE source_url = 'https://science.nasa.gov/solar-system/'
    ORDER BY id
    LIMIT 1
);

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    metadata
)
SELECT
    @nasa_source_id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    JSON_OBJECT(
        'original_source', 'NASA',
        'source_url', 'https://science.nasa.gov/solar-system/',
        'content_language', 'vi'
    )
FROM (
    SELECT
        1 AS chunk_order,
        'Tổng quan về Hệ Mặt Trời' AS title,
        'solar_system' AS category,
        'Hệ Mặt Trời bao gồm Mặt Trời, tám hành tinh, năm hành tinh lùn được công nhận chính thức, hàng trăm vệ tinh tự nhiên cùng hàng nghìn sao chổi và tiểu hành tinh. Mặt Trời là ngôi sao ở trung tâm hệ, cung cấp ánh sáng và năng lượng cho các thiên thể trong hệ.' AS content

    UNION ALL

    SELECT
        2,
        'Hệ Mặt Trời trong Ngân Hà',
        'milky_way',
        'Hệ Mặt Trời nằm trong Ngân Hà, một thiên hà xoắn ốc có thanh. Mặt Trời nằm trong một nhánh nhỏ của thiên hà được gọi là Orion Arm hoặc Orion Spur. Hệ Mặt Trời chuyển động quanh trung tâm Ngân Hà với tốc độ khoảng 828.000 km mỗi giờ và mất khoảng 230 triệu năm để hoàn thành một vòng quỹ đạo.'

    UNION ALL

    SELECT
        3,
        'Các nhóm thiên thể trong Hệ Mặt Trời',
        'celestial_bodies',
        'Hệ Mặt Trời có tám hành tinh gồm Sao Thủy, Sao Kim, Trái Đất, Sao Hỏa, Sao Mộc, Sao Thổ, Sao Thiên Vương và Sao Hải Vương. Ngoài ra còn có năm hành tinh lùn được công nhận chính thức là Ceres, Pluto, Haumea, Makemake và Eris. Hệ Mặt Trời cũng có hàng trăm vệ tinh tự nhiên. Nhiều vệ tinh quay quanh các hành tinh, một số tiểu hành tinh cũng có vệ tinh riêng.'
) AS data
WHERE @nasa_source_id IS NOT NULL
AND NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = @nasa_source_id
      AND existing.chunk_order = data.chunk_order
);


-- 34. CHAT HISTORY

CREATE TABLE IF NOT EXISTS chat_conversations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) DEFAULT 'Cuộc trò chuyện mới',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_conversation_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


CREATE TABLE IF NOT EXISTS chat_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    conversation_id INT NOT NULL,
    role ENUM('user', 'assistant') NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_message_conversation
        FOREIGN KEY (conversation_id)
        REFERENCES chat_conversations(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 35. KNOWLEDGE DATA - BATCH 1
-- Chỉ thêm chunk chưa tồn tại

SET @nasa_source_id = (
    SELECT id
    FROM knowledge_sources
    WHERE source_url = 'https://science.nasa.gov/solar-system/'
    ORDER BY id
    LIMIT 1
);

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    @nasa_source_id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    data.metadata
FROM (
    SELECT
        4 AS chunk_order,
        'Sự hình thành Hệ Mặt Trời' AS title,
        'solar_system' AS category,
        'Hệ Mặt Trời hình thành khoảng 4,6 tỷ năm trước từ một đám mây khí và bụi giữa các vì sao. Dưới tác động của lực hấp dẫn, đám mây co lại và hình thành một đĩa vật chất quay gọi là tinh vân Mặt Trời. Khi đĩa vật chất co lại, phần lớn vật chất tập trung ở trung tâm để hình thành Mặt Trời. Vật chất còn lại trong đĩa va chạm, kết tụ và phát triển thành những khối lớn hơn. Quá trình bồi tụ này tạo ra các tiền hành tinh, sau đó hình thành các hành tinh, vệ tinh và nhiều thiên thể nhỏ. Những vật chất không kết tụ thành hành tinh lớn vẫn tồn tại dưới dạng tiểu hành tinh, sao chổi và các thiên thể khác. Cấu trúc hiện tại của Hệ Mặt Trời phản ánh quá trình hình thành và tiến hóa kéo dài hàng tỷ năm.' AS content,
        150 AS token_count,
        JSON_OBJECT('source', 'NASA', 'topic', 'formation', 'url', 'https://science.nasa.gov/solar-system/solar-system-facts/') AS metadata

    UNION ALL

    SELECT
        5,
        'Mặt Trời và vai trò trong Hệ Mặt Trời',
        'solar_system',
        'Mặt Trời là ngôi sao duy nhất trong Hệ Mặt Trời và nằm ở vị trí trung tâm của hệ. Mặt Trời là một ngôi sao loại lùn vàng, có thành phần chủ yếu là hydro và heli. Năng lượng của nó được tạo ra thông qua phản ứng nhiệt hạch trong lõi, nơi các hạt nhân hydro kết hợp thành heli và giải phóng năng lượng. Năng lượng này truyền ra không gian dưới dạng ánh sáng và các dạng bức xạ khác. Lực hấp dẫn của Mặt Trời giữ các hành tinh, hành tinh lùn, tiểu hành tinh và sao chổi trên quỹ đạo. Mặt Trời chứa khoảng 99,8 phần trăm khối lượng của toàn bộ Hệ Mặt Trời. Ánh sáng và nhiệt từ Mặt Trời có vai trò thiết yếu đối với khí hậu, chu trình tự nhiên và sự sống trên Trái Đất.',
        130,
        JSON_OBJECT('source', 'NASA', 'topic', 'sun', 'url', 'https://science.nasa.gov/sun/facts/')

    UNION ALL

    SELECT
        6,
        'Phân loại tám hành tinh trong Hệ Mặt Trời',
        'solar_system',
        'Hệ Mặt Trời có tám hành tinh theo thứ tự khoảng cách tăng dần từ Mặt Trời là Sao Thủy, Sao Kim, Trái Đất, Sao Hỏa, Sao Mộc, Sao Thổ, Sao Thiên Vương và Sao Hải Vương. Bốn hành tinh đầu tiên gồm Sao Thủy, Sao Kim, Trái Đất và Sao Hỏa được gọi là các hành tinh đất đá. Chúng có kích thước tương đối nhỏ và bề mặt rắn chủ yếu cấu tạo từ đá và kim loại. Bốn hành tinh phía ngoài gồm Sao Mộc, Sao Thổ, Sao Thiên Vương và Sao Hải Vương được gọi là các hành tinh khổng lồ. Sao Mộc và Sao Thổ thuộc nhóm khí khổng lồ, có thành phần chủ yếu là hydro và heli. Sao Thiên Vương và Sao Hải Vương thuộc nhóm băng khổng lồ, chứa tỷ lệ lớn các chất như nước, amoniac và methane. Các hành tinh chuyển động quanh Mặt Trời theo quỹ đạo riêng và có đặc điểm vật lý, khí quyển cũng như hệ thống vệ tinh khác nhau.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'planet_classification', 'url', 'https://science.nasa.gov/solar-system/planets/')

    UNION ALL

    SELECT
        7,
        'Năm hành tinh lùn được công nhận trong Hệ Mặt Trời',
        'solar_system',
        'Hành tinh lùn là thiên thể quay quanh Mặt Trời, có khối lượng đủ lớn để lực hấp dẫn tạo cho nó hình dạng gần cầu, nhưng chưa làm sạch vùng lân cận quỹ đạo và không phải là vệ tinh của một thiên thể khác. Năm hành tinh lùn được công nhận chính thức gồm Ceres, Pluto, Haumea, Makemake và Eris. Ceres nằm trong vành đai tiểu hành tinh giữa Sao Hỏa và Sao Mộc, trong khi Pluto, Haumea, Makemake và Eris nằm ở vùng ngoài Hệ Mặt Trời. Pluto từng được xem là hành tinh thứ chín nhưng được phân loại lại thành hành tinh lùn vào năm 2006. Các hành tinh lùn giúp nghiên cứu lịch sử hình thành và tiến hóa của Hệ Mặt Trời.',
        125,
        JSON_OBJECT('source', 'NASA', 'topic', 'dwarf_planets', 'url', 'https://science.nasa.gov/solar-system/planets/')

    UNION ALL

    SELECT
        8,
        'Các thiên thể nhỏ trong Hệ Mặt Trời',
        'solar_system',
        'Hệ Mặt Trời còn chứa nhiều thiên thể nhỏ là tàn dư từ quá trình hình thành cách đây khoảng 4,6 tỷ năm. Tiểu hành tinh là các vật thể tương đối nhỏ, chủ yếu cấu tạo từ đá và kim loại, chuyển động quanh Mặt Trời. Phần lớn tiểu hành tinh được tìm thấy trong vành đai tiểu hành tinh nằm giữa Sao Hỏa và Sao Mộc. Sao chổi là những thiên thể chứa băng, bụi và vật chất dễ bay hơi. Khi đến gần Mặt Trời, vật chất trên sao chổi nóng lên và giải phóng khí, bụi, tạo thành vùng khí bụi bao quanh và đôi khi hình thành đuôi. Meteoroid là các mảnh đá hoặc kim loại nhỏ chuyển động trong không gian. Khi đi vào khí quyển Trái Đất và tạo ra vệt sáng, hiện tượng đó gọi là meteor (sao băng). Nếu một phần vật thể sống sót qua khí quyển và rơi xuống bề mặt Trái Đất, nó được gọi là meteorite (thiên thạch).',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'small_bodies', 'url', 'https://science.nasa.gov/asteroids-comets-meteors/')
) AS data
WHERE @nasa_source_id IS NOT NULL
AND NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = @nasa_source_id
      AND existing.chunk_order = data.chunk_order
);

-- 35B. ADD OFFICIAL KNOWLEDGE SOURCES
-- Chỉ thêm nguồn chưa tồn tại

INSERT INTO knowledge_sources (
    source_name,
    source_type,
    organization,
    source_url,
    language,
    reliability_level,
    description
)
SELECT
    new_sources.source_name,
    new_sources.source_type,
    new_sources.organization,
    new_sources.source_url,
    new_sources.language,
    new_sources.reliability_level,
    new_sources.description
FROM (
    SELECT
        'NASA Missions' AS source_name,
        'official_website' AS source_type,
        'NASA' AS organization,
        'https://www.nasa.gov/missions/' AS source_url,
        'en' AS language,
        'High' AS reliability_level,
        'Danh mục các sứ mệnh không gian của NASA, bao gồm nhiệm vụ đang hoạt động, đã hoàn thành và trong tương lai.' AS description

    UNION ALL

    SELECT
        'NASA JPL Missions',
        'official_website',
        'NASA Jet Propulsion Laboratory',
        'https://www.jpl.nasa.gov/missions/',
        'en',
        'High',
        'Thông tin về các sứ mệnh và tàu vũ trụ do Phòng thí nghiệm Sức đẩy Phản lực NASA tham gia quản lý.'

    UNION ALL

    SELECT
        'JPL Solar System Dynamics',
        'official_website',
        'NASA Jet Propulsion Laboratory',
        'https://ssd.jpl.nasa.gov/',
        'en',
        'High',
        'Dữ liệu về quỹ đạo, đặc điểm vật lý và thông tin phát hiện các thiên thể trong Hệ Mặt Trời.'

    UNION ALL

    SELECT
        'ESA Science Missions',
        'official_website',
        'European Space Agency',
        'https://www.esa.int/media/esa-science-missions',
        'en',
        'High',
        'Thông tin về các sứ mệnh khoa học của Cơ quan Vũ trụ châu Âu.'
) AS new_sources
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_sources existing
    WHERE existing.source_url = new_sources.source_url
);

SELECT
    id,
    source_name,
    organization,
    source_url,
    language,
    reliability_level
FROM knowledge_sources
ORDER BY id;

-- 35C. KNOWLEDGE DATA - BATCH 2
-- Chủ đề: Các hành tinh và vệ tinh tự nhiên
-- Chỉ thêm chunk chưa tồn tại

SET @nasa_source_id = (
    SELECT id
    FROM knowledge_sources
    WHERE source_url = 'https://science.nasa.gov/solar-system/'
    ORDER BY id
    LIMIT 1
);

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    @nasa_source_id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    data.metadata
FROM (
    SELECT
        9 AS chunk_order,
        'Phân loại các hành tinh trong Hệ Mặt Trời' AS title,
        'solar_system' AS category,
        'Tám hành tinh trong Hệ Mặt Trời được chia thành hai nhóm chính dựa trên cấu tạo và đặc điểm vật lý. Nhóm hành tinh đất đá gồm Sao Thủy, Sao Kim, Trái Đất và Sao Hỏa. Chúng nằm ở vùng trong của Hệ Mặt Trời, có kích thước tương đối nhỏ và bề mặt rắn chủ yếu cấu tạo từ đá và kim loại. Nhóm hành tinh khổng lồ gồm Sao Mộc, Sao Thổ, Sao Thiên Vương và Sao Hải Vương. Trong đó, Sao Mộc và Sao Thổ là các hành tinh khí khổng lồ, có thành phần chủ yếu là hydro và heli. Sao Thiên Vương và Sao Hải Vương là các hành tinh băng khổng lồ, chứa nhiều chất bay hơi như nước, amoniac và methane. Các hành tinh khổng lồ không có bề mặt rắn rõ ràng giống các hành tinh đất đá. Sự khác biệt giữa hai nhóm phản ánh điều kiện nhiệt độ và vật chất trong quá trình hình thành Hệ Mặt Trời.' AS content,
        145 AS token_count,
        JSON_OBJECT('source', 'NASA', 'topic', 'planet_classification', 'url', 'https://science.nasa.gov/solar-system/planets/') AS metadata

    UNION ALL

    SELECT
        10,
        'Sao Thủy và Sao Kim',
        'solar_system',
        'Sao Thủy là hành tinh gần Mặt Trời nhất và cũng là hành tinh nhỏ nhất trong Hệ Mặt Trời. Bề mặt Sao Thủy có nhiều hố va chạm, tương tự Mặt Trăng. Hành tinh này gần như không có khí quyển dày để giữ nhiệt nên nhiệt độ bề mặt thay đổi rất lớn giữa ngày và đêm. Sao Thủy hoàn thành một vòng quỹ đạo quanh Mặt Trời trong khoảng 88 ngày Trái Đất. Sao Kim là hành tinh thứ hai tính từ Mặt Trời và có kích thước gần bằng Trái Đất. Tuy nhiên, Sao Kim có khí quyển cực kỳ dày, chủ yếu là carbon dioxide, cùng những đám mây chứa axit sulfuric. Hiệu ứng nhà kính mạnh khiến Sao Kim trở thành hành tinh nóng nhất trong Hệ Mặt Trời, dù Sao Thủy nằm gần Mặt Trời hơn. Cả Sao Thủy và Sao Kim đều không có vệ tinh tự nhiên đã được xác nhận.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'mercury_venus', 'url', 'https://science.nasa.gov/solar-system/planets/')

    UNION ALL

    SELECT
        11,
        'Trái Đất và Sao Hỏa',
        'solar_system',
        'Trái Đất là hành tinh thứ ba tính từ Mặt Trời và là nơi duy nhất hiện nay được xác nhận có sự sống. Bề mặt Trái Đất có nước ở dạng lỏng, khí quyển giàu nitơ và oxy, cùng nhiều điều kiện thuận lợi cho sinh vật phát triển. Trái Đất có một vệ tinh tự nhiên là Mặt Trăng. Sao Hỏa là hành tinh thứ tư tính từ Mặt Trời, thường được gọi là hành tinh đỏ do bề mặt chứa nhiều khoáng vật giàu sắt đã bị oxy hóa. Sao Hỏa có khí quyển mỏng, chủ yếu là carbon dioxide, nhiệt độ trung bình thấp và nhiều dấu tích địa chất cho thấy nước từng tồn tại trên bề mặt. Sao Hỏa có hai vệ tinh nhỏ là Phobos và Deimos. Các tàu quỹ đạo, tàu đổ bộ và robot tự hành đã được gửi đến Sao Hỏa để nghiên cứu địa chất, khí hậu và khả năng tồn tại sự sống trong quá khứ.',
        135,
        JSON_OBJECT('source', 'NASA', 'topic', 'earth_mars', 'url', 'https://science.nasa.gov/solar-system/planets/')

    UNION ALL

    SELECT
        12,
        'Sao Mộc và các vệ tinh lớn',
        'solar_system',
        'Sao Mộc là hành tinh lớn nhất trong Hệ Mặt Trời và thuộc nhóm hành tinh khí khổng lồ. Thành phần chủ yếu của Sao Mộc là hydro và heli. Hành tinh này nổi bật với các dải mây nhiều màu và Vết Đỏ Lớn, một cơn bão khổng lồ tồn tại trong khí quyển. Sao Mộc có một hệ thống vệ tinh rất phong phú. Bốn vệ tinh lớn thường được gọi là các vệ tinh Galilei gồm Io, Europa, Ganymede và Callisto. Io nổi bật với hoạt động núi lửa mạnh. Europa được quan tâm vì có bằng chứng về đại dương nước lỏng bên dưới lớp băng. Ganymede là vệ tinh tự nhiên lớn nhất trong Hệ Mặt Trời và có từ trường riêng. Callisto có bề mặt cổ xưa với rất nhiều hố va chạm. Việc nghiên cứu các vệ tinh này giúp các nhà khoa học tìm hiểu hoạt động địa chất, đại dương dưới bề mặt và môi trường có khả năng hỗ trợ sự sống.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'jupiter_moons', 'url', 'https://science.nasa.gov/jupiter/moons/')

    UNION ALL

    SELECT
        13,
        'Sao Thổ và hệ thống vành đai',
        'solar_system',
        'Sao Thổ là hành tinh thứ sáu tính từ Mặt Trời và là hành tinh lớn thứ hai trong Hệ Mặt Trời. Sao Thổ thuộc nhóm khí khổng lồ, có thành phần chủ yếu là hydro và heli. Đặc điểm nổi bật nhất của hành tinh này là hệ thống vành đai rộng lớn, được cấu tạo từ vô số hạt băng, đá và bụi có kích thước khác nhau. Các vành đai được chia thành nhiều vùng và khe khác nhau, chịu ảnh hưởng bởi lực hấp dẫn của Sao Thổ và các vệ tinh lân cận. Sao Thổ có nhiều vệ tinh tự nhiên, trong đó Titan và Enceladus là hai đối tượng đặc biệt được quan tâm. Titan có khí quyển dày và các hồ, biển chứa methane và ethane lỏng trên bề mặt. Enceladus có đại dương bên dưới lớp vỏ băng và các luồng vật chất phun ra từ vùng cực nam. Những đặc điểm này khiến hệ Sao Thổ trở thành mục tiêu quan trọng trong nghiên cứu khoa học hành tinh.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'saturn_rings_moons', 'url', 'https://science.nasa.gov/saturn/')

    UNION ALL

    SELECT
        14,
        'Sao Thiên Vương và Sao Hải Vương',
        'solar_system',
        'Sao Thiên Vương là hành tinh thứ bảy và Sao Hải Vương là hành tinh thứ tám tính từ Mặt Trời. Cả hai đều thuộc nhóm hành tinh băng khổng lồ. Sao Thiên Vương có màu xanh lục lam do methane trong khí quyển hấp thụ ánh sáng đỏ. Hành tinh này có trục quay nghiêng rất lớn, khiến nó gần như quay nằm nghiêng khi chuyển động quanh Mặt Trời. Sao Hải Vương có màu xanh đậm hơn và có khí quyển hoạt động mạnh với những luồng gió rất nhanh cùng các cơn bão lớn. Cả hai hành tinh đều có hệ thống vành đai mờ và nhiều vệ tinh tự nhiên. Miranda là một vệ tinh đáng chú ý của Sao Thiên Vương vì bề mặt có địa hình phức tạp. Triton là vệ tinh lớn nhất của Sao Hải Vương và chuyển động quanh hành tinh theo hướng ngược với chiều tự quay của Sao Hải Vương. Hai hành tinh này nằm ở vùng xa và lạnh của Hệ Mặt Trời.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'uranus_neptune', 'url', 'https://science.nasa.gov/solar-system/planets/')

    UNION ALL

    SELECT
        15,
        'Vệ tinh tự nhiên trong Hệ Mặt Trời',
        'celestial_bodies',
        'Vệ tinh tự nhiên là những thiên thể chuyển động trên quỹ đạo quanh một thiên thể lớn hơn, chẳng hạn như hành tinh, hành tinh lùn hoặc một số tiểu hành tinh. Vệ tinh tự nhiên thường được gọi là mặt trăng. Chúng có nhiều kích thước, hình dạng và thành phần khác nhau. Một số có bề mặt đá, một số chứa nhiều băng, trong khi một số vệ tinh lớn có khí quyển hoặc đại dương bên dưới bề mặt. Vệ tinh có thể hình thành từ đĩa khí và bụi bao quanh hành tinh trong giai đoạn đầu, hoặc được hình thành từ vật chất sau một vụ va chạm lớn. Một số vệ tinh có thể là những thiên thể bị lực hấp dẫn của hành tinh bắt giữ. Các ví dụ nổi bật gồm Mặt Trăng của Trái Đất, Phobos và Deimos của Sao Hỏa, các vệ tinh Galilei của Sao Mộc, Titan và Enceladus của Sao Thổ. Nghiên cứu vệ tinh tự nhiên giúp tìm hiểu lịch sử hình thành hành tinh, hoạt động địa chất và khả năng tồn tại môi trường có nước lỏng.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'natural_satellites', 'url', 'https://science.nasa.gov/solar-system/moons/facts/')
) AS data
WHERE @nasa_source_id IS NOT NULL
AND NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = @nasa_source_id
      AND existing.chunk_order = data.chunk_order
);

-- 35D. KNOWLEDGE DATA - BATCH 3
-- Chủ đề: Các thiên thể nhỏ và vùng ngoài Hệ Mặt Trời
-- Chỉ thêm chunk chưa tồn tại

SET @nasa_source_id = (
    SELECT id
    FROM knowledge_sources
    WHERE source_url = 'https://science.nasa.gov/solar-system/'
    ORDER BY id
    LIMIT 1
);

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    @nasa_source_id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    data.metadata
FROM (
    SELECT
        16 AS chunk_order,
        'Tiểu hành tinh và vành đai tiểu hành tinh' AS title,
        'celestial_bodies' AS category,
        'Tiểu hành tinh là những thiên thể nhỏ chủ yếu cấu tạo từ đá, kim loại hoặc hỗn hợp của cả hai, chuyển động quanh Mặt Trời. Chúng là tàn dư từ quá trình hình thành Hệ Mặt Trời khoảng 4,6 tỷ năm trước. Phần lớn tiểu hành tinh đã được phát hiện nằm trong vành đai tiểu hành tinh chính giữa Sao Hỏa và Sao Mộc. Vùng này chứa nhiều vật thể có kích thước và hình dạng khác nhau, từ những khối đá nhỏ đến các thiên thể lớn như Ceres. Lực hấp dẫn của Sao Mộc ảnh hưởng đáng kể đến cấu trúc và sự phân bố quỹ đạo của các tiểu hành tinh. Tuy nhiên, không phải tất cả tiểu hành tinh đều nằm trong vành đai chính. Một số có quỹ đạo gần Trái Đất, một số nằm ở vùng ngoài Hệ Mặt Trời và một số chuyển động cùng quỹ đạo với các hành tinh lớn. Việc nghiên cứu tiểu hành tinh giúp tìm hiểu vật chất nguyên thủy và lịch sử hình thành các hành tinh.' AS content,
        145 AS token_count,
        JSON_OBJECT('source', 'NASA', 'topic', 'asteroids', 'url', 'https://science.nasa.gov/asteroids-comets-meteors/facts/') AS metadata

    UNION ALL

    SELECT
        17,
        'Sao chổi và cấu tạo của sao chổi',
        'celestial_bodies',
        'Sao chổi là những thiên thể nhỏ chứa nhiều băng, bụi và vật chất dễ bay hơi, chuyển động quanh Mặt Trời theo quỹ đạo thường có hình elip rất dẹt. Một sao chổi thường có phần nhân rắn gồm băng, bụi và vật chất đá. Khi sao chổi tiến gần Mặt Trời, nhiệt làm băng chuyển trực tiếp thành khí, giải phóng bụi và tạo thành vùng khí bao quanh nhân gọi là coma. Áp suất bức xạ Mặt Trời và gió Mặt Trời có thể đẩy vật chất tạo thành đuôi sao chổi. Sao chổi thường có đuôi bụi và đuôi ion. Hai đuôi này có thể hướng khác nhau nhưng đều chịu ảnh hưởng từ hoạt động của Mặt Trời. Sao chổi chu kỳ ngắn thường có chu kỳ quỹ đạo dưới 200 năm và nhiều sao chổi trong nhóm này có liên quan đến vùng vành đai Kuiper. Sao chổi chu kỳ dài có thể xuất phát từ vùng đám mây Oort xa xôi. Nghiên cứu sao chổi giúp tìm hiểu vật chất còn sót lại từ thời kỳ đầu hình thành Hệ Mặt Trời.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'comets', 'url', 'https://science.nasa.gov/solar-system/comets/facts/')

    UNION ALL

    SELECT
        18,
        'Phân biệt meteoroid, meteor và meteorite',
        'celestial_bodies',
        'Meteoroid, meteor và meteorite là ba thuật ngữ mô tả những giai đoạn hoặc trạng thái khác nhau của vật chất nhỏ trong không gian. Meteoroid là một mảnh đá hoặc kim loại nhỏ chuyển động trong không gian, thường có nguồn gốc từ tiểu hành tinh hoặc sao chổi. Khi meteoroid đi vào khí quyển Trái Đất và tạo ra hiện tượng phát sáng do tương tác với khí quyển, hiện tượng ánh sáng đó được gọi là meteor, thường được gọi là sao băng. Nếu một phần vật thể không bị phá hủy hoàn toàn trong quá trình đi qua khí quyển và rơi xuống mặt đất, phần còn lại được gọi là meteorite, tức thiên thạch. Không phải mọi meteor đều tạo ra meteorite vì nhiều vật thể bị nung nóng, vỡ vụn hoặc bốc hơi trước khi chạm tới mặt đất. Một trận mưa sao băng xảy ra khi Trái Đất đi qua vùng không gian chứa nhiều mảnh vụn do sao chổi hoặc một số thiên thể khác để lại. Việc phân biệt ba thuật ngữ này giúp mô tả chính xác vật thể ở ngoài không gian, hiện tượng trong khí quyển và vật chất thu được trên bề mặt Trái Đất.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'meteoroids_meteors_meteorites', 'url', 'https://science.nasa.gov/asteroids-comets-meteors/')

    UNION ALL

    SELECT
        19,
        'Vành đai Kuiper ở vùng ngoài Hệ Mặt Trời',
        'celestial_bodies',
        'Vành đai Kuiper là một vùng không gian rộng lớn có dạng đĩa dày nằm bên ngoài quỹ đạo Sao Hải Vương, bắt đầu ở khoảng cách gần 30 đơn vị thiên văn tính từ Mặt Trời. Khu vực chính của vành đai Kuiper kéo dài đến khoảng 50 đơn vị thiên văn. Đây là nơi tập trung nhiều thiên thể băng còn sót lại từ quá trình hình thành Hệ Mặt Trời. Thành phần của chúng có thể bao gồm đá, băng nước, methane và ammonia đóng băng. Pluto là một trong những thiên thể nổi bật thuộc vùng này. Nhiều vật thể trong vành đai Kuiper được gọi là các vật thể xuyên Sao Hải Vương vì quỹ đạo của chúng nằm ngoài quỹ đạo Sao Hải Vương. Lực hấp dẫn của Sao Hải Vương có ảnh hưởng lớn đến quỹ đạo và sự phân bố của các thiên thể trong khu vực. Một số vật thể có thể bị nhiễu loạn quỹ đạo và trở thành nguồn gốc của các sao chổi chu kỳ ngắn. Nghiên cứu vành đai Kuiper giúp các nhà khoa học hiểu rõ hơn về cấu trúc và lịch sử tiến hóa của vùng ngoài Hệ Mặt Trời.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'kuiper_belt', 'url', 'https://science.nasa.gov/solar-system/kuiper-belt/facts/')

    UNION ALL

    SELECT
        20,
        'Đám mây Oort và nguồn gốc sao chổi chu kỳ dài',
        'celestial_bodies',
        'Đám mây Oort là một vùng giả thuyết có dạng gần hình cầu, bao quanh những vùng xa nhất của Hệ Mặt Trời và được cho là chứa số lượng rất lớn các thiên thể băng giá. Các vật thể trong khu vực này có thể nằm cách Mặt Trời hàng nghìn đến hàng chục nghìn đơn vị thiên văn, thậm chí xa hơn. Khác với vành đai Kuiper có dạng đĩa dẹt nằm ngoài Sao Hải Vương, đám mây Oort được mô hình hóa như một lớp vỏ hình cầu bao quanh Hệ Mặt Trời. Các nhà khoa học chưa trực tiếp quan sát được toàn bộ đám mây Oort. Sự tồn tại của nó được suy luận từ quỹ đạo của nhiều sao chổi chu kỳ dài và các mô hình động lực học. Lực hấp dẫn từ các ngôi sao đi ngang qua hoặc tác động thủy triều của Ngân Hà có thể làm thay đổi quỹ đạo của các vật thể trong đám mây Oort, đưa một số vật thể tiến vào vùng trong Hệ Mặt Trời. Khi đến gần Mặt Trời, chúng có thể trở thành những sao chổi có đuôi sáng. Đám mây Oort được xem là một trong những nguồn quan trọng của sao chổi chu kỳ dài.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'oort_cloud', 'url', 'https://science.nasa.gov/solar-system/solar-system-facts/')

    UNION ALL

    SELECT
        21,
        'Các vật thể xuyên Sao Hải Vương và hành tinh lùn vùng ngoài',
        'celestial_bodies',
        'Vật thể xuyên Sao Hải Vương là những thiên thể có quỹ đạo quanh Mặt Trời nằm hoàn toàn hoặc phần lớn bên ngoài quỹ đạo của Sao Hải Vương. Chúng bao gồm nhiều nhóm vật thể có đặc điểm quỹ đạo khác nhau, trong đó có các vật thể thuộc vành đai Kuiper và đĩa phân tán. Pluto là một hành tinh lùn nổi bật trong vùng vành đai Kuiper. Haumea và Makemake cũng là những hành tinh lùn nằm ở vùng ngoài Hệ Mặt Trời. Eris là một hành tinh lùn rất xa, có quỹ đạo nằm trong vùng ngoài của Hệ Mặt Trời và có khối lượng lớn hơn Pluto. Các thiên thể này thường chứa hỗn hợp băng và đá, có kích thước, hình dạng và quỹ đạo rất đa dạng. Một số vật thể có quỹ đạo cộng hưởng với Sao Hải Vương, nghĩa là chu kỳ quỹ đạo của chúng có mối quan hệ tỷ lệ ổn định với chu kỳ quỹ đạo của hành tinh này. Việc nghiên cứu các vật thể xuyên Sao Hải Vương giúp tìm hiểu sự di chuyển của các hành tinh khổng lồ và quá trình hình thành, tiến hóa của vùng ngoài Hệ Mặt Trời.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'trans_neptunian_objects', 'url', 'https://science.nasa.gov/solar-system/kuiper-belt/facts/')

    UNION ALL

    SELECT
        22,
        'Vật thể gần Trái Đất và hoạt động bảo vệ hành tinh',
        'space_technology',
        'Vật thể gần Trái Đất, thường được gọi là Near-Earth Objects hay NEOs, là các tiểu hành tinh hoặc sao chổi có quỹ đạo đưa chúng đến vùng lân cận quỹ đạo Trái Đất. Một vật thể được xếp vào nhóm gần Trái Đất dựa trên đặc điểm quỹ đạo chứ không có nghĩa là nó chắc chắn sẽ va chạm với Trái Đất. Phần lớn NEO được phát hiện là tiểu hành tinh. Các nhà khoa học sử dụng kính thiên văn trên mặt đất và trong không gian để phát hiện, theo dõi và tính toán quỹ đạo của chúng. Một số vật thể được xếp vào nhóm có khả năng gây nguy hiểm khi kích thước và quỹ đạo khiến chúng có mức độ tiếp cận Trái Đất đáng chú ý. Hoạt động bảo vệ hành tinh bao gồm phát hiện sớm, xác định kích thước, theo dõi quỹ đạo và đánh giá nguy cơ va chạm. Các sứ mệnh không gian như DART đã thử nghiệm khả năng thay đổi quỹ đạo của một tiểu hành tinh bằng phương pháp va chạm động năng. Việc theo dõi NEO giúp con người hiểu rõ hơn về môi trường không gian gần Trái Đất và chuẩn bị các phương án giảm thiểu rủi ro trong tương lai.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'near_earth_objects_planetary_defense', 'url', 'https://science.nasa.gov/planetary-defense/')
) AS data
WHERE @nasa_source_id IS NOT NULL
AND NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = @nasa_source_id
      AND existing.chunk_order = data.chunk_order
);
SELECT
    id,
    source_id,
    chunk_order,
    title,
    category,
    CHAR_LENGTH(content) AS content_length
FROM knowledge_chunks
WHERE source_id = 1
ORDER BY chunk_order;


-- 35E. KNOWLEDGE DATA - BATCH 4
-- Chủ đề: Tàu vũ trụ và sứ mệnh khám phá không gian
-- Chỉ thêm chunk chưa tồn tại

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    sources.id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    data.metadata
FROM (
    SELECT
        'https://www.nasa.gov/missions/' AS source_url,
        23 AS chunk_order,
        'Chương trình Apollo và cuộc đổ bộ Mặt Trăng' AS title,
        'space_missions' AS category,
        'Chương trình Apollo là chương trình bay vào không gian có người lái của NASA, với mục tiêu đưa con người lên Mặt Trăng và đưa họ trở về Trái Đất an toàn. Chương trình bắt đầu trong thập niên 1960 và đạt thành tựu lịch sử vào ngày 20 tháng 7 năm 1969, khi Apollo 11 thực hiện cuộc đổ bộ có người lái đầu tiên lên Mặt Trăng. Neil Armstrong và Buzz Aldrin bước xuống bề mặt Mặt Trăng, trong khi Michael Collins ở lại module chỉ huy trên quỹ đạo. Các chuyến bay Apollo sử dụng tên lửa Saturn V để đưa tàu vũ trụ và phi hành đoàn rời Trái Đất. Hệ thống tàu Apollo gồm module chỉ huy, module dịch vụ và module Mặt Trăng. Tổng cộng có sáu nhiệm vụ Apollo đưa phi hành gia hạ cánh thành công xuống Mặt Trăng, từ Apollo 11 đến Apollo 17, ngoại trừ Apollo 13 không hạ cánh do sự cố kỹ thuật. Chương trình kết thúc với Apollo 17 vào năm 1972. Những chuyến thám hiểm này mang về các mẫu đất đá Mặt Trăng và cung cấp dữ liệu quan trọng về địa chất, lịch sử cũng như quá trình hình thành Mặt Trăng.' AS content,
        145 AS token_count,
        JSON_OBJECT('source', 'NASA', 'topic', 'apollo_program', 'url', 'https://www.nasa.gov/the-apollo-program/') AS metadata

    UNION ALL

    SELECT
        'https://www.nasa.gov/missions/',
        24,
        'Sputnik 1 và sự khởi đầu kỷ nguyên vũ trụ',
        'space_history',
        'Sputnik 1 là vệ tinh nhân tạo đầu tiên của nhân loại, được Liên Xô phóng thành công vào ngày 4 tháng 10 năm 1957. Vệ tinh có dạng hình cầu, được trang bị các ăng-ten và thiết bị phát tín hiệu vô tuyến. Sputnik 1 chuyển động quanh Trái Đất và phát ra những tín hiệu có thể được các trạm thu trên mặt đất ghi nhận. Sự kiện này đánh dấu bước ngoặt trong lịch sử khoa học và công nghệ, mở đầu kỷ nguyên khám phá không gian bằng các phương tiện nhân tạo. Thành công của Sputnik 1 thúc đẩy nhiều quốc gia đầu tư vào tên lửa, vệ tinh, nghiên cứu khí quyển và công nghệ hàng không vũ trụ. Ngày 3 tháng 11 năm 1957, Liên Xô tiếp tục phóng Sputnik 2, đưa sinh vật sống là chó Laika lên quỹ đạo. Hoa Kỳ thành lập NASA năm 1958 nhằm phát triển các hoạt động nghiên cứu và khám phá không gian dân sự. Cuộc cạnh tranh không gian giữa Liên Xô và Hoa Kỳ sau đó dẫn đến nhiều thành tựu quan trọng như chuyến bay có người lái đầu tiên, các chương trình khám phá Mặt Trăng và sự phát triển của vệ tinh viễn thông, khí tượng và khoa học.',
        135,
        JSON_OBJECT('source', 'NASA', 'topic', 'sputnik_space_age', 'url', 'https://www.nasa.gov/history/')

    UNION ALL

    SELECT
        'https://www.nasa.gov/missions/',
        25,
        'Kính viễn vọng không gian Hubble',
        'astronomy',
        'Kính viễn vọng không gian Hubble được NASA phóng vào ngày 24 tháng 4 năm 1990 bằng tàu con thoi Discovery. Hubble hoạt động trên quỹ đạo thấp quanh Trái Đất, phía trên phần lớn khí quyển, nhờ đó có thể quan sát vũ trụ mà không bị ảnh hưởng đáng kể bởi sự nhiễu loạn và hấp thụ ánh sáng của khí quyển. Kính sử dụng các thiết bị quan sát trong vùng ánh sáng tử ngoại, khả kiến và cận hồng ngoại. Hubble đã thực hiện nhiều quan sát quan trọng về hành tinh, sao, tinh vân, thiên hà và các hiện tượng vũ trụ. Dữ liệu từ kính góp phần nghiên cứu tốc độ giãn nở của vũ trụ, tuổi của các thiên hà, sự hình thành sao và đặc điểm của các hành tinh ngoài Hệ Mặt Trời. Ban đầu Hubble gặp vấn đề về hình dạng gương chính khiến hình ảnh bị mờ, nhưng các phi hành gia đã thực hiện nhiệm vụ bảo dưỡng và lắp đặt thiết bị hiệu chỉnh vào năm 1993. Sau đó, nhiều nhiệm vụ bảo dưỡng tiếp tục nâng cấp thiết bị và kéo dài thời gian hoạt động của kính. Hubble trở thành một trong những đài quan sát thiên văn quan trọng nhất trong lịch sử khoa học hiện đại.',
        145,
        JSON_OBJECT('source', 'NASA', 'topic', 'hubble_space_telescope', 'url', 'https://science.nasa.gov/mission/hubble/')

    UNION ALL

    SELECT
        'https://www.nasa.gov/missions/',
        26,
        'Kính viễn vọng không gian James Webb',
        'astronomy',
        'Kính viễn vọng không gian James Webb, thường được gọi là JWST hoặc Webb, là đài quan sát không gian được phát triển thông qua hợp tác giữa NASA, Cơ quan Vũ trụ châu Âu ESA và Cơ quan Vũ trụ Canada CSA. Webb được phóng ngày 25 tháng 12 năm 2021 bằng tên lửa Ariane 5 từ Trung tâm Vũ trụ châu Âu tại Guiana thuộc Pháp. Kính có gương chính đường kính khoảng 6,5 mét gồm 18 đoạn gương lục giác có phủ vàng. Khác với Hubble chủ yếu quan sát trong vùng tử ngoại, khả kiến và cận hồng ngoại, Webb được thiết kế tối ưu cho quan sát hồng ngoại. Nhờ khả năng này, Webb có thể nghiên cứu các thiên hà rất xa, những ngôi sao đang hình thành, đĩa tiền hành tinh và khí quyển của một số hành tinh ngoài Hệ Mặt Trời. Webb hoạt động quanh điểm Lagrange thứ hai của hệ Mặt Trời - Trái Đất, cách Trái Đất khoảng 1,5 triệu km. Tấm chắn nắng nhiều lớp giúp bảo vệ các thiết bị nhạy nhiệt và duy trì điều kiện lạnh cần thiết cho hoạt động quan sát hồng ngoại. Webb bổ sung cho Hubble chứ không đơn giản thay thế Hubble, vì hai kính có thiết kế và dải quan sát khác nhau.',
        145,
        JSON_OBJECT('source', 'NASA, ESA, CSA', 'topic', 'james_webb_telescope', 'url', 'https://science.nasa.gov/mission/webb/')

    UNION ALL

    SELECT
        'https://www.nasa.gov/missions/',
        27,
        'Trạm Vũ trụ Quốc tế ISS',
        'space_technology',
        'Trạm Vũ trụ Quốc tế, viết tắt là ISS, là một phòng thí nghiệm khoa học có người ở thường xuyên trên quỹ đạo thấp quanh Trái Đất. Trạm được xây dựng thông qua sự hợp tác của nhiều cơ quan vũ trụ, gồm NASA của Hoa Kỳ, Roscosmos của Nga, ESA của châu Âu, JAXA của Nhật Bản và CSA của Canada. Các bộ phận của ISS được phóng lên quỹ đạo qua nhiều chuyến bay và lắp ráp dần trong không gian. Trạm được sử dụng để thực hiện các thí nghiệm trong môi trường vi trọng lực, nghiên cứu sinh học, y học, vật lý, vật liệu và quan sát Trái Đất. Các phi hành gia sinh sống và làm việc trên ISS trong những đợt nhiệm vụ kéo dài nhiều tháng. Trạm cũng là nơi thử nghiệm công nghệ hỗ trợ các chuyến thám hiểm không gian dài ngày, bao gồm hệ thống duy trì sự sống, bảo vệ phi hành gia và vận hành thiết bị trong môi trường không gian. ISS là ví dụ tiêu biểu về hợp tác quốc tế trong khoa học và công nghệ vũ trụ.',
        140,
        JSON_OBJECT('source', 'NASA', 'topic', 'international_space_station', 'url', 'https://www.nasa.gov/international-space-station/space-station-overview/')

    UNION ALL

    SELECT
        'https://www.jpl.nasa.gov/missions/',
        23,
        'Tàu Voyager 1 và Voyager 2 khám phá vùng ngoài Hệ Mặt Trời',
        'space_missions',
        'Voyager 1 và Voyager 2 là hai tàu thăm dò không gian do NASA phóng vào năm 1977 để nghiên cứu các hành tinh khổng lồ ở vùng ngoài Hệ Mặt Trời. Voyager 2 được phóng ngày 20 tháng 8 năm 1977, còn Voyager 1 được phóng ngày 5 tháng 9 năm 1977. Hai tàu tận dụng sự sắp xếp thuận lợi của các hành tinh khổng lồ để thực hiện những chuyến bay tiếp cận Sao Mộc, Sao Thổ, Sao Thiên Vương và Sao Hải Vương. Voyager 1 thực hiện các chuyến bay qua Sao Mộc và Sao Thổ, trong khi Voyager 2 tiếp tục hành trình qua cả bốn hành tinh khổng lồ. Các tàu gửi về Trái Đất dữ liệu về khí quyển, từ trường, vành đai và các vệ tinh của những hành tinh này. Mỗi tàu đều mang theo Golden Record, một đĩa ghi âm và hình ảnh giới thiệu về Trái Đất và con người, với ý tưởng gửi thông điệp biểu tượng đến các nền văn minh ngoài Trái Đất nếu có cơ hội được tìm thấy. Voyager 1 đi vào không gian liên sao năm 2012 và Voyager 2 đi vào năm 2018, sau khi vượt qua vùng ranh giới của nhật quyển. Hai tàu tiếp tục cung cấp dữ liệu về môi trường không gian xa Mặt Trời trong điều kiện nguồn điện ngày càng suy giảm.',
        145,
        JSON_OBJECT('source', 'NASA JPL', 'topic', 'voyager_missions', 'url', 'https://science.nasa.gov/mission/voyager/mission-overview/')

    UNION ALL

    SELECT
        'https://www.jpl.nasa.gov/missions/',
        24,
        'Robot tự hành Curiosity và Perseverance trên Sao Hỏa',
        'space_missions',
        'Curiosity và Perseverance là hai robot tự hành của NASA được thiết kế để nghiên cứu bề mặt và môi trường Sao Hỏa. Curiosity thuộc sứ mệnh Mars Science Laboratory, hạ cánh xuống miệng núi lửa Gale vào tháng 8 năm 2012. Robot nghiên cứu địa chất, thành phần khoáng vật, khí hậu và các điều kiện môi trường trong quá khứ nhằm xác định liệu Sao Hỏa từng có môi trường phù hợp cho sự sống vi sinh vật hay không. Perseverance thuộc sứ mệnh Mars 2020, hạ cánh xuống miệng núi lửa Jezero vào tháng 2 năm 2021. Robot tìm kiếm dấu hiệu của sự sống vi sinh vật cổ đại, nghiên cứu địa chất và thu thập các mẫu đá, đất để phục vụ kế hoạch đưa mẫu Sao Hỏa về Trái Đất trong tương lai. Perseverance mang theo trực thăng Ingenuity, thiết bị đã thực hiện các chuyến bay có điều khiển đầu tiên trên một hành tinh khác trước khi kết thúc hoạt động bay. Các robot tự hành sử dụng camera, máy quang phổ, cánh tay robot và nhiều thiết bị khoa học để phân tích môi trường. Những sứ mệnh này giúp con người hiểu rõ hơn về lịch sử nước, khả năng tồn tại sự sống trong quá khứ và tiềm năng khám phá Sao Hỏa trong tương lai.',
        145,
        JSON_OBJECT('source', 'NASA JPL', 'topic', 'mars_rovers', 'url', 'https://www.jpl.nasa.gov/topics/mars/')

    UNION ALL

    SELECT
        'https://www.esa.int/media/esa-science-missions',
        23,
        'Các sứ mệnh khoa học tiêu biểu của Cơ quan Vũ trụ châu Âu ESA',
        'space_missions',
        'Cơ quan Vũ trụ châu Âu ESA triển khai nhiều sứ mệnh khoa học nhằm nghiên cứu Hệ Mặt Trời, các thiên hà và những quy luật vật lý cơ bản của vũ trụ. Rosetta là sứ mệnh nổi bật đã nghiên cứu sao chổi 67P/Churyumov-Gerasimenko và thả thiết bị Philae xuống bề mặt sao chổi vào năm 2014. BepiColombo là sứ mệnh hợp tác giữa ESA và JAXA nhằm nghiên cứu Sao Thủy, bao gồm cấu trúc bên trong, từ trường và bề mặt hành tinh. Juice được phóng năm 2023 để nghiên cứu Sao Mộc và các vệ tinh băng lớn Ganymede, Callisto và Europa, trong đó Ganymede là mục tiêu quỹ đạo chính sau khi tàu đến hệ Sao Mộc. Euclid được thiết kế để khảo sát hàng tỷ thiên hà và nghiên cứu sự phân bố vật chất tối, năng lượng tối thông qua cấu trúc quy mô lớn của vũ trụ. Gaia đã lập bản đồ vị trí, chuyển động và nhiều đặc điểm của các ngôi sao trong Ngân Hà với độ chính xác cao. Các sứ mệnh này sử dụng nhiều loại tàu vũ trụ, kính viễn vọng và thiết bị đo khác nhau. Chúng thể hiện vai trò của ESA trong hợp tác quốc tế và đóng góp dữ liệu quan trọng cho thiên văn học, khoa học hành tinh và vật lý vũ trụ.',
        145,
        JSON_OBJECT('source', 'ESA', 'topic', 'esa_science_missions', 'url', 'https://www.esa.int/media/esa-science-missions')
) AS data
INNER JOIN knowledge_sources sources
    ON sources.source_url = data.source_url
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = sources.id
      AND existing.chunk_order = data.chunk_order
);
SELECT
    ks.id AS source_id,
    ks.source_name,
    kc.id AS chunk_id,
    kc.chunk_order,
    kc.title,
    kc.category,
    CHAR_LENGTH(kc.content) AS content_length
FROM knowledge_chunks kc
JOIN knowledge_sources ks
    ON kc.source_id = ks.id
WHERE kc.chunk_order >= 23
ORDER BY ks.id, kc.chunk_order;


-- 35F. ADD SCIENCE AND SPACE AGENCY SOURCES
-- Chỉ thêm nguồn chưa tồn tại

INSERT INTO knowledge_sources (
    source_name,
    source_type,
    organization,
    source_url,
    language,
    reliability_level,
    description
)
SELECT
    data.source_name,
    'official_website',
    data.organization,
    data.source_url,
    data.language,
    'High',
    data.description
FROM (
    SELECT
        'Planetary Motion - History of Astronomy' AS source_name,
        'NASA Earth Observatory' AS organization,
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/' AS source_url,
        'en' AS language,
        'Tài liệu về lịch sử phát triển mô hình nhật tâm, chuyển động hành tinh và đóng góp của Copernicus, Galileo, Kepler, Newton và Einstein.' AS description

    UNION ALL

    SELECT
        'JAXA',
        'Japan Aerospace Exploration Agency',
        'https://global.jaxa.jp/',
        'en',
        'Nguồn chính thức về tổ chức, hoạt động nghiên cứu, công nghệ và các sứ mệnh không gian của Nhật Bản.'

    UNION ALL

    SELECT
        'CNSA',
        'China National Space Administration',
        'https://www.cnsa.gov.cn/english/n6465645/n6465650/c10003676/content.html',
        'en',
        'Thông tin chính thức về cơ cấu tổ chức, chức năng quản lý hoạt động không gian dân sự và hợp tác quốc tế của Trung Quốc.'

    UNION ALL

    SELECT
        'ISRO',
        'Indian Space Research Organisation',
        'https://www.isro.gov.in/ISRO_EN/profile.html',
        'en',
        'Thông tin về lịch sử, chức năng, công nghệ vệ tinh, phương tiện phóng và chương trình không gian của Ấn Độ.'

    UNION ALL

    SELECT
        'Vietnam National Space Center',
        'Vietnam National Space Center - VNSC',
        'https://vnsc.org.vn/vi/gioi-thieu/trung-tam-vu-tru-viet-nam/',
        'vi',
        'Thông tin về lịch sử, chức năng, nhiệm vụ, nghiên cứu và phát triển khoa học công nghệ vũ trụ tại Việt Nam.'
) AS data
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_sources existing
    WHERE existing.source_url = data.source_url
);
SELECT
    id,
    source_name,
    organization,
    source_url,
    language,
    reliability_level
FROM knowledge_sources
ORDER BY id;


-- =====================================================
-- 35G. KNOWLEDGE DATA - BATCH 5
-- SCIENTISTS AND SPACE AGENCIES
-- Idempotent insertion
-- =====================================================

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    src.id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    JSON_OBJECT(
        'batch', 5,
        'topic', data.category,
        'source', src.source_name
    )
FROM (
    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/' AS source_url,
        1 AS chunk_order,
        'Các nhà thiên văn học thời cổ đại' AS title,
        'astronomy' AS category,
        'Từ thời cổ đại, con người đã quan sát bầu trời để xác định thời gian, xây dựng lịch và định hướng. Người Babylon ghi chép có hệ thống vị trí của Mặt Trời, Mặt Trăng và các hành tinh. Người Hy Lạp phát triển những mô hình hình học nhằm giải thích chuyển động của thiên thể. Claudius Ptolemy hệ thống hóa mô hình địa tâm, trong đó Trái Đất được đặt ở trung tâm và các thiên thể chuyển động xung quanh. Mô hình này có ảnh hưởng lớn trong nhiều thế kỷ, dù về sau được thay thế bởi mô hình nhật tâm. Những quan sát và phương pháp tính toán của các nền văn minh cổ đại đã tạo nền tảng cho sự phát triển của thiên văn học hiện đại.' AS content,
        140 AS token_count

    UNION ALL

    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/',
        2,
        'Nicolaus Copernicus và thuyết nhật tâm',
        'scientists',
        'Nicolaus Copernicus là nhà thiên văn học người Ba Lan, nổi tiếng với việc phát triển mô hình nhật tâm. Theo mô hình này, Trái Đất và các hành tinh chuyển động quanh Mặt Trời, thay vì Trái Đất đứng yên ở trung tâm vũ trụ như quan niệm địa tâm phổ biến trước đó. Tác phẩm De revolutionibus orbium coelestium được xuất bản năm 1543, trình bày hệ thống quan điểm của ông. Mô hình Copernicus vẫn còn một số hạn chế trong việc mô tả quỹ đạo, nhưng đã tạo ra bước ngoặt quan trọng trong lịch sử khoa học. Thuyết nhật tâm mở đường cho những nghiên cứu tiếp theo của Galileo Galilei và Johannes Kepler.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/',
        3,
        'Galileo Galilei và kính thiên văn',
        'scientists',
        'Galileo Galilei là nhà khoa học người Ý có đóng góp quan trọng cho thiên văn học và vật lý học. Vào đầu thế kỷ XVII, ông cải tiến kính thiên văn và sử dụng nó để quan sát bầu trời. Galileo phát hiện bốn vệ tinh lớn nhất của Sao Mộc, ngày nay được gọi là các vệ tinh Galile, quan sát các pha của Sao Kim và nhận thấy Mặt Trăng có bề mặt gồ ghề với núi và hố va chạm. Những quan sát này cung cấp bằng chứng quan trọng chống lại một số quan niệm địa tâm truyền thống. Công trình của Galileo góp phần thúc đẩy cuộc cách mạng khoa học và thay đổi cách con người nghiên cứu vũ trụ.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/',
        4,
        'Johannes Kepler và ba định luật chuyển động hành tinh',
        'scientists',
        'Johannes Kepler là nhà thiên văn học người Đức đã phát triển ba định luật mô tả chuyển động của các hành tinh quanh Mặt Trời. Định luật thứ nhất cho biết quỹ đạo hành tinh có dạng elip và Mặt Trời nằm tại một tiêu điểm. Định luật thứ hai cho biết đường nối hành tinh với Mặt Trời quét những diện tích bằng nhau trong những khoảng thời gian bằng nhau. Định luật thứ ba xác định mối quan hệ giữa chu kỳ quỹ đạo và kích thước quỹ đạo: bình phương chu kỳ tỷ lệ với lập phương bán trục lớn. Các định luật của Kepler được xây dựng dựa trên dữ liệu quan sát chính xác của Tycho Brahe và trở thành nền tảng quan trọng cho cơ học thiên thể.',
        145

    UNION ALL

    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/',
        5,
        'Isaac Newton và định luật hấp dẫn',
        'scientists',
        'Isaac Newton là nhà vật lý và toán học người Anh, có đóng góp nền tảng cho cơ học cổ điển. Trong tác phẩm Principia xuất bản năm 1687, ông trình bày các định luật chuyển động và định luật vạn vật hấp dẫn. Định luật hấp dẫn cho biết mọi vật có khối lượng đều hút nhau; lực hấp dẫn tăng theo khối lượng và giảm theo bình phương khoảng cách giữa hai vật. Lý thuyết của Newton giúp giải thích chuyển động của các hành tinh và cung cấp cơ sở vật lý để hiểu các định luật Kepler. Cơ học Newton được sử dụng rộng rãi để tính toán quỹ đạo vệ tinh, tàu vũ trụ và nhiều hiện tượng thiên văn, dù trong những điều kiện cực đoan cần đến thuyết tương đối.',
        145

    UNION ALL

    SELECT
        'https://science.nasa.gov/earth/earth-observatory/planetary-motion/',
        6,
        'Albert Einstein và thuyết tương đối',
        'scientists',
        'Albert Einstein là nhà vật lý lý thuyết sinh tại Đức, nổi tiếng với thuyết tương đối hẹp và thuyết tương đối rộng. Thuyết tương đối hẹp được công bố năm 1905, mô tả mối quan hệ giữa không gian, thời gian, chuyển động và tốc độ ánh sáng. Năm 1915, Einstein hoàn thiện thuyết tương đối rộng, trong đó hấp dẫn được giải thích thông qua sự cong của không-thời gian do vật chất và năng lượng gây ra. Lý thuyết này mở rộng hiểu biết của con người về các hiện tượng như lỗ đen, sóng hấp dẫn và sự tiến hóa của vũ trụ. Trong thiên văn học hiện đại, thuyết tương đối rộng đặc biệt quan trọng khi nghiên cứu các vật thể có khối lượng lớn hoặc trường hấp dẫn rất mạnh.',
        145

    UNION ALL

    SELECT
        'https://global.jaxa.jp/',
        1,
        'Cơ quan Thám hiểm Hàng không Vũ trụ Nhật Bản JAXA',
        'space_agencies',
        'JAXA là Cơ quan Thám hiểm Hàng không Vũ trụ Nhật Bản, được thành lập năm 2003 thông qua việc hợp nhất ba tổ chức nghiên cứu và phát triển hàng không vũ trụ. JAXA thực hiện nghiên cứu khoa học không gian, phát triển tên lửa đẩy, vệ tinh, tàu thăm dò và công nghệ hàng không. Một số chương trình nổi bật của JAXA gồm sứ mệnh Hayabusa và Hayabusa2 thu thập mẫu vật từ tiểu hành tinh, tàu thăm dò Akatsuki nghiên cứu Sao Kim và hợp tác trong các chương trình khám phá không gian quốc tế. JAXA cũng tham gia hoạt động trên Trạm Vũ trụ Quốc tế thông qua mô-đun Kibo. Cơ quan này đóng vai trò quan trọng trong sự phát triển khoa học và công nghệ vũ trụ của Nhật Bản.',
        145

    UNION ALL

    SELECT
        'https://www.cnsa.gov.cn/english/n6465645/n6465650/c10003676/content.html',
        1,
        'Cơ quan Quản lý Không gian Quốc gia Trung Quốc CNSA',
        'space_agencies',
        'CNSA là Cơ quan Quản lý Không gian Quốc gia Trung Quốc, chịu trách nhiệm quản lý và điều phối nhiều hoạt động không gian dân sự của Trung Quốc. Chương trình không gian Trung Quốc bao gồm phát triển vệ tinh, phương tiện phóng, tàu vũ trụ có người lái, thăm dò Mặt Trăng và Sao Hỏa. Các chương trình tiêu biểu gồm Chang’e khám phá Mặt Trăng, Tianwen nghiên cứu Sao Hỏa và hệ thống định vị vệ tinh BeiDou. Trung Quốc cũng phát triển trạm vũ trụ Tiangong, phục vụ nghiên cứu khoa học và thử nghiệm công nghệ trong môi trường không gian. CNSA góp phần thúc đẩy nghiên cứu khoa học, ứng dụng vệ tinh và hợp tác quốc tế trong lĩnh vực vũ trụ.',
        145

    UNION ALL

    SELECT
        'https://www.isro.gov.in/ISRO_EN/profile.html',
        1,
        'Tổ chức Nghiên cứu Không gian Ấn Độ ISRO',
        'space_agencies',
        'ISRO là Tổ chức Nghiên cứu Không gian Ấn Độ, được thành lập năm 1969 với mục tiêu phát triển và ứng dụng công nghệ không gian phục vụ sự phát triển của đất nước. ISRO nghiên cứu và vận hành vệ tinh viễn thông, vệ tinh quan sát Trái Đất, hệ thống định vị và các phương tiện phóng. Những chương trình nổi bật gồm Chandrayaan khám phá Mặt Trăng, Mars Orbiter Mission nghiên cứu Sao Hỏa và Aditya-L1 nghiên cứu Mặt Trời. Các tên lửa như PSLV và GSLV hỗ trợ đưa vệ tinh và tàu vũ trụ lên quỹ đạo. ISRO được biết đến với khả năng phát triển các sứ mệnh khoa học có chi phí tương đối hiệu quả và đóng góp quan trọng cho ngành công nghệ vũ trụ Ấn Độ.',
        145

    UNION ALL

    SELECT
        'https://vnsc.org.vn/vi/gioi-thieu/trung-tam-vu-tru-viet-nam/',
        1,
        'Trung tâm Vũ trụ Việt Nam VNSC',
        'space_agencies',
        'Trung tâm Vũ trụ Việt Nam (VNSC) là đơn vị nghiên cứu và phát triển công nghệ vũ trụ trực thuộc Viện Hàn lâm Khoa học và Công nghệ Việt Nam. VNSC có nhiệm vụ nghiên cứu, ứng dụng và phát triển công nghệ vệ tinh, viễn thám, công nghệ vũ trụ và đào tạo nguồn nhân lực. Một trong những dấu mốc quan trọng là vệ tinh LOTUSat-1, dự án vệ tinh radar quan sát Trái Đất nhằm hỗ trợ giám sát thiên tai, môi trường và tài nguyên. Việt Nam cũng đã triển khai các vệ tinh như PicoDragon, MicroDragon và NanoDragon trong quá trình xây dựng năng lực công nghệ vệ tinh trong nước. VNSC đóng vai trò quan trọng trong việc phát triển ngành công nghệ vũ trụ và ứng dụng dữ liệu vệ tinh tại Việt Nam.',
        145
) AS data
JOIN knowledge_sources src
    ON src.source_url = data.source_url
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = src.id
      AND existing.chunk_order = data.chunk_order
);
SELECT
    ks.id AS source_id,
    ks.source_name,
    kc.chunk_order,
    kc.title,
    kc.category,
    kc.language,
    CHAR_LENGTH(kc.content) AS content_length
FROM knowledge_chunks kc
JOIN knowledge_sources ks
    ON ks.id = kc.source_id
WHERE kc.source_id IN (10, 11, 12, 13, 14)
ORDER BY ks.id, kc.chunk_order;

-- 35H. ADD UNIVERSE AND ASTROBIOLOGY SOURCES

INSERT INTO knowledge_sources (
    source_name,
    source_type,
    organization,
    source_url,
    language,
    reliability_level,
    description
)
SELECT
    data.source_name,
    'official_website',
    data.organization,
    data.source_url,
    'en',
    'High',
    data.description
FROM (
    SELECT
        'NASA Universe' AS source_name,
        'NASA' AS organization,
        'https://science.nasa.gov/universe/' AS source_url,
        'Nguồn kiến thức tổng quan về thiên hà, ngôi sao, hố đen, lịch sử và cấu trúc vũ trụ.' AS description

    UNION ALL

    SELECT
        'NASA Astrophysics',
        'NASA',
        'https://science.nasa.gov/astrophysics/',
        'Nguồn nghiên cứu về vật lý thiên văn, sao neutron, hố đen, vật chất tối và năng lượng tối.'

    UNION ALL

    SELECT
        'NASA Exoplanets',
        'NASA',
        'https://science.nasa.gov/exoplanets/',
        'Nguồn thông tin về ngoại hành tinh, vùng có thể ở được và tìm kiếm sự sống ngoài Trái Đất.'

    UNION ALL

    SELECT
        'The Light and Dark Universe',
        'European Space Agency',
        'https://www.esa.int/media/the-light-and-dark-universe',
        'Nguồn kiến thức về vật chất tối, năng lượng tối và nghiên cứu vũ trụ thông qua sứ mệnh Euclid.'
) AS data
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_sources existing
    WHERE existing.source_url = data.source_url
);


-- =====================================================
-- 35I. KNOWLEDGE DATA - BATCH 6
-- UNIVERSE, ASTROPHYSICS AND EXOPLANETS
-- Idempotent insertion
-- =====================================================

INSERT INTO knowledge_chunks (
    source_id,
    chunk_order,
    title,
    category,
    language,
    content,
    token_count,
    metadata
)
SELECT
    src.id,
    data.chunk_order,
    data.title,
    data.category,
    'vi',
    data.content,
    data.token_count,
    JSON_OBJECT(
        'batch', 6,
        'topic', data.category,
        'source', src.source_name
    )
FROM (
    -- NASA UNIVERSE: CHUNKS 1-5

    SELECT
        'https://science.nasa.gov/universe/' AS source_url,
        1 AS chunk_order,
        'Thiên hà và cấu trúc của vũ trụ' AS title,
        'astronomy' AS category,
        'Thiên hà là hệ thống khổng lồ gồm hàng triệu đến hàng nghìn tỷ ngôi sao, khí, bụi vũ trụ và vật chất tối, liên kết với nhau chủ yếu bởi lực hấp dẫn. Các thiên hà có nhiều hình dạng như xoắn ốc, elip và không đều. Chúng không phân bố riêng lẻ mà thường tập hợp thành nhóm và cụm thiên hà, tiếp tục liên kết thành những cấu trúc quy mô lớn. Giữa các thiên hà là những vùng không gian có mật độ vật chất thấp. Việc nghiên cứu thiên hà giúp các nhà khoa học tìm hiểu quá trình hình thành sao, sự tiến hóa của vật chất và lịch sử phát triển của vũ trụ.' AS content,
        130 AS token_count

    UNION ALL

    SELECT
        'https://science.nasa.gov/universe/',
        2,
        'Ngân Hà và vị trí của Hệ Mặt Trời',
        'astronomy',
        'Ngân Hà là thiên hà chứa Hệ Mặt Trời và có cấu trúc dạng xoắn ốc có thanh ngang. Thiên hà này bao gồm một đĩa chứa các nhánh xoắn ốc, vùng phình trung tâm và quầng bao quanh. Mặt Trời nằm trong một nhánh nhỏ thường được gọi là Nhánh Orion, cách trung tâm Ngân Hà khoảng 26.000 năm ánh sáng. Hệ Mặt Trời chuyển động quanh trung tâm thiên hà và cần hàng trăm triệu năm để hoàn thành một vòng quỹ đạo. Ngân Hà còn chứa rất nhiều ngôi sao, cụm sao, tinh vân và các hệ hành tinh khác. Nghiên cứu Ngân Hà giúp con người hiểu rõ hơn về môi trường vũ trụ mà chúng ta đang sinh sống.',
        130

    UNION ALL

    SELECT
        'https://science.nasa.gov/universe/',
        3,
        'Ngôi sao và quá trình phát sáng',
        'astronomy',
        'Ngôi sao là thiên thể khí nóng có khả năng tự phát sáng nhờ năng lượng được tạo ra trong lõi. Phần lớn năng lượng của các ngôi sao đến từ phản ứng nhiệt hạch, trong đó các hạt nhân nguyên tử nhẹ kết hợp thành hạt nhân nặng hơn và giải phóng năng lượng. Đối với những ngôi sao như Mặt Trời, hydro được chuyển hóa thành heli trong lõi. Khối lượng, thành phần hóa học và tuổi của ngôi sao ảnh hưởng đến nhiệt độ, màu sắc, độ sáng và thời gian tồn tại. Các ngôi sao có thể có kích thước và nhiệt độ rất khác nhau. Quan sát ánh sáng từ sao giúp các nhà thiên văn tìm hiểu thành phần, khoảng cách và trạng thái tiến hóa của chúng.',
        130

    UNION ALL

    SELECT
        'https://science.nasa.gov/universe/',
        4,
        'Tinh vân và sự hình thành sao',
        'astronomy',
        'Tinh vân là những vùng khí và bụi trong không gian liên sao. Một số tinh vân là tàn tích của các ngôi sao đã chết, trong khi những vùng khác là nơi vật chất tập trung và có thể hình thành các ngôi sao mới. Khi một đám mây khí và bụi co lại dưới tác dụng của lực hấp dẫn, vật chất tập trung dần ở trung tâm và tạo thành tiền sao. Nhiệt độ, áp suất tại lõi tiếp tục tăng cho đến khi phản ứng nhiệt hạch có thể bắt đầu. Khi đó, một ngôi sao mới được hình thành. Tinh vân vì vậy đóng vai trò quan trọng trong chu trình sinh ra, phát triển và tái chế vật chất của các ngôi sao trong thiên hà.',
        130

    UNION ALL

    SELECT
        'https://science.nasa.gov/universe/',
        5,
        'Thuyết Big Bang và nguồn gốc vũ trụ',
        'cosmology',
        'Thuyết Big Bang là mô hình khoa học hiện được chấp nhận rộng rãi để mô tả sự phát triển ban đầu của vũ trụ. Theo mô hình này, vũ trụ từng ở trạng thái cực kỳ nóng và đặc, sau đó không gian giãn nở và nhiệt độ giảm dần. Big Bang không đơn giản là một vụ nổ vật chất tại một vị trí trong không gian; đây là quá trình không gian tự giãn nở. Khi vũ trụ nguội đi, các hạt cơ bản, nguyên tử, sao và thiên hà lần lượt hình thành. Những bằng chứng quan trọng ủng hộ mô hình gồm sự giãn nở của vũ trụ, bức xạ nền vi sóng vũ trụ và tỷ lệ các nguyên tố nhẹ được hình thành trong giai đoạn đầu.',
        140

    -- NASA ASTROPHYSICS: CHUNKS 1-5

    UNION ALL

    SELECT
        'https://science.nasa.gov/astrophysics/',
        1,
        'Vòng đời của một ngôi sao',
        'astronomy',
        'Vòng đời của một ngôi sao phụ thuộc chủ yếu vào khối lượng ban đầu của nó. Sao hình thành từ những đám mây khí và bụi co lại dưới lực hấp dẫn, sau đó bước vào giai đoạn ổn định khi phản ứng nhiệt hạch diễn ra trong lõi. Khi nhiên liệu hydro dần cạn, cấu trúc và kích thước của sao thay đổi. Những ngôi sao có khối lượng tương tự Mặt Trời thường trở thành sao khổng lồ đỏ, thải lớp vật chất bên ngoài và để lại sao lùn trắng. Những ngôi sao có khối lượng lớn hơn có thể kết thúc bằng vụ nổ siêu tân tinh, để lại sao neutron hoặc hố đen. Quá trình tiến hóa sao góp phần tạo ra và phân tán nhiều nguyên tố hóa học trong vũ trụ.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/astrophysics/',
        2,
        'Siêu tân tinh và sự kết thúc của các ngôi sao',
        'astronomy',
        'Siêu tân tinh là một vụ nổ sao có độ sáng rất lớn, xảy ra trong một số giai đoạn cuối của quá trình tiến hóa sao. Một loại phổ biến hình thành khi một ngôi sao có khối lượng lớn không còn duy trì được áp suất đủ để chống lại lực hấp dẫn, khiến lõi sụp đổ và tạo ra vụ nổ. Một loại khác có thể xảy ra khi sao lùn trắng trong hệ sao đôi tích tụ vật chất hoặc tham gia quá trình hợp nhất với một sao lùn trắng khác. Siêu tân tinh giải phóng năng lượng và phân tán nhiều nguyên tố vào không gian liên sao. Vật chất này có thể trở thành nguyên liệu hình thành các thế hệ sao và hành tinh tiếp theo.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/astrophysics/',
        3,
        'Hố đen và chân trời sự kiện',
        'astronomy',
        'Hố đen là vùng không-thời gian có lực hấp dẫn mạnh đến mức không gì có thể thoát ra ngoài một ranh giới gọi là chân trời sự kiện, kể cả ánh sáng. Một số hố đen hình thành khi lõi của ngôi sao có khối lượng lớn sụp đổ dưới tác dụng của lực hấp dẫn. Ngoài ra, các hố đen siêu nặng được tìm thấy tại trung tâm nhiều thiên hà, trong đó có Ngân Hà. Hố đen không phải là chiếc máy hút mọi vật trong vũ trụ; các vật thể ở đủ xa vẫn có thể chuyển động quanh nó theo quỹ đạo. Các nhà khoa học nghiên cứu hố đen thông qua ảnh hưởng hấp dẫn, bức xạ từ vật chất nóng xung quanh và sóng hấp dẫn từ một số sự kiện hợp nhất.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/astrophysics/',
        4,
        'Sao neutron và vật chất siêu đậm đặc',
        'astronomy',
        'Sao neutron là tàn tích cực kỳ đặc của một số ngôi sao có khối lượng lớn sau khi lõi sụp đổ trong vụ nổ siêu tân tinh. Chúng chủ yếu được cấu tạo từ neutron và có khối lượng lớn hơn Mặt Trời nhưng đường kính chỉ khoảng vài chục kilômét. Do mật độ vật chất rất cao, một lượng vật chất nhỏ của sao neutron cũng có khối lượng khổng lồ. Sao neutron có thể quay rất nhanh và sở hữu từ trường mạnh. Một số sao neutron phát ra các chùm bức xạ có chu kỳ đều đặn, tạo thành hiện tượng có thể quan sát được từ Trái Đất. Việc nghiên cứu chúng giúp kiểm tra các lý thuyết vật lý trong điều kiện vật chất cực đoan.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/astrophysics/',
        5,
        'Sao xung và tín hiệu vô tuyến trong vũ trụ',
        'astronomy',
        'Sao xung là một dạng sao neutron quay nhanh và phát ra các chùm bức xạ từ những vùng gần hai cực từ. Khi các chùm bức xạ quét qua hướng quan sát của Trái Đất, kính thiên văn ghi nhận những xung tín hiệu lặp lại theo chu kỳ, tương tự ánh sáng từ một ngọn hải đăng đang quay. Chu kỳ của sao xung có thể rất ngắn và ổn định. Một số sao xung quay hàng trăm lần mỗi giây, được gọi là sao xung mili giây. Các nhà khoa học sử dụng tín hiệu của chúng để nghiên cứu vật chất siêu đậm đặc, từ trường mạnh, hệ sao đôi và kiểm tra các lý thuyết hấp dẫn.',
        135

    -- NASA EXOPLANETS: CHUNKS 1-3

    UNION ALL

    SELECT
        'https://science.nasa.gov/exoplanets/',
        1,
        'Ngoại hành tinh và các hệ hành tinh ngoài Hệ Mặt Trời',
        'astronomy',
        'Ngoại hành tinh là hành tinh quay quanh một ngôi sao nằm ngoài Hệ Mặt Trời. Chúng có thể có kích thước, khối lượng, nhiệt độ và thành phần rất khác nhau. Một số ngoại hành tinh là hành tinh khí khổng lồ, một số có kích thước gần với Trái Đất, trong khi những hành tinh khác có thể có đại dương dung nham hoặc bầu khí quyển rất dày. Ngoại hành tinh được tìm thấy trong nhiều loại hệ sao, bao gồm cả những hệ có nhiều hành tinh cùng quay quanh một ngôi sao. Việc nghiên cứu chúng giúp các nhà khoa học hiểu cách hệ hành tinh hình thành và tiến hóa, đồng thời tìm kiếm những môi trường có điều kiện phù hợp cho sự sống.',
        135

    UNION ALL

    SELECT
        'https://science.nasa.gov/exoplanets/',
        2,
        'Các phương pháp phát hiện ngoại hành tinh',
        'astronomy',
        'Do ngoại hành tinh thường rất mờ so với ngôi sao chủ, việc quan sát trực tiếp chúng gặp nhiều khó khăn. Hai phương pháp phổ biến là phương pháp quá cảnh và phương pháp vận tốc xuyên tâm. Phương pháp quá cảnh đo sự giảm độ sáng của ngôi sao khi một hành tinh đi ngang qua phía trước nó theo góc nhìn từ Trái Đất. Phương pháp vận tốc xuyên tâm đo những thay đổi nhỏ trong chuyển động của ngôi sao do lực hấp dẫn từ hành tinh gây ra. Ngoài ra, các nhà khoa học còn sử dụng phương pháp chụp ảnh trực tiếp và thấu kính hấp dẫn vi mô. Kết hợp nhiều phương pháp giúp xác định kích thước, khối lượng và một số đặc điểm của ngoại hành tinh.',
        140

    UNION ALL

    SELECT
        'https://science.nasa.gov/exoplanets/',
        3,
        'Vùng có thể ở được quanh một ngôi sao',
        'astronomy',
        'Vùng có thể ở được là khu vực xung quanh một ngôi sao mà trong những điều kiện thích hợp, nước lỏng có thể tồn tại trên bề mặt của một hành tinh. Khoảng cách của vùng này phụ thuộc vào độ sáng và nhiệt độ của ngôi sao. Tuy nhiên, một hành tinh nằm trong vùng có thể ở được không đồng nghĩa chắc chắn có sự sống. Khả năng duy trì nước lỏng còn phụ thuộc vào khí quyển, áp suất, thành phần bề mặt, từ trường và nhiều yếu tố khác. Một số hành tinh ngoài vùng này vẫn có thể có môi trường phù hợp dưới những điều kiện đặc biệt. Vì vậy, vùng có thể ở được là công cụ sàng lọc ban đầu, không phải bằng chứng xác nhận sự sống.',
        135

    -- ESA: CHUNKS 1-2

    UNION ALL

    SELECT
        'https://www.esa.int/media/the-light-and-dark-universe',
        1,
        'Sự giãn nở của vũ trụ',
        'cosmology',
        'Sự giãn nở của vũ trụ là hiện tượng khoảng cách trung bình giữa các thiên hà không liên kết hấp dẫn với nhau tăng lên theo thời gian do không gian đang giãn nở. Quan sát các thiên hà xa cho thấy phần lớn chúng có xu hướng dịch chuyển đỏ, nghĩa là ánh sáng bị kéo dài bước sóng khi truyền qua không gian đang giãn nở. Mối quan hệ giữa khoảng cách và tốc độ lùi của thiên hà được mô tả thông qua định luật Hubble-Lemaître. Các phép đo hiện đại cho thấy tốc độ giãn nở có thể thay đổi theo lịch sử vũ trụ. Nghiên cứu hiện tượng này giúp các nhà khoa học tìm hiểu tuổi, hình học và sự tiến hóa của vũ trụ.',
        140

    UNION ALL

    SELECT
        'https://www.esa.int/media/the-light-and-dark-universe',
        2,
        'Vật chất tối và năng lượng tối',
        'cosmology',
        'Vật chất tối và năng lượng tối là hai khái niệm quan trọng trong mô hình vũ trụ học hiện đại, nhưng bản chất của chúng vẫn chưa được hiểu đầy đủ. Vật chất tối không phát sáng hoặc hấp thụ ánh sáng theo cách thông thường, nhưng sự tồn tại của nó được suy ra từ tác động hấp dẫn lên chuyển động của sao, thiên hà và sự hình thành cấu trúc vũ trụ. Năng lượng tối là tên gọi dùng để mô tả thành phần liên quan đến sự giãn nở tăng tốc của vũ trụ. Hai khái niệm này không giống nhau: vật chất tối góp phần tạo lực hấp dẫn và hình thành cấu trúc, còn năng lượng tối liên quan đến sự tiến hóa giãn nở ở quy mô lớn. Các sứ mệnh như Euclid của ESA được thiết kế để nghiên cứu những thành phần bí ẩn này.',
        145
) AS data
JOIN knowledge_sources src
    ON src.source_url = data.source_url
WHERE NOT EXISTS (
    SELECT 1
    FROM knowledge_chunks existing
    WHERE existing.source_id = src.id
      AND existing.chunk_order = data.chunk_order
);
SELECT
    ks.id AS source_id,
    ks.source_name,
    kc.chunk_order,
    kc.title,
    kc.category,
    kc.language,
    CHAR_LENGTH(kc.content) AS content_length
FROM knowledge_chunks kc
JOIN knowledge_sources ks
    ON ks.id = kc.source_id
WHERE ks.source_url IN (
    'https://science.nasa.gov/universe/',
    'https://science.nasa.gov/astrophysics/',
    'https://science.nasa.gov/exoplanets/',
    'https://www.esa.int/media/the-light-and-dark-universe'
)
ORDER BY ks.id, kc.chunk_order;


-- 36. FINAL CHECKS

SELECT
    cb.id,
    cb.name_vi,
    cb.name_en,
    cb.body_type,
    parent.name_vi AS parent_body
FROM celestial_bodies cb
LEFT JOIN celestial_bodies parent
    ON cb.parent_body_id = parent.id
WHERE cb.name_en IN (
    'Sun', 'Mercury', 'Venus', 'Earth', 'Moon',
    'Mars', 'Jupiter', 'Saturn', 'Uranus', 'Neptune'
)
ORDER BY FIELD(
    cb.name_en,
    'Sun', 'Mercury', 'Venus', 'Earth', 'Moon',
    'Mars', 'Jupiter', 'Saturn', 'Uranus', 'Neptune'
);


SELECT
    id,
    source_name,
    organization,
    source_url,
    language,
    reliability_level
FROM knowledge_sources
ORDER BY id;


SELECT
    id,
    source_id,
    chunk_order,
    title,
    category,
    language,
    CHAR_LENGTH(content) AS content_length
FROM knowledge_chunks
ORDER BY source_id, chunk_order;


SELECT COUNT(*) AS total_knowledge_chunks
FROM knowledge_chunks;


SHOW TABLES;

DESCRIBE users;
DESCRIBE knowledge_sources;
DESCRIBE knowledge_chunks;
DESCRIBE chat_conversations;
DESCRIBE chat_messages;
-- 1 KIỂM TRA LỊCH SỬ CHAT
-- 1.1 XEM TOÀN BỘ CUỘC TRÒ CHUYỆN

SELECT
    id AS conversation_id,
    user_id,
    title,
    created_at,
    updated_at
FROM chat_conversations
ORDER BY updated_at DESC;

-- 1.2 XEM TOÀN BỘ TIN NHẮN

SELECT
    cm.id AS message_id,
    cm.conversation_id,
    cc.user_id,
    cc.title AS conversation_title,
    cm.role,
    cm.content,
    cm.created_at
FROM chat_messages cm
JOIN chat_conversations cc
    ON cm.conversation_id = cc.id
ORDER BY cm.conversation_id, cm.id;

-- 1.3 THỐNG KÊ SỐ TIN NHẮN TỪNG CUỘC TRÒ CHUYỆN

SELECT
    cc.id AS conversation_id,
    cc.user_id,
    cc.title,
    COUNT(cm.id) AS total_messages,
    cc.created_at,
    cc.updated_at
FROM chat_conversations cc
LEFT JOIN chat_messages cm
    ON cc.id = cm.conversation_id
GROUP BY
    cc.id,
    cc.user_id,
    cc.title,
    cc.created_at,
    cc.updated_at
ORDER BY cc.updated_at DESC;

-- 1.4 XEM LỊCH SỬ CỦA MỘT NGƯỜI DÙNG

SELECT
    cm.id AS message_id,
    cc.id AS conversation_id,
    cc.title,
    cm.role,
    cm.content,
    cm.created_at
FROM chat_messages cm
JOIN chat_conversations cc
    ON cm.conversation_id = cc.id
WHERE cc.user_id = 1
ORDER BY cc.updated_at DESC, cm.id ASC;

-- 1.5 ĐẾM TỔNG SỐ CUỘC TRÒ CHUYỆN

SELECT COUNT(*) AS total_conversations
FROM chat_conversations;

-- 1.6 ĐẾM TỔNG SỐ TIN NHẮN

SELECT COUNT(*) AS total_messages
FROM chat_messages;

-- 2 KIỂM TRA CẤU TRÚC VÀ KẾT NỐI DATABASE
-- 2.1 KIỂM TRA CẤU TRÚC BẢNG CUỘC TRÒ CHUYỆN

SHOW CREATE TABLE chat_conversations;

-- 2.2 KIỂM TRA CẤU TRÚC BẢNG TIN NHẮN

SHOW CREATE TABLE chat_messages;

-- 2.3 KIỂM TRA DATABASE ĐANG ĐƯỢC CHỌN

SELECT DATABASE();

-- 2.4 KIỂM TRA THÔNG TIN MÁY CHỦ MYSQL

SELECT
    DATABASE() AS db_name,
    @@hostname AS hostname,
    @@port AS port,
    @@server_uuid AS server_uuid,
    @@datadir AS data_directory,
    CONNECTION_ID() AS connection_id,
    @@autocommit AS autocommit;

-- 3 KIỂM TRA KHO KIẾN THỨC AI
-- 3.1 XEM CÁC CHUNK THUỘC MỘT NGUỒN KIẾN THỨC

SELECT
    id,
    source_id,
    chunk_order,
    title,
    category
FROM knowledge_chunks
WHERE source_id = 1
ORDER BY chunk_order;

-- 3.2 ĐẾM TỔNG SỐ CHUNK KIẾN THỨC

SELECT COUNT(*) AS total_chunks
FROM knowledge_chunks;

-- 3.3 XEM DANH SÁCH NGUỒN KIẾN THỨC

SELECT *
FROM knowledge_sources
ORDER BY id;
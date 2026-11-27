
/* =========================================
   DU LIEU TIM KIEM CAC THIEN THE
========================================= */

const celestialBodies = [
    {
        name: "Mat Troi",
        displayName: "Mặt Trời",
        englishName: "Sun",
        type: "Ngôi sao",
        keywords: [
            "mat troi", "sun", "star", "ngoi sao",
            "trung tam he mat troi", "center of solar system",
            "anh sang", "light", "nguon nang luong",
            "energy", "quyen luc", "power",
            "danh vong", "fame", "vinh quang", "glory",
            "lanh dao", "leadership", "suc song", "vitality",
            "than mat troi", "sun god", "sol", "helios"
        ],
        description: "Ngôi sao ở trung tâm Hệ Mặt Trời, cung cấp ánh sáng và năng lượng cho các hành tinh.",
        association: "Trong nhiều nền văn hóa, Mặt Trời tượng trưng cho sức sống, quyền lực và sự tỏa sáng."
    },

    {
        name: "Sao Thuy",
        displayName: "Sao Thủy",
        englishName: "Mercury",
        type: "Hành tinh đất đá",
        keywords: [
            "sao thuy", "mercury", "smallest planet",
            "hanh tinh nho nhat", "nho nhat", "smallest",
            "gan mat troi nhat", "closest to the sun",
            "nhanh nhat", "fastest planet",
            "quy dao ngan nhat", "shortest orbit",
            "hanh tinh dat da", "terrestrial planet",
            "than truyen tin", "messenger god",
            "giao tiep", "communication",
            "tri tue", "intelligence", "hoc tap", "learning",
            "kien thuc", "knowledge", "ngon ngu", "language",
            "tu duy", "thinking", "thuong mai", "commerce"
        ],
        description: "Hành tinh nhỏ nhất và gần Mặt Trời nhất. Sao Thủy có chu kỳ quỹ đạo khoảng 88 ngày Trái Đất.",
        association: "Mercury là vị thần đưa tin trong thần thoại La Mã, thường được liên hệ với giao tiếp, tư duy và học tập trong chiêm tinh."
    },

    {
        name: "Sao Kim",
        displayName: "Sao Kim",
        englishName: "Venus",
        type: "Hành tinh đất đá",
        keywords: [
            "sao kim", "venus", "hottest planet",
            "hanh tinh nong nhat", "nong nhat", "hottest",
            "nhiet do cao", "high temperature",
            "khong khi day dac", "dense atmosphere",
            "hieu ung nha kinh", "greenhouse effect",
            "hanh tinh dat da", "terrestrial planet",
            "nu than tinh yeu", "goddess of love",
            "nu than sac dep", "goddess of beauty",
            "tinh yeu", "love", "sac dep", "beauty",
            "lang man", "romance", "quyen ru", "attraction",
            "hanh phuc", "happiness", "tinh cam", "affection",
            "su hoa hop", "harmony", "nghe thuat", "art",
            "venus", "aphrodite"
        ],
        description: "Hành tinh nóng nhất Hệ Mặt Trời do hiệu ứng nhà kính cực mạnh. Có kích thước gần tương đương Trái Đất.",
        association: "Venus là nữ thần tình yêu và sắc đẹp của La Mã, biểu tượng của tình yêu, sự quyến rũ và hài hòa."
    },

    {
        name: "Trai Dat",
        displayName: "Trái Đất",
        englishName: "Earth",
        type: "Hành tinh đất đá",
        keywords: [
            "trai dat", "earth", "blue planet",
            "hanh tinh xanh", "su song", "life",
            "co su song", "supports life",
            "nuoc long", "liquid water", "nuoc", "water",
            "khi quyen", "atmosphere", "sinh vat", "organisms",
            "que huong", "home", "thien nhien", "nature",
            "moi truong", "environment", "sinh thai", "ecosystem",
            "hanh tinh duy nhat co su song duoc xac nhan"
        ],
        description: "Hành tinh duy nhất hiện được xác nhận có sự sống, có nước lỏng ổn định trên bề mặt.",
        association: "Trái Đất tượng trưng cho sự sống, thiên nhiên, quê hương và sự nuôi dưỡng."
    },

    {
        name: "Sao Hoa",
        displayName: "Sao Hỏa",
        englishName: "Mars",
        type: "Hành tinh đất đá",
        keywords: [
            "sao hoa", "mars", "red planet",
            "hanh tinh do", "mau do", "red",
            "sat be mat", "iron oxide",
            "nui lua lon", "largest volcano",
            "olympus mons", "diem den tham hiem", "exploration",
            "hanh tinh dat da", "terrestrial planet",
            "than chien tranh", "god of war",
            "chien tranh", "war", "suc manh", "strength",
            "dung cam", "courage", "chien dau", "battle",
            "hanh dong", "action", "tham vong", "ambition",
            "nang luong", "energy"
        ],
        description: "Hành tinh đỏ nổi bật với bề mặt giàu oxit sắt và núi lửa Olympus Mons khổng lồ.",
        association: "Mars là vị thần chiến tranh của La Mã, thường tượng trưng cho sức mạnh, lòng dũng cảm và hành động."
    },

    {
        name: "Sao Moc",
        displayName: "Sao Mộc",
        englishName: "Jupiter",
        type: "Hành tinh khí khổng lồ",
        keywords: [
            "sao moc", "jupiter", "largest planet",
            "hanh tinh lon nhat", "lon nhat", "biggest",
            "khong lo", "giant", "gas giant",
            "hanh tinh khi", "khi khong lo",
            "vet do lon", "great red spot",
            "nhieu ve tinh", "many moons",
            "tu truong manh", "strong magnetic field",
            "than toi cao", "king of the gods",
            "vua cac vi than", "king of gods",
            "jove", "than zeus", "zeus",
            "may man", "luck", "thinh vuong", "prosperity",
            "tai loc", "wealth", "tien tai", "fortune",
            "giau co", "riches", "phat trien", "growth",
            "thanh cong", "success", "tri tue", "wisdom",
            "hoc tap", "learning", "kien thuc", "knowledge",
            "hanh phuc", "happiness", "mo rong", "expansion"
        ],
        description: "Hành tinh lớn nhất Hệ Mặt Trời, thuộc nhóm hành tinh khí khổng lồ và có Vết Đỏ Lớn nổi tiếng.",
        association: "Jupiter là vua của các vị thần La Mã, thường được liên hệ với may mắn, thịnh vượng, tài lộc và sự phát triển."
    },

    {
        name: "Sao Tho",
        displayName: "Sao Thổ",
        englishName: "Saturn",
        type: "Hành tinh khí khổng lồ",
        keywords: [
            "sao tho", "saturn", "rings",
            "vanh dai", "co vanh dai", "ringed planet",
            "he thong vanh dai", "ring system",
            "hanh tinh khi", "gas giant",
            "mat do thap", "low density",
            "nhieu ve tinh", "many moons",
            "than nong nghiep", "god of agriculture",
            "than saturn", "cronus", "chronos",
            "thoi gian", "time", "ky luat", "discipline",
            "trach nhiem", "responsibility",
            "kien tri", "perseverance",
            "truong thanh", "maturity",
            "su nghiep", "career", "thanh tuu", "achievement",
            "dia vi", "status", "on dinh", "stability"
        ],
        description: "Hành tinh khí khổng lồ nổi tiếng với hệ thống vành đai rộng lớn, được tạo thành chủ yếu từ băng và đá.",
        association: "Saturn gắn với thần nông nghiệp trong thần thoại La Mã; trong chiêm tinh thường liên hệ với thời gian, kỷ luật và trách nhiệm."
    },

    {
        name: "Sao Thien Vuong",
        displayName: "Sao Thiên Vương",
        englishName: "Uranus",
        type: "Hành tinh băng khổng lồ",
        keywords: [
            "sao thien vuong", "uranus", "ice giant",
            "hanh tinh bang khong lo", "hanh tinh bang",
            "truc quay nghieng", "tilted axis",
            "nghieng gan 98 do", "98 degrees",
            "quay ngang", "sideways rotation",
            "nhiet do rat thap", "extremely cold",
            "khong khi lanh", "cold atmosphere",
            "co vanh dai", "rings",
            "than bau troi", "god of the sky",
            "ouranos", "doi moi", "innovation",
            "doc lap", "independence", "sang tao", "creativity",
            "tu do", "freedom", "khac biet", "originality",
            "cong nghe", "technology", "tuong lai", "future"
        ],
        description: "Hành tinh băng khổng lồ có trục quay nghiêng gần 98 độ, tạo nên chuyển động rất đặc biệt.",
        association: "Uranus gắn với vị thần bầu trời trong thần thoại Hy Lạp, thường được liên hệ với đổi mới, tự do và sáng tạo trong chiêm tinh."
    },

    {
        name: "Sao Hai Vuong",
        displayName: "Sao Hải Vương",
        englishName: "Neptune",
        type: "Hành tinh băng khổng lồ",
        keywords: [
            "sao hai vuong", "neptune", "farthest planet",
            "xa mat troi nhat", "xa nhat", "farthest",
            "hanh tinh xa nhat", "outermost planet",
            "gio manh nhat", "strongest winds",
            "toc do gio cao", "extreme winds",
            "mau xanh", "blue planet",
            "ice giant", "hanh tinh bang khong lo",
            "co vanh dai", "rings",
            "than bien ca", "god of the sea",
            "poseidon", "neptunus", "dai duong", "ocean",
            "bien ca", "sea", "nuoc", "water",
            "giac mo", "dreams", "tri tuong tuong", "imagination",
            "truc giac", "intuition", "bi an", "mystery",
            "tinh than", "spirituality"
        ],
        description: "Hành tinh xa Mặt Trời nhất, thuộc nhóm hành tinh băng khổng lồ và có những cơn gió cực mạnh.",
        association: "Neptune là vị thần biển cả của La Mã, thường được liên hệ với đại dương, trí tưởng tượng và những giấc mơ."
    },

    {
        name: "Mat Trang",
        displayName: "Mặt Trăng",
        englishName: "Moon",
        type: "Vệ tinh tự nhiên",
        keywords: [
            "mat trang", "moon", "natural satellite",
            "ve tinh tu nhien", "ve tinh cua trai dat",
            "earth's moon", "trang tron", "full moon",
            "trang khuyet", "crescent moon",
            "nguyet thuc", "lunar eclipse",
            "nhat thuc", "solar eclipse",
            "be mat day ho", "craters",
            "thuy trieu", "tides",
            "nu than mat trang", "moon goddess",
            "luna", "selene", "artemis", "diana",
            "cam xuc", "emotions", "diu dang", "gentleness",
            "nu tinh", "femininity", "binh yen", "peace",
            "chu ky", "cycles", "giac ngu", "sleep",
            "tinh than", "intuition"
        ],
        description: "Vệ tinh tự nhiên của Trái Đất, có ảnh hưởng quan trọng đến thủy triều và trải qua các pha trăng khác nhau.",
        association: "Mặt Trăng gắn với các nữ thần Mặt Trăng trong nhiều nền văn hóa, thường tượng trưng cho cảm xúc, chu kỳ và sự dịu dàng."
    }
];


/* =========================================
   CAC PHAN TU HTML
========================================= */

const searchToggle = document.getElementById("search-toggle");
const searchContainer = document.getElementById("search-container");
const searchInput = document.getElementById("search-input");
const searchClose = document.getElementById("search-close");
const searchResults = document.getElementById("search-results");


/* =========================================
   CHUAN HOA TU KHOA
========================================= */

function normalizeText(text) {
    return text
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9\s]/g, " ")
        .replace(/\s+/g, " ")
        .trim();
}


/* =========================================
   MO VA DONG THANH TIM KIEM
========================================= */

function openSearch() {
    searchContainer.style.display = "block";
    searchInput.focus();
}

function closeSearch() {
    searchContainer.style.display = "none";
    searchInput.value = "";
    searchResults.innerHTML = "";
}



/* =========================================
   HE THONG TIM KIEM THONG MINH
========================================= */

// Các từ không mang nhiều ý nghĩa khi tìm kiếm
const stopWords = [
    "la", "gi", "nao", "cua", "nhung",
    "cac", "mot", "va", "cho", "toi",
    "theo", "is", "are", "of", "what",
    "which", "who", "does", "do", "a",
    "an", "the", "co", "nhat", "very"
];

// Chuẩn hóa từ khóa tìm kiếm
function cleanSearchQuery(keyword) {
    return normalizeText(keyword)
        .split(" ")
        .filter(word =>
            word.length > 0 &&
            !stopWords.includes(word)
        )
        .join(" ")
        .trim();
}


/* =========================================
   CAC NHOM TIM KIEM CO Y NGHIA CU THE
========================================= */

// Những nhóm này được xác định trước để tránh
// trả về thiên thể không thuộc nhóm đang tìm.

const searchIntents = [
    {
        aliases: [
            "hanh tinh khi",
            "cac hanh tinh khi",
            "gas giant",
            "gas giants",
            "gas planet",
            "gas planets"
        ],
        targets: ["Sao Moc", "Sao Tho"]
    },

    {
        aliases: [
            "hanh tinh dat da",
            "hanh tinh da",
            "cac hanh tinh dat da",
            "terrestrial planet",
            "terrestrial planets",
            "rocky planet",
            "rocky planets"
        ],
        targets: [
            "Sao Thuy",
            "Sao Kim",
            "Trai Dat",
            "Sao Hoa"
        ]
    },

    {
        aliases: [
            "hanh tinh bang",
            "hanh tinh bang khong lo",
            "ice giant",
            "ice giants"
        ],
        targets: ["Sao Thien Vuong", "Sao Hai Vuong"]
    },

    {
        aliases: [
            "vanh dai",
            "co vanh dai",
            "he thong vanh dai",
            "ringed planet",
            "ringed planets",
            "rings"
        ],
        targets: [
            "Sao Moc",
            "Sao Tho",
            "Sao Thien Vuong",
            "Sao Hai Vuong"
        ]
    },

    {
        aliases: [
            "nong nhat",
            "hottest",
            "hottest planet"
        ],
        targets: ["Sao Kim"]
    },

    {
        aliases: [
            "lon nhat",
            "largest",
            "biggest",
            "largest planet"
        ],
        targets: ["Sao Moc"]
    },

    {
        aliases: [
            "nho nhat",
            "smallest",
            "smallest planet"
        ],
        targets: ["Sao Thuy"]
    },

    {
        aliases: [
            "gan mat troi nhat",
            "gan nhat mat troi",
            "closest to the sun",
            "nearest to the sun"
        ],
        targets: ["Sao Thuy"]
    },

    {
        aliases: [
            "xa mat troi nhat",
            "xa nhat mat troi",
            "farthest from the sun",
            "farthest planet",
            "outermost planet"
        ],
        targets: ["Sao Hai Vuong"]
    },

    {
        aliases: [
            "co su song",
            "su song",
            "life",
            "supports life",
            "habitable planet"
        ],
        targets: ["Trai Dat"]
    },

    {
        aliases: [
            "tinh yeu",
            "love",
            "romance",
            "sac dep",
            "beauty"
        ],
        targets: ["Sao Kim"]
    },

    {
        aliases: [
            "tien tai",
            "tai loc",
            "giau co",
            "wealth",
            "fortune",
            "prosperity",
            "may man",
            "luck"
        ],
        targets: ["Sao Moc"]
    },

    {
        aliases: [
            "hoc tap",
            "learning",
            "kien thuc",
            "knowledge"
        ],
        targets: ["Sao Thuy", "Sao Moc"]
    },

    {
        aliases: [
            "chien tranh",
            "war",
            "hanh tinh do",
            "red planet"
        ],
        targets: ["Sao Hoa"]
    },

    {
        aliases: [
            "thoi gian",
            "time",
            "ky luat",
            "discipline"
        ],
        targets: ["Sao Tho"]
    },

    {
        aliases: [
            "doi moi",
            "innovation",
            "sang tao",
            "creativity"
        ],
        targets: ["Sao Thien Vuong"]
    },

    {
        aliases: [
            "giac mo",
            "dreams",
            "dai duong",
            "ocean"
        ],
        targets: ["Sao Hai Vuong"]
    },

    {
        aliases: [
            "cam xuc",
            "emotions",
            "binh yen",
            "peace"
        ],
        targets: ["Mat Trang"]
    }
];


/* =========================================
   TIM CAC Y DINH TRONG CAU TIM KIEM
========================================= */

function findSearchIntents(query) {
    return searchIntents.filter(intent =>
        intent.aliases.some(alias =>
            query.includes(normalizeText(alias))
        )
    );
}


/* =========================================
   CHAM DIEM DO PHU HOP
========================================= */

function getSearchScore(body, query) {
    const fields = [
        { value: body.displayName, weight: 200 },
        { value: body.name, weight: 200 },
        { value: body.englishName, weight: 200 },
        { value: body.type, weight: 150 },
        { value: body.description, weight: 80 },
        { value: body.association, weight: 80 },
        ...body.keywords.map(keyword => ({
            value: keyword,
            weight: 120
        }))
    ];

    const queryWords = query.split(" ").filter(Boolean);

    if (queryWords.length === 0) {
        return 0;
    }

    let highestScore = 0;

    fields.forEach(field => {
        const content = normalizeText(field.value);

        // Khớp nguyên cụm từ
        if (content === query) {
            highestScore = Math.max(
                highestScore,
                field.weight + 50
            );
            return;
        }

        if (content.includes(query)) {
            highestScore = Math.max(
                highestScore,
                field.weight
            );
            return;
        }

        // Tất cả từ phải xuất hiện trong cùng một trường dữ liệu
        const allWordsMatch = queryWords.every(word => {
            const regex = new RegExp(
                `(^| )${word}( |$)`
            );

            return regex.test(content);
        });

        if (allWordsMatch) {
            highestScore = Math.max(
                highestScore,
                field.weight - 30
            );
        }
    });

    return highestScore;
}


/* =========================================
   LOC KET QUA TIM KIEM
========================================= */

function searchCelestialBodies(keyword) {
    const query = cleanSearchQuery(keyword);

    if (!query) {
        return [];
    }

    // Kiểm tra xem người dùng có tìm theo nhóm ý nghĩa không
    const matchedIntents = findSearchIntents(query);

    if (matchedIntents.length > 0) {

        // Nếu có nhiều điều kiện, lấy phần giao của các nhóm.
        let allowedNames = new Set(
            matchedIntents[0].targets
        );

        matchedIntents.slice(1).forEach(intent => {
            allowedNames = new Set(
                [...allowedNames].filter(name =>
                    intent.targets.includes(name)
                )
            );
        });

        return celestialBodies
            .filter(body => allowedNames.has(body.name))
            .map(body => ({
                body,
                score: getSearchScore(body, query)
            }))
            .sort((a, b) => b.score - a.score)
            .map(item => item.body);
    }

    // Nếu không thuộc nhóm đặc biệt thì tìm trong dữ liệu
    return celestialBodies
        .map(body => ({
            body,
            score: getSearchScore(body, query)
        }))
        .filter(item => item.score > 0)
        .sort((a, b) => b.score - a.score)
        .map(item => item.body);
}


/* =========================================
   HIEN THI KET QUA
========================================= */

function displaySearchResults(keyword) {
    searchResults.innerHTML = "";

    const results = searchCelestialBodies(keyword);

    if (!normalizeText(keyword)) {
        return;
    }

    if (results.length === 0) {
        searchResults.textContent =
            "Không tìm thấy thiên thể phù hợp. Hãy thử từ khóa khác.";
        return;
    }

    results.forEach(body => {
        const resultItem = document.createElement("button");

        resultItem.className = "search-result-item";
        resultItem.type = "button";

        const name = document.createElement("span");
        name.className = "result-name";
        name.textContent =
            `${body.displayName} (${body.englishName})`;

        const type = document.createElement("span");
        type.className = "result-type";
        type.textContent = body.type;

        const description = document.createElement("span");
        description.className = "result-description";
        description.textContent = body.description;

        const association = document.createElement("span");
        association.className = "result-association";
        association.textContent = body.association;

        resultItem.append(
            name,
            type,
            description,
            association
        );

        // Giữ nguyên kết nối với mô hình 3D
        resultItem.addEventListener("click", () => {
            document.dispatchEvent(
                new CustomEvent("search-celestial-body", {
                    detail: { name: body.name }
                })
            );

            closeSearch();
        });

        searchResults.appendChild(resultItem);
    });
}



/* =========================================
   CAC SU KIEN TIM KIEM
========================================= */

// Bam nut tim kiem
searchToggle.addEventListener("click", event => {
    event.stopPropagation();

    if (searchContainer.style.display === "block") {
        closeSearch();
    } else {
        openSearch();
    }
});

// Nhap tu khoa
searchInput.addEventListener("input", () => {
    displaySearchResults(searchInput.value);
});

// Bam nut dong
searchClose.addEventListener("click", event => {
    event.stopPropagation();
    closeSearch();
});

// Bam ben ngoai thi dong
document.addEventListener("click", event => {
    if (
        !searchContainer.contains(event.target) &&
        !searchToggle.contains(event.target)
    ) {
        closeSearch();
    }
});

// Nhan ESC de dong
document.addEventListener("keydown", event => {
    if (event.key === "Escape") {
        closeSearch();
    }
});

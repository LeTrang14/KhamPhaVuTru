import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";import { Star } from "./explore/Star.js";
import { CelestialBody } from "./explore/CelestialBody.js";
import { Planet } from "./explore/Planet.js";
import { Moon } from "./explore/Moon.js";
import { CameraManager } from "./explore/CameraManager.js";
import { InteractionManager } from "./explore/InteractionManager.js";
import { SpaceScene } from "./explore/SpaceScene.js";
import { createPlanetTexture } from "./explore/TextureManager.js";
import { planetData } from "./explore/PlanetData.js";

// ======================================
// 1. KHOI TAO KHONG GIAN 3D
// ======================================

const solarSystemElement = document.getElementById("solar-system");

const spaceScene = new SpaceScene(solarSystemElement);

const scene = spaceScene.scene;
const camera = spaceScene.camera;
const renderer = spaceScene.renderer;

// ======================================
// 3. TAO MAT TROI
// ======================================

const sunGeometry = new THREE.SphereGeometry(3, 64, 64);

const sunMaterial = new THREE.MeshBasicMaterial({
    color: 0xffaa22
});

const sunBody = new CelestialBody(
    scene,
    sunGeometry,
    sunMaterial,
    {
        name: "Mat Troi",
        size: 3
    }
);

const sun = sunBody.mesh;


// ======================================
// 5. TAO NEN SAO
// ======================================

const starField = new Star(scene);



 // ======================================
 // 7. TAO HANH TINH VA QUY DAO
 // ======================================

const planets = [];
const clickableObjects = [sun];

let moonObject = null;

planetData.forEach((data) => {

    const texture = createPlanetTexture(
        data.type,
        data.color,
        data.detail
    );

    const planetObject = new Planet(
        scene,
        data,
        texture
    );

    const planet = planetObject.mesh;
    const pivot = planetObject.pivot;

    planets.push(planetObject);
    clickableObjects.push(planet);

    // ==================================
    // 8. MAT TRANG QUAY QUANH TRAI DAT
    // ==================================

    if (data.name === "Trai Dat") {

        const moonTexture = createPlanetTexture(
            "crater",
            "#999999",
            "#555555"
        );

        const moon = new Moon(
            pivot,
            data.distance,
            moonTexture
        );

        clickableObjects.push(moon.mesh);

        moonObject = {
            mesh: moon.mesh,
            data: moon.data
        };

        planetObject.moonPivot = moon.pivot;
    }

    // ==================================
    // 9. VANH DAI SAO THO
    // ==================================

    if (data.name === "Sao Tho") {

        const ringGeometry = new THREE.RingGeometry(
            data.size * 1.2,
            data.size * 1.6,
            96
        );

        const ringMaterial = new THREE.MeshBasicMaterial({
            color: 0xd8c18c,
            side: THREE.DoubleSide,
            transparent: true,
            opacity: 0.8
        });

        const ring = new THREE.Mesh(
            ringGeometry,
            ringMaterial
        );

        ring.rotation.x = -Math.PI / 2.5;
        ring.position.x = data.distance;

        pivot.add(ring);

        planetObject.ring = ring;
    }

});





// ======================================
// 10. THONG TIN CHI TIET CAC HANH TINH
// ======================================

const planetInformation = {

    "Mat Troi": {
        name: "MẶT TRỜI",
        type: "Ngôi sao ở trung tâm hệ Mặt Trời",
        description: "Mặt Trời là ngôi sao nằm ở trung tâm hệ Mặt Trời. Đây là nguồn cung cấp ánh sáng và năng lượng chủ yếu cho các hành tinh.",
        distance: "Trung tâm hệ Mặt Trời",
        diameter: "Khoảng 1,39 triệu km",
        period: "Khoảng 225–250 triệu năm quanh Ngân Hà",
        temperature: "Khoảng 5.500°C ở bề mặt",
        fact: "Ánh sáng từ Mặt Trời mất khoảng 8 phút 20 giây để đến Trái Đất."
    },

    "Sao Thuy": {
        name: "SAO THỦY",
        type: "Hành tinh thứ nhất tính từ Mặt Trời",
        description: "Sao Thủy là hành tinh nhỏ nhất trong hệ Mặt Trời và nằm gần Mặt Trời nhất. Bề mặt của nó có nhiều miệng hố va chạm.",
        distance: "57,9 triệu km",
        diameter: "4.879 km",
        period: "88 ngày",
        temperature: "Khoảng -180°C đến 430°C",
        fact: "Sao Thủy không có vệ tinh tự nhiên và có sự chênh lệch nhiệt độ ngày đêm rất lớn."
    },

    "Sao Kim": {
        name: "SAO KIM",
        type: "Hành tinh thứ hai tính từ Mặt Trời",
        description: "Sao Kim có kích thước gần giống Trái Đất. Bầu khí quyển dày đặc khiến hành tinh này có nhiệt độ bề mặt rất cao.",
        distance: "108,2 triệu km",
        diameter: "12.104 km",
        period: "225 ngày",
        temperature: "Khoảng 465°C",
        fact: "Sao Kim là hành tinh nóng nhất trong hệ Mặt Trời."
    },

    "Trai Dat": {
        name: "TRÁI ĐẤT",
        type: "Hành tinh thứ ba tính từ Mặt Trời",
        description: "Trái Đất là hành tinh chúng ta đang sinh sống. Đây là nơi duy nhất hiện nay được biết đến có sự sống và có lượng nước lỏng phong phú trên bề mặt.",
        distance: "149,6 triệu km",
        diameter: "12.742 km",
        period: "365,25 ngày",
        temperature: "Trung bình khoảng 15°C",
        fact: "Khoảng 71% bề mặt Trái Đất được bao phủ bởi nước."
    },

    "Sao Hoa": {
        name: "SAO HỎA",
        type: "Hành tinh thứ tư tính từ Mặt Trời",
        description: "Sao Hỏa có bề mặt màu đỏ đặc trưng do các khoáng chất chứa sắt bị oxy hóa. Đây cũng là một trong những mục tiêu nghiên cứu quan trọng trong việc tìm kiếm dấu hiệu sự sống ngoài Trái Đất.",
        distance: "227,9 triệu km",
        diameter: "6.779 km",
        period: "687 ngày",
        temperature: "Trung bình khoảng -65°C",
        fact: "Sao Hỏa có ngọn núi lửa Olympus Mons, một trong những núi lửa lớn nhất được biết đến trong hệ Mặt Trời."
    },

    "Sao Moc": {
        name: "SAO MỘC",
        type: "Hành tinh thứ năm tính từ Mặt Trời",
        description: "Sao Mộc là hành tinh lớn nhất trong hệ Mặt Trời. Đây là một hành tinh khí khổng lồ với những dải mây đặc trưng.",
        distance: "778,6 triệu km",
        diameter: "139.820 km",
        period: "Khoảng 11,86 năm",
        temperature: "Khoảng -110°C ở tầng mây",
        fact: "Vết Đỏ Lớn của Sao Mộc là một cơn bão khổng lồ đã tồn tại trong thời gian rất dài."
    },

    "Sao Tho": {
        name: "SAO THỔ",
        type: "Hành tinh thứ sáu tính từ Mặt Trời",
        description: "Sao Thổ là hành tinh khí khổng lồ nổi bật với hệ thống vành đai rộng lớn được tạo thành chủ yếu từ băng, đá và bụi.",
        distance: "1,43 tỷ km",
        diameter: "116.460 km",
        period: "Khoảng 29,4 năm",
        temperature: "Khoảng -140°C ở tầng mây",
        fact: "Sao Thổ có mật độ trung bình thấp hơn nước."
    },

    "Sao Thien Vuong": {
        name: "SAO THIÊN VƯƠNG",
        type: "Hành tinh thứ bảy tính từ Mặt Trời",
        description: "Sao Thiên Vương là một hành tinh băng khổng lồ có màu xanh nhạt. Hành tinh này có trục quay nghiêng rất lớn so với mặt phẳng quỹ đạo.",
        distance: "2,87 tỷ km",
        diameter: "50.724 km",
        period: "Khoảng 84 năm",
        temperature: "Khoảng -195°C",
        fact: "Sao Thiên Vương gần như quay nghiêng trên một bên khi chuyển động quanh Mặt Trời."
    },

    "Sao Hai Vuong": {
        name: "SAO HẢI VƯƠNG",
        type: "Hành tinh thứ tám tính từ Mặt Trời",
        description: "Sao Hải Vương là hành tinh xa Mặt Trời nhất trong tám hành tinh. Nó có màu xanh lam và thường xuất hiện những cơn gió rất mạnh.",
        distance: "4,5 tỷ km",
        diameter: "49.244 km",
        period: "Khoảng 165 năm",
        temperature: "Khoảng -200°C",
        fact: "Sao Hải Vương được phát hiện nhờ các tính toán toán học trước khi được quan sát trực tiếp."
    },

    "Mat Trang": {
        name: "MẶT TRĂNG",
        type: "Vệ tinh tự nhiên của Trái Đất",
        description: "Mặt Trăng là vệ tinh tự nhiên duy nhất của Trái Đất. Bề mặt của nó có nhiều miệng hố được hình thành do va chạm với các thiên thể.",
        distance: "Khoảng 384.400 km từ Trái Đất",
        diameter: "3.475 km",
        period: "Khoảng 27,3 ngày quanh Trái Đất",
        temperature: "Khoảng -173°C đến 127°C",
        fact: "Mặt Trăng luôn hướng gần như cùng một mặt về phía Trái Đất."
    }

};


// ======================================
// 11. KHOI TAO KHUNG 3D HANH TINH CHI TIET
// ======================================

const detailContainer = document.getElementById("detail-planet-view");

const detailScene = new THREE.Scene();

const detailCamera = new THREE.PerspectiveCamera(
    45,
    1,
    0.1,
    100
);

detailCamera.position.set(0, 0, 8);
detailCamera.lookAt(0, 0, 0);

// Anh sang rieng cho hanh tinh chi tiet
detailScene.add(
    new THREE.AmbientLight(0xffffff, 1.2)
);

const detailLight = new THREE.DirectionalLight(
    0xffffff,
    2.5
);

detailLight.position.set(-5, 5, 8);
detailScene.add(detailLight);

// Renderer rieng
const detailRenderer = new THREE.WebGLRenderer({
    antialias: true,
    alpha: true
});

detailRenderer.setPixelRatio(
    Math.min(window.devicePixelRatio, 2)
);

detailRenderer.setSize(
    detailContainer.clientWidth,
    detailContainer.clientHeight
);

detailRenderer.outputColorSpace = THREE.SRGBColorSpace;

detailContainer.appendChild(detailRenderer.domElement);

// Nhom chua hanh tinh phong to
const detailGroup = new THREE.Group();
detailScene.add(detailGroup);

let detailMesh = null;
let selectedPlanetIndex = -1;
let detailIsOpen = false;

const cameraManager = new CameraManager(
    camera,
    renderer,
    solarSystemElement,
    () => detailIsOpen
);

// ======================================
// 12. CAC THANH PHAN GIAO DIEN
// ======================================

const detailOverlay = document.getElementById("detail-overlay");

const detailName = document.getElementById("detail-name");
const detailType = document.getElementById("detail-type");
const detailDescription = document.getElementById("detail-description");

const detailDistance = document.getElementById("detail-distance");
const detailDiameter = document.getElementById("detail-diameter");
const detailPeriod = document.getElementById("detail-period");
const detailTemperature = document.getElementById("detail-temperature");
const detailFact = document.getElementById("detail-fact");

const previousButton = document.getElementById("prev-planet");
const nextButton = document.getElementById("next-planet");


// ======================================
// 13. CAP NHAT BANG THONG TIN
// ======================================

function updateDetailInfo(data) {

    const info = planetInformation[data.name];

    if (!info) return;

    detailName.textContent = info.name;
    detailType.textContent = info.type;

    detailDescription.textContent = info.description;

    detailDistance.textContent = info.distance;
    detailDiameter.textContent = info.diameter;
    detailPeriod.textContent = info.period;
    detailTemperature.textContent = info.temperature;

    detailFact.textContent = info.fact;
}


// ======================================
// 14. HIEN THI HANH TINH PHONG TO
// ======================================

function showDetailPlanet(selectedObject) {

    // Xoa hanh tinh chi tiet cu
    while (detailGroup.children.length > 0) {

        const child = detailGroup.children[0];
        detailGroup.remove(child);
    }

    detailMesh = null;

    // Tao ban sao hanh tinh duoc chon
    const clone = selectedObject.clone();

    // Dua hanh tinh ve trung tam khung hinh
    clone.position.set(0, 0, 0);
    clone.rotation.set(0, 0, 0);

    // Tat ca hanh tinh co cung kich thuoc hien thi
    const originalSize = selectedObject.userData.planetData.size;

    const displaySize = 2.6;

    const scale = displaySize / originalSize;

    // Khong con zoom rieng trong che do chi tiet
    detailGroup.scale.setScalar(scale);

    detailGroup.add(clone);

    detailMesh = clone;

    // Neu la Sao Tho thi hien thi ca vanh dai
    const selectedPlanet = planets.find(
        (planet) => planet.mesh === selectedObject
    );

    if (selectedPlanet && selectedPlanet.ring) {

        const ringClone = selectedPlanet.ring.clone();

        ringClone.position.set(0, 0, 0);

        detailGroup.add(ringClone);
    }

    // Cap nhat thong tin
    updateDetailInfo(selectedObject.userData.planetData);
}


// ======================================
// 15. MO CHE DO XEM CHI TIET
// ======================================

function openDetail(selectedObject) {

    const data = selectedObject.userData.planetData;

    if (!data) return;

    // Xac dinh vi tri cua hanh tinh trong danh sach 8 hanh tinh
    selectedPlanetIndex = planets.findIndex(
        (planet) => planet.mesh === selectedObject
    );

    // Mo giao dien
    detailIsOpen = true;

    detailOverlay.classList.add("active");
    solarSystemElement.classList.add("detail-blurred");

    // Hien thi hanh tinh
    showDetailPlanet(selectedObject);

    // Cap nhat kich thuoc khung 3D
    resizeDetailRenderer();
}
// Nhan yeu cau tim kiem tu search.js
document.addEventListener("search-celestial-body", (event) => {
    const targetName = event.detail.name;

    const selectedObject = clickableObjects.find(object => {
        const data = object.userData.planetData;
        return data && data.name === targetName;
    });

    if (selectedObject) {
        openDetail(selectedObject);
    }
});

// ======================================
// 16. DONG CHE DO XEM CHI TIET
// ======================================

function closeDetail() {

    if (!detailIsOpen) return;

    detailIsOpen = false;

    detailOverlay.classList.remove("active");
    solarSystemElement.classList.remove("detail-blurred");

    selectedPlanetIndex = -1;
}


// ======================================
// 17. CHUYEN HANH TINH BANG MUI TEN
// ======================================

function changePlanet(direction) {

    if (!detailIsOpen) return;

    // Neu dang xem Mat Troi hoac Mat Trang
    // Mui ten se chuyen vao danh sach 8 hanh tinh
    if (selectedPlanetIndex === -1) {

        selectedPlanetIndex = direction > 0
            ? 0
            : planets.length - 1;

    } else {

        selectedPlanetIndex =
            (selectedPlanetIndex + direction + planets.length)
            % planets.length;
    }

    const selectedPlanet = planets[selectedPlanetIndex];

    showDetailPlanet(selectedPlanet.mesh);
}

// Nut hanh tinh truoc
previousButton.addEventListener("click", (event) => {

    event.stopPropagation();

    changePlanet(-1);
});

// Nut hanh tinh tiep theo
nextButton.addEventListener("click", (event) => {

    event.stopPropagation();

    changePlanet(1);
});


// ======================================
// 18. NHAN DIEN KHI NHAP HANH TINH
// ======================================

const interactionManager = new InteractionManager(
    renderer,
    camera,
    clickableObjects,
    cameraManager,
    () => detailIsOpen,
    openDetail
);

// ======================================
// 19. NHAP BEN NGOAI HANH TINH DE THOAT
// ======================================

const detailRaycaster = new THREE.Raycaster();
const detailMouse = new THREE.Vector2();

// Khung 3D ben phai
detailRenderer.domElement.addEventListener("click", (event) => {

    if (!detailIsOpen || !detailMesh) return;

    const rect = detailRenderer.domElement.getBoundingClientRect();

    detailMouse.x =
        ((event.clientX - rect.left) / rect.width) * 2 - 1;

    detailMouse.y =
        -((event.clientY - rect.top) / rect.height) * 2 + 1;

    detailRaycaster.setFromCamera(
        detailMouse,
        detailCamera
    );

    // Kiem tra xem nguoi dung co nhap trung hanh tinh khong
    const intersects = detailRaycaster.intersectObjects(
        detailGroup.children,
        true
    );

    // Neu khong nhap trung hanh tinh thi dong
    if (intersects.length === 0) {

        closeDetail();
    }
});

// Nhap vao khoang trong cua overlay ben ngoai bang thong tin
detailOverlay.addEventListener("click", (event) => {

    if (event.target === detailOverlay) {

        closeDetail();
    }
});

// Bam ESC cung co the thoat
document.addEventListener("keydown", (event) => {

    if (event.key === "Escape") {

        closeDetail();
    }
});


// ======================================
// 20. DIEU KHIEN TOC DO MO PHONG
// ======================================

let simulationSpeed = 1;

const clock = new THREE.Clock();

const speedButtons = document.querySelectorAll(".speed-btn");

speedButtons.forEach((button) => {

    button.addEventListener("click", () => {

        simulationSpeed = Number(button.dataset.speed);

        speedButtons.forEach((btn) => {
            btn.classList.remove("active");
        });

        button.classList.add("active");
    });
});


// ======================================
// 21. THAY DOI KICH THUOC KHUNG 3D CHI TIET
// ======================================

function resizeDetailRenderer() {

    const width = detailContainer.clientWidth;
    const height = detailContainer.clientHeight;

    if (width === 0 || height === 0) return;

    detailCamera.aspect = width / height;
    detailCamera.updateProjectionMatrix();

    detailRenderer.setSize(width, height);
}


// ======================================
// 22. HAM ANIMATION
// ======================================

function animate() {

    requestAnimationFrame(animate);

    const deltaTime = clock.getDelta();

    // Thoi gian mo phong
    const simulatedTime = deltaTime * simulationSpeed;

    planets.forEach((planet) => {

        // Hanh tinh quay quanh Mat Troi
        const orbitalPeriod = planet.period * 86400;

        const orbitalSpeed =
            (2 * Math.PI * simulatedTime) / orbitalPeriod;

        planet.pivot.rotation.y += orbitalSpeed;

        // Hanh tinh tu xoay quanh truc
        if (simulationSpeed !== 0) {

            planet.mesh.rotation.y += deltaTime * 0.3;
        }

        // Mat Trang quay quanh Trai Dat
        if (planet.moonPivot) {

            const moonPeriod = 27.3 * 86400;

            const moonSpeed =
                (2 * Math.PI * simulatedTime) / moonPeriod;

            planet.moonPivot.rotation.y += moonSpeed;
        }
    });

    // Xoay nhe hanh tinh trong che do chi tiet
    if (detailIsOpen && detailMesh) {

        detailMesh.rotation.y += deltaTime * 0.15;

        detailRenderer.render(
            detailScene,
            detailCamera
        );
    }

    // Render he Mat Troi
    renderer.render(scene, camera);
}

animate();


// ======================================
// 23. THAY DOI KICH THUOC MAN HINH
// ======================================

window.addEventListener("resize", () => {

    camera.aspect = window.innerWidth / window.innerHeight;
    camera.updateProjectionMatrix();

    renderer.setSize(
        window.innerWidth,
        window.innerHeight
    );

    resizeDetailRenderer();
});

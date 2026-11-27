import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export function createPlanetTexture(type, baseColor, detailColor) {

    const canvas = document.createElement("canvas");
    canvas.width = 1024;
    canvas.height = 512;

    const ctx = canvas.getContext("2d");

    ctx.fillStyle = baseColor;
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    // Hoa tiet mieng ho
    if (type === "crater") {

        for (let i = 0; i < 180; i++) {

            const x = Math.random() * canvas.width;
            const y = Math.random() * canvas.height;
            const r = 3 + Math.random() * 25;

            ctx.beginPath();
            ctx.arc(x, y, r, 0, Math.PI * 2);

            ctx.fillStyle = i % 2 === 0
                ? detailColor
                : "#ffffff22";

            ctx.fill();
        }
    }

    // Cac dai may
    if (type === "cloud") {

        for (let i = 0; i < 45; i++) {

            const y = Math.random() * canvas.height;

            ctx.fillStyle = detailColor;
            ctx.globalAlpha = 0.2 + Math.random() * 0.5;

            ctx.fillRect(
                0,
                y,
                canvas.width,
                5 + Math.random() * 35
            );
        }

        ctx.globalAlpha = 1;
    }

    // Dai may Sao Moc
    if (type === "jupiter") {

        const colors = [
            "#d7a16b",
            "#f5d7a0",
            "#bd744e",
            "#e8c38e",
            "#f2e2bd"
        ];

        for (let i = 0; i < 35; i++) {

            ctx.fillStyle = colors[i % colors.length];
            ctx.globalAlpha = 0.8;

            ctx.fillRect(
                0,
                i * 16,
                canvas.width,
                8 + Math.random() * 12
            );
        }

        // Vet Do Lon
        ctx.beginPath();
        ctx.ellipse(680, 300, 65, 28, 0, 0, Math.PI * 2);
        ctx.fillStyle = "#b85c40";
        ctx.fill();

        ctx.globalAlpha = 1;
    }

    // Luc dia va may Trai Dat
    if (type === "earth") {

        ctx.fillStyle = "#268b42";

        for (let i = 0; i < 18; i++) {

            const x = Math.random() * canvas.width;
            const y = Math.random() * canvas.height;

            ctx.beginPath();

            ctx.ellipse(
                x,
                y,
                30 + Math.random() * 80,
                20 + Math.random() * 45,
                Math.random() * 3,
                0,
                Math.PI * 2
            );

            ctx.fill();
        }

        // May trang
        ctx.fillStyle = "#ffffff";
        ctx.globalAlpha = 0.25;

        for (let i = 0; i < 40; i++) {

            ctx.beginPath();

            ctx.ellipse(
                Math.random() * canvas.width,
                Math.random() * canvas.height,
                30,
                8,
                0,
                0,
                Math.PI * 2
            );

            ctx.fill();
        }

        ctx.globalAlpha = 1;
    }

    const texture = new THREE.CanvasTexture(canvas);
    texture.colorSpace = THREE.SRGBColorSpace;

    return texture;
}

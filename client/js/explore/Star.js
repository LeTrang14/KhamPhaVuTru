import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class Star {

    constructor(scene) {
        this.scene = scene;
        this.stars = null;

        this.createStars();
    }

    createStars() {

        const starGeometry = new THREE.BufferGeometry();
        const starPositions = [];

        // Tạo 2000 ngôi sao
        for (let i = 0; i < 2000; i++) {

            const x = (Math.random() - 0.5) * 200;
            const y = (Math.random() - 0.5) * 200;
            const z = (Math.random() - 0.5) * 200;

            starPositions.push(x, y, z);
        }

        starGeometry.setAttribute(
            "position",
            new THREE.Float32BufferAttribute(starPositions, 3)
        );

        const starMaterial = new THREE.PointsMaterial({
            color: 0xffffff,
            size: 0.15
        });

        this.stars = new THREE.Points(
            starGeometry,
            starMaterial
        );

        this.scene.add(this.stars);
    }
}


import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class SpaceScene {
    constructor(solarSystemElement) {
        this.solarSystemElement = solarSystemElement;

        this.createScene();
        this.createCamera();
        this.createRenderer();
        this.createLighting();
    }

    // Khoi tao khong gian 3D
    createScene() {
        this.scene = new THREE.Scene();
        this.scene.background = new THREE.Color(0x02030a);
    }

    // Khoi tao camera
    createCamera() {
        this.camera = new THREE.PerspectiveCamera(
            60,
            window.innerWidth / window.innerHeight,
            0.1,
            1000
        );

        this.camera.position.set(0, 12, 30);
        this.camera.lookAt(0, 0, 0);
    }

    // Khoi tao renderer
    createRenderer() {
        this.renderer = new THREE.WebGLRenderer({
            antialias: true
        });

        this.renderer.setSize(
            window.innerWidth,
            window.innerHeight
        );

        this.renderer.setPixelRatio(
            Math.min(window.devicePixelRatio, 2)
        );

        this.solarSystemElement.appendChild(
            this.renderer.domElement
        );
    }

    // Khoi tao anh sang
    createLighting() {
        this.scene.add(
            new THREE.AmbientLight(0xffffff, 0.7)
        );

        const sunlight = new THREE.PointLight(0xffffff, 3);

        sunlight.position.set(0, 0, 0);

        this.scene.add(sunlight);
    }
}

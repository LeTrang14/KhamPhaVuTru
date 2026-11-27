
import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class InteractionManager {
    constructor(
        renderer,
        camera,
        clickableObjects,
        cameraManager,
        isDetailOpen,
        onSelectPlanet
    ) {
        this.renderer = renderer;
        this.camera = camera;
        this.clickableObjects = clickableObjects;
        this.cameraManager = cameraManager;
        this.isDetailOpen = isDetailOpen;
        this.onSelectPlanet = onSelectPlanet;

        this.raycaster = new THREE.Raycaster();
        this.mouse = new THREE.Vector2();

        this.addEventListeners();
    }

    // Nhan dien khi nhap vao hanh tinh
    addEventListeners() {
        this.renderer.domElement.addEventListener("click", (event) => {

            // Khong chon hanh tinh neu dang xem chi tiet
            if (this.isDetailOpen()) return;

            // Neu vua keo camera thi khong mo chi tiet
            if (this.cameraManager.consumeDrag()) {
                return;
            }

            const rect = this.renderer.domElement.getBoundingClientRect();

            this.mouse.x =
                ((event.clientX - rect.left) / rect.width) * 2 - 1;

            this.mouse.y =
                -((event.clientY - rect.top) / rect.height) * 2 + 1;

            this.raycaster.setFromCamera(this.mouse, this.camera);

            const intersects = this.raycaster.intersectObjects(
                this.clickableObjects,
                false
            );

            if (intersects.length > 0) {

                const selectedPlanet = intersects[0].object;

                this.onSelectPlanet(selectedPlanet);

                console.log(
                    "Ban da chon:",
                    selectedPlanet.userData.planetData.name
                );
            }
        });
    }
}

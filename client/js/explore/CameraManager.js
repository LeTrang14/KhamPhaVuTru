
import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class CameraManager {
    constructor(camera, renderer, solarSystemElement, isDetailOpen) {
        this.camera = camera;
        this.renderer = renderer;
        this.solarSystemElement = solarSystemElement;
        this.isDetailOpen = isDetailOpen;

        // Vi tri camera ban dau
        this.initialCameraPosition = new THREE.Vector3(0, 12, 30);
        this.initialTarget = new THREE.Vector3(0, 0, 0);

        // Vi tri camera dang nhin den
        this.cameraTarget = new THREE.Vector3(0, 0, 0);

        // Gioi han zoom
        this.minZoomDistance = 18;
        this.maxZoomDistance = 85;

        // Trang thai keo chuot
        this.isDragging = false;
        this.hasDragged = false;

        this.pointerStartX = 0;
        this.pointerStartY = 0;

        this.previousPointerX = 0;
        this.previousPointerY = 0;

        this.createControls();
        this.addControlStyles();
        this.addEventListeners();
    }

    // Tao cac nut dieu khien
    createControls() {
        const viewControls = document.createElement("div");

        viewControls.id = "view-controls";

        viewControls.innerHTML = `
            <button id="zoom-out" title="Thu nhỏ">−</button>
            <button id="zoom-in" title="Phóng to">+</button>
            <button id="reset-view" title="Trở về toàn cảnh">Toàn cảnh</button>
        `;

        this.solarSystemElement.appendChild(viewControls);
    }

    // CSS cho cac nut dieu khien
    addControlStyles() {
        const viewStyle = document.createElement("style");

        viewStyle.textContent = `
            #view-controls {
                position: fixed;
                left: 20px;
                bottom: 25px;
                z-index: 20;
                display: flex;
                gap: 8px;
                align-items: center;
            }

            #view-controls button {
                height: 38px;
                min-width: 38px;
                padding: 0 12px;
                border: 1px solid rgba(120, 170, 255, 0.4);
                border-radius: 8px;
                background: rgba(8, 18, 40, 0.85);
                color: white;
                font-size: 17px;
                cursor: pointer;
                backdrop-filter: blur(8px);
                transition: 0.2s;
            }

            #view-controls button:hover {
                background: rgba(40, 80, 150, 0.9);
                border-color: rgba(150, 200, 255, 0.8);
            }

            #view-controls #reset-view {
                font-size: 12px;
            }

            #solar-system canvas:first-child {
                cursor: grab;
                touch-action: none;
            }

            #solar-system canvas:first-child:active {
                cursor: grabbing;
            }
        `;

        document.head.appendChild(viewStyle);
    }

    // Ham zoom toan bo he Mat Troi
    zoomSolarSystem(factor) {
        const direction = new THREE.Vector3().subVectors(
            this.camera.position,
            this.cameraTarget
        );

        const distance = direction.length();

        const newDistance = THREE.MathUtils.clamp(
            distance * factor,
            this.minZoomDistance,
            this.maxZoomDistance
        );

        direction.setLength(newDistance);

        this.camera.position.copy(this.cameraTarget).add(direction);

        this.camera.lookAt(this.cameraTarget);
    }

    // Thu hoi trang thai keo sau khi xu ly click
    consumeDrag() {
        const result = this.hasDragged;
        this.hasDragged = false;
        return result;
    }

    // Gan cac su kien dieu khien
    addEventListeners() {
        const canvas = this.renderer.domElement;

        // Nut phong to
        document.getElementById("zoom-in").addEventListener("click", () => {
            if (!this.isDetailOpen()) {
                this.zoomSolarSystem(0.85);
            }
        });

        // Nut thu nho
        document.getElementById("zoom-out").addEventListener("click", () => {
            if (!this.isDetailOpen()) {
                this.zoomSolarSystem(1.18);
            }
        });

        // Nut tro ve toan canh
        document.getElementById("reset-view").addEventListener("click", () => {
            if (this.isDetailOpen()) return;

            this.camera.position.copy(this.initialCameraPosition);
            this.cameraTarget.copy(this.initialTarget);

            this.camera.lookAt(this.cameraTarget);
        });

        // Zoom bang con lan chuot
        canvas.addEventListener("wheel", (event) => {
            if (this.isDetailOpen()) return;

            event.preventDefault();

            if (event.deltaY < 0) {
                this.zoomSolarSystem(0.9);
            } else {
                this.zoomSolarSystem(1.1);
            }
        }, { passive: false });

        // Bat dau keo chuot
        canvas.addEventListener("pointerdown", (event) => {
            if (this.isDetailOpen() || event.button !== 0) return;

            this.isDragging = true;
            this.hasDragged = false;

            this.pointerStartX = event.clientX;
            this.pointerStartY = event.clientY;

            this.previousPointerX = event.clientX;
            this.previousPointerY = event.clientY;

            canvas.setPointerCapture(event.pointerId);
        });

        // Di chuyen camera khi keo chuot
        canvas.addEventListener("pointermove", (event) => {
            if (!this.isDragging || this.isDetailOpen()) return;

            const deltaX = event.clientX - this.previousPointerX;
            const deltaY = event.clientY - this.previousPointerY;

            // Xac dinh nguoi dung dang keo hay chi bam
            if (
                Math.abs(event.clientX - this.pointerStartX) > 4 ||
                Math.abs(event.clientY - this.pointerStartY) > 4
            ) {
                this.hasDragged = true;
            }

            const distance = this.camera.position.distanceTo(
                this.cameraTarget
            );

            const moveSpeed = distance * 0.0018;

            // Huong ngang va doc cua camera
            const right = new THREE.Vector3(1, 0, 0)
                .applyQuaternion(this.camera.quaternion);

            const up = new THREE.Vector3(0, 1, 0)
                .applyQuaternion(this.camera.quaternion);

            const movement = new THREE.Vector3();

            movement.addScaledVector(right, -deltaX * moveSpeed);
            movement.addScaledVector(up, deltaY * moveSpeed);

            // Di chuyen camera va tam nhin cung nhau
            this.camera.position.add(movement);
            this.cameraTarget.add(movement);

            this.camera.lookAt(this.cameraTarget);

            this.previousPointerX = event.clientX;
            this.previousPointerY = event.clientY;
        });

        // Ket thuc keo chuot
        canvas.addEventListener("pointerup", (event) => {
            this.isDragging = false;

            if (canvas.hasPointerCapture(event.pointerId)) {
                canvas.releasePointerCapture(event.pointerId);
            }
        });

        canvas.addEventListener("pointercancel", () => {
            this.isDragging = false;
        });
    }
}

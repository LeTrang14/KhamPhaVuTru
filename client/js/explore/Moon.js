
import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class Moon {

    constructor(planetPivot, planetDistance, texture) {

        this.data = {
            name: "Mat Trang",
            size: 0.18
        };

        // Tạo tâm quay của Mặt Trăng
        this.pivot = new THREE.Group();

        this.pivot.position.x = planetDistance;
        planetPivot.add(this.pivot);

        // Tạo mô hình Mặt Trăng
        const geometry = new THREE.SphereGeometry(
            this.data.size,
            48,
            48
        );

        const material = new THREE.MeshStandardMaterial({
            map: texture,
            roughness: 1
        });

        this.mesh = new THREE.Mesh(
            geometry,
            material
        );

        this.mesh.userData.planetData = this.data;

        this.mesh.position.x = 1.4;
        this.pivot.add(this.mesh);

        // Tạo đường quỹ đạo Mặt Trăng
        const orbitGeometry = new THREE.RingGeometry(
            1.38,
            1.4,
            96
        );

        const orbitMaterial = new THREE.MeshBasicMaterial({
            color: 0x777788,
            side: THREE.DoubleSide
        });

        this.orbit = new THREE.Mesh(
            orbitGeometry,
            orbitMaterial
        );

        this.orbit.rotation.x = -Math.PI / 2;
        this.orbit.position.x = planetDistance;

        planetPivot.add(this.orbit);
    }
}

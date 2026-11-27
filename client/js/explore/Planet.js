
import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class Planet {

    constructor(scene, data, texture) {

        this.scene = scene;
        this.data = data;

        // Tạo bề mặt hành tinh
        const geometry = new THREE.SphereGeometry(
            data.size,
            64,
            64
        );

        const material = new THREE.MeshStandardMaterial({
            map: texture,
            roughness: 0.85
        });

        this.mesh = new THREE.Mesh(
            geometry,
            material
        );

        // Lưu dữ liệu hành tinh
        this.mesh.userData.planetData = data;

        // Tạo tâm quay và đưa hành tinh vào quỹ đạo
        this.pivot = new THREE.Group();
        this.scene.add(this.pivot);

        this.mesh.position.x = data.distance;
        this.pivot.add(this.mesh);

        // Tạo đường quỹ đạo
        const orbitGeometry = new THREE.RingGeometry(
            data.distance - 0.025,
            data.distance + 0.025,
            128
        );

        const orbitMaterial = new THREE.MeshBasicMaterial({
            color: 0x555577,
            side: THREE.DoubleSide
        });

        this.orbit = new THREE.Mesh(
            orbitGeometry,
            orbitMaterial
        );

        this.orbit.rotation.x = -Math.PI / 2;
        this.scene.add(this.orbit);

        // Các thuộc tính phục vụ chuyển động và tương tác
        this.period = data.period;
        this.moonPivot = null;
        this.ring = null;
    }
}
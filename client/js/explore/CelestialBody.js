
import * as THREE from "https://cdn.jsdelivr.net/npm/three@0.187.0/build/three.module.js";
export class CelestialBody {

    constructor(scene, geometry, material, data) {

        this.scene = scene;
        this.data = data;

        // Tạo mô hình thiên thể
        this.mesh = new THREE.Mesh(
            geometry,
            material
        );

        // Lưu thông tin thiên thể
        this.mesh.userData.planetData = data;

        // Thêm vào không gian 3D
        this.scene.add(this.mesh);
    }

    // Thay đổi kích thước thiên thể
    setScale(scale) {
        this.mesh.scale.setScalar(scale);
    }

    // Xoay thiên thể quanh trục
    rotate(speed) {
        this.mesh.rotation.y += speed;
    }
}

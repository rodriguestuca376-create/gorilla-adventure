
extends Node3D

func _ready():
    var cor_lava = Color(1.0, 0.16, 0.015)

    for i in range(18):
        var rachadura = MeshInstance3D.new()
        var mesh = BoxMesh.new()

        mesh.size = Vector3(
            randf_range(0.04, 0.12),
            randf_range(0.18, 0.42),
            0.025
        )

        rachadura.mesh = mesh

        var material = StandardMaterial3D.new()
        material.albedo_color = cor_lava
        material.emission_enabled = true
        material.emission = cor_lava
        material.emission_energy_multiplier = 2.5

        rachadura.material_override = material

        rachadura.position = Vector3(
            randf_range(-0.4, 0.4),
            randf_range(0.3, 1.7),
            -0.35
        )

        rachadura.rotation.z = randf_range(-0.8, 0.8)
        add_child(rachadura)

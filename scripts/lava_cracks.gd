
extends Node3D

func _ready():
    criar_rachaduras()

func criar_rachaduras():
    var cor_lava = Color(1.0, 0.16, 0.015)

    for i in range(30):
        var rachadura = MeshInstance3D.new()
        rachadura.name = "Rachadura"

        var mesh = BoxMesh.new()
        mesh.size = Vector3(
            randf_range(0.025, 0.07),
            randf_range(0.12, 0.35),
            0.035
        )

        rachadura.mesh = mesh

        var material = StandardMaterial3D.new()
        material.albedo_color = cor_lava
        material.emission_enabled = true
        material.emission = cor_lava
        material.emission_energy_multiplier = 3.5

        rachadura.material_override = material

        rachadura.position = Vector3(
            randf_range(-0.42, 0.42),
            randf_range(0.25, 1.55),
            -0.37
        )

        rachadura.rotation.z = randf_range(-1.0, 1.0)

        add_child(rachadura)

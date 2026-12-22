
extends Node3D

func _ready():
    criar_parte("Corpo", Vector3(0, 0.9, 0), Vector3(0.9, 1.1, 0.55), Color(0.045, 0.045, 0.055))
    criar_parte("Peito", Vector3(0, 1.0, -0.29), Vector3(0.65, 0.75, 0.12), Color(0.55, 0.55, 0.58))
    criar_parte("Cabeca", Vector3(0, 1.85, 0), Vector3(0.75, 0.7, 0.7), Color(0.045, 0.045, 0.055))
    criar_parte("Rosto", Vector3(0, 1.8, -0.34), Vector3(0.55, 0.4, 0.12), Color(0.58, 0.58, 0.62))

    criar_braco(-1)
    criar_braco(1)
    criar_olhos()

func criar_braco(lado):
    criar_parte("Braco", Vector3(lado * 0.75, 0.75, -0.15), Vector3(0.32, 1.1, 0.32), Color(0.045, 0.045, 0.055))
    criar_parte("Mao", Vector3(lado * 0.85, 0.12, -0.35), Vector3(0.42, 0.22, 0.42), Color(0.045, 0.045, 0.055))

func criar_olhos():
    for lado in [-1, 1]:
        criar_parte("Olho", Vector3(lado * 0.19, 1.95, -0.48), Vector3(0.17, 0.2, 0.12), Color.WHITE)
        criar_parte("Pupila", Vector3(lado * 0.19, 1.95, -0.59), Vector3(0.07, 0.1, 0.04), Color.BLACK)

func criar_parte(nome, posicao, tamanho, cor):
    var parte = MeshInstance3D.new()
    parte.name = nome

    var mesh = SphereMesh.new()
    mesh.radius = 0.5
    mesh.height = 1.0
    parte.mesh = mesh
    parte.scale = tamanho
    parte.position = posicao

    var material = StandardMaterial3D.new()
    material.albedo_color = cor
    parte.material_override = material

    add_child(parte)

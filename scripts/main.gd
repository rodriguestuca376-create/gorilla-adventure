
extends Node3D

func _ready():
    criar_chao()
    criar_arvores()
    criar_jogador()
    criar_luz()

func criar_chao():
    var chao = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(60, 1, 60)
    chao.mesh = mesh
    chao.position.y = -0.5

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.42, 0.16)
    chao.material_override = material
    add_child(chao)

func criar_arvores():
    for i in range(18):
        var arvore = Node3D.new()
        var tronco = MeshInstance3D.new()
        var tronco_mesh = CylinderMesh.new()
        tronco_mesh.top_radius = 0.25
        tronco_mesh.bottom_radius = 0.4
        tronco_mesh.height = 3.5
        tronco.mesh = tronco_mesh
        tronco.position.y = 1.75

        var madeira = StandardMaterial3D.new()
        madeira.albedo_color = Color(0.32, 0.16, 0.08)
        tronco.material_override = madeira
        arvore.add_child(tronco)

        var copa = MeshInstance3D.new()
        var copa_mesh = SphereMesh.new()
        copa_mesh.radius = 1.8
        copa_mesh.height = 3.6
        copa.mesh = copa_mesh
        copa.position.y = 4.2

        var folhas = StandardMaterial3D.new()
        folhas.albedo_color = Color(0.08, 0.35, 0.12)
        copa.material_override = folhas
        arvore.add_child(copa)

        arvore.position = Vector3(
            randf_range(-25, 25),
            0,
            randf_range(-25, 25)
        )
        add_child(arvore)

func criar_jogador():
    var jogador = MeshInstance3D.new()
    var corpo = CapsuleMesh.new()
    corpo.radius = 0.55
    corpo.height = 1.8
    jogador.mesh = corpo
    jogador.position = Vector3(0, 1, 0)

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.35, 0.12, 0.65)
    jogador.material_override = material
    add_child(jogador)

func criar_luz():
    var luz = DirectionalLight3D.new()
    luz.rotation_degrees = Vector3(-50, -30, 0)
    luz.light_energy = 1.2
    add_child(luz)

    var camera = Camera3D.new()
    camera.position = Vector3(0, 5, 10)
    camera.rotation_degrees = Vector3(-20, 0, 0)
    camera.current = true
    add_child(camera)

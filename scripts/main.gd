
extends Node3D

var jogador_cena = preload("res://scenes/player.tscn")
var configuracoes_script = preload("res://scripts/settings.gd")

func _ready():
    criar_chao()
    criar_arvores()
    criar_jogador()
    criar_luz()

func criar_chao():
    var corpo = StaticBody3D.new()
    corpo.position.y = -0.5

    var colisao = CollisionShape3D.new()
    var forma = BoxShape3D.new()
    forma.size = Vector3(60, 1, 60)
    colisao.shape = forma
    corpo.add_child(colisao)

    var chao = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(60, 1, 60)
    chao.mesh = mesh

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.42, 0.16)
    chao.material_override = material
    corpo.add_child(chao)

    add_child(corpo)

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
    var jogador = jogador_cena.instantiate()
    jogador.position = Vector3(0, 0, 0)
    add_child(jogador)

    var configuracoes = configuracoes_script.new()
    add_child(configuracoes)
    configuracoes.configurar(jogador)

func criar_luz():
    var luz = DirectionalLight3D.new()
    luz.rotation_degrees = Vector3(-50, -30, 0)
    luz.light_energy = 1.2
    add_child(luz)

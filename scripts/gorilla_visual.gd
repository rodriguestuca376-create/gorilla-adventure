
extends Node3D

const CONTROLADOR_MAO = preload("res://scripts/hand_controller.gd")

var modo_lava = false
var partes = []

func _ready():
    criar_parte("Corpo", Vector3(0, 0.9, 0), Vector3(0.9, 1.1, 0.55), Color(0.045, 0.045, 0.055))
    criar_parte("Peito", Vector3(0, 1.0, -0.29), Vector3(0.65, 0.75, 0.12), Color(0.55, 0.55, 0.58))
    criar_parte("Cabeca", Vector3(0, 1.85, 0), Vector3(0.75, 0.7, 0.7), Color(0.045, 0.045, 0.055))
    criar_parte("Rosto", Vector3(0, 1.8, -0.34), Vector3(0.55, 0.4, 0.12), Color(0.58, 0.58, 0.62))

    criar_olhos()
    criar_braco(-1)
    criar_braco(1)

func criar_braco(lado):
    var braco = Node3D.new()
    braco.position = Vector3(lado * 0.75, 0.75, -0.15)
    add_child(braco)

    criar_parte_em(braco, "Braco", Vector3(0, -0.1, 0), Vector3(0.32, 1.1, 0.32), Color(0.045, 0.045, 0.055))

    var mao = Node3D.new()
    mao.position = Vector3(lado * 0.1, -0.63, -0.2)
    mao.set_script(CONTROLADOR_MAO)
    mao.lado = lado
    braco.add_child(mao)

    criar_parte_em(mao, "Mao", Vector3.ZERO, Vector3(0.42, 0.22, 0.42), Color(0.045, 0.045, 0.055))

func criar_olhos():
    for lado in [-1, 1]:
        criar_parte("Olho", Vector3(lado * 0.19, 1.95, -0.48), Vector3(0.17, 0.2, 0.12), Color.WHITE)
        criar_parte("Pupila", Vector3(lado * 0.19, 1.95, -0.59), Vector3(0.07, 0.1, 0.04), Color.BLACK)

func criar_parte(nome, posicao, tamanho, cor):
    var parte = MeshInstance3D.new()
    parte.name = nome
    parte.position = posicao
    parte.scale = tamanho
    parte.mesh = SphereMesh.new()
    aplicar_material(parte, cor)
    add_child(parte)
    partes.append(parte)

func criar_parte_em(pai, nome, posicao, tamanho, cor):
    var parte = MeshInstance3D.new()
    parte.name = nome
    parte.position = posicao
    parte.scale = tamanho
    parte.mesh = SphereMesh.new()
    aplicar_material(parte, cor)
    pai.add_child(parte)
    partes.append(parte)

func aplicar_material(parte, cor):
    var material = StandardMaterial3D.new()
    material.albedo_color = cor
    parte.material_override = material

func ativar_lava():
    modo_lava = true

    for parte in partes:
        if parte.name in ["Corpo", "Braco", "Mao", "Cabeca"]:
            var material = StandardMaterial3D.new()
            material.albedo_color = Color(0.12, 0.035, 0.015)
            parte.material_override = material

    if get_node_or_null("RachadurasDeLava") == null:
        var rachaduras = Node3D.new()
        rachaduras.name = "RachadurasDeLava"
        rachaduras.set_script(load("res://scripts/lava_cracks.gd"))
        add_child(rachaduras)

func desativar_lava():
    modo_lava = false

    var rachaduras = get_node_or_null("RachadurasDeLava")
    if rachaduras:
        rachaduras.queue_free()

    for parte in partes:
        if parte.name in ["Corpo", "Braco", "Mao", "Cabeca"]:
            aplicar_material(parte, Color(0.045, 0.045, 0.055))

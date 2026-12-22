
extends Node

@export var jogador: Node3D

var infectado = false

func ser_pego():
    if infectado:
        return

    infectado = true

    if jogador == null:
        jogador = get_parent()

    var visual = jogador.get_node_or_null("GorillaVisual")

    if visual:
        visual.ativar_lava()

func reiniciar():
    infectado = false

    if jogador == null:
        jogador = get_parent()

    var visual = jogador.get_node_or_null("GorillaVisual")

    if visual:
        visual.desativar_lava()

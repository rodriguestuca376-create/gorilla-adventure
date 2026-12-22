
extends Node3D

@export var lado = -1.0
@export var distancia = 0.85

var posicao_inicial = Vector3.ZERO

func _ready():
    posicao_inicial = position

func _process(_delta):
    if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and lado < 0:
        position.x = posicao_inicial.x + clamp(
            get_viewport().get_mouse_position().x / 500.0 - 1.0,
            -0.8, 0.8
        )

    elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and lado > 0:
        position.x = posicao_inicial.x + clamp(
            get_viewport().get_mouse_position().x / 500.0 - 1.0,
            -0.8, 0.8
        )

    else:
        position = position.lerp(posicao_inicial, 0.12)

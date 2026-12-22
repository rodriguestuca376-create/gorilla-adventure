
extends CharacterBody3D

enum ModoMovimento {
    BRACOS,
    TRADICIONAL
}

var modo_movimento = ModoMovimento.TRADICIONAL

const VELOCIDADE = 7.0
const PULO = 5.0
const GRAVIDADE = 15.0
const FORCA_BRACOS = 0.12

var impulso_bracos = Vector3.ZERO
var movimento_mouse = Vector2.ZERO

func _unhandled_input(event):
    if event is InputEventMouseMotion:
        movimento_mouse += event.relative

    if event is InputEventKey and event.keycode == KEY_ESCAPE:
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= GRAVIDADE * delta
    else:
        if velocity.y < 0:
            velocity.y = 0

    if modo_movimento == ModoMovimento.TRADICIONAL:
        movimentar_tradicional()
    else:
        movimentar_bracos()

    move_and_slide()
    movimento_mouse = Vector2.ZERO

func movimentar_tradicional():
    var entrada = Input.get_vector(
        "ui_left", "ui_right", "ui_up", "ui_down"
    )

    var direcao = Vector3(entrada.x, 0, entrada.y)
    direcao = transform.basis * direcao
    direcao.y = 0
    direcao = direcao.normalized()

    velocity.x = direcao.x * VELOCIDADE
    velocity.z = direcao.z * VELOCIDADE

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = PULO

func movimentar_bracos():
    var impulso = Vector3.ZERO

    if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
        impulso.x -= movimento_mouse.x * FORCA_BRACOS
        impulso.z += movimento_mouse.y * FORCA_BRACOS

    if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
        impulso.x += movimento_mouse.x * FORCA_BRACOS
        impulso.z += movimento_mouse.y * FORCA_BRACOS

    velocity.x += impulso.x
    velocity.z += impulso.z

    velocity.x = move_toward(velocity.x, 0, 0.08)
    velocity.z = move_toward(velocity.z, 0, 0.08)

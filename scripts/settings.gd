
extends Control

signal modo_alterado(novo_modo)

var modo_atual = "tradicional"

func _ready():
    criar_menu()

func criar_menu():
    var fundo = ColorRect.new()
    fundo.color = Color(0.04, 0.05, 0.08, 0.95)
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    var titulo = Label.new()
    titulo.text = "GORILLA ADVENTURE"
    titulo.position = Vector2(40, 30)
    titulo.add_theme_font_size_override("font_size", 32)
    add_child(titulo)

    var texto = Label.new()
    texto.text = "ESCOLHA SUA MOVIMENTAÇÃO"
    texto.position = Vector2(40, 110)
    texto.add_theme_font_size_override("font_size", 22)
    add_child(texto)

    criar_botao("MOVIMENTAÇÃO PELOS BRAÇOS", Vector2(40, 180), "bracos")
    criar_botao("WASD / ANALÓGICO", Vector2(40, 260), "tradicional")

func criar_botao(nome, posicao, modo):
    var botao = Button.new()
    botao.text = nome
    botao.position = posicao
    botao.size = Vector2(420, 60)
    botao.pressed.connect(func():
        modo_atual = modo
        modo_alterado.emit(modo)
        atualizar_botoes()
    )
    add_child(botao)

func atualizar_botoes():
    pass

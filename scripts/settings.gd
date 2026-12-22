
extends CanvasLayer

var jogador: CharacterBody3D

func configurar(jogador_ref):
    jogador = jogador_ref
    criar_menu()

func criar_menu():
    var painel = PanelContainer.new()
    painel.position = Vector2(20, 20)
    painel.custom_minimum_size = Vector2(340, 190)
    add_child(painel)

    var coluna = VBoxContainer.new()
    painel.add_child(coluna)

    var titulo = Label.new()
    titulo.text = "GORILLA ADVENTURE"
    titulo.add_theme_font_size_override("font_size", 22)
    coluna.add_child(titulo)

    var descricao = Label.new()
    descricao.text = "ESCOLHA A MOVIMENTAÇÃO"
    coluna.add_child(descricao)

    var bracos = Button.new()
    bracos.text = "Movimentação pelos braços"
    bracos.pressed.connect(func():
        mudar_modo(0)
    )
    coluna.add_child(bracos)

    var tradicional = Button.new()
    tradicional.text = "WASD / Analógico"
    tradicional.pressed.connect(func():
        mudar_modo(1)
    )
    coluna.add_child(tradicional)

    var status = Label.new()
    status.name = "Status"
    status.text = "Modo atual: Tradicional"
    coluna.add_child(status)

func mudar_modo(modo):
    if jogador == null:
        return

    jogador.modo_movimento = modo

    var status = get_node_or_null("PanelContainer/VBoxContainer/Status")
    if status:
        if modo == 0:
            status.text = "Modo atual: Braços"
        else:
            status.text = "Modo atual: Tradicional"

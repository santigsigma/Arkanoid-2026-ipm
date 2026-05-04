extends Node2D


var boton


func _ready():
	var fondo = ColorRect.new()
	fondo.color = Color.WHITE
	fondo.size = Vector2(640, 480)
	add_child(fondo)
	
	var titulo = Label.new()
	titulo.text = "ARKANOID"
	titulo.add_theme_font_size_override("font_size", 52)
	titulo.add_theme_color_override("font_color", Color.BLACK)
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.position = Vector2(120, 140)
	titulo.size = Vector2(400, 70)
	add_child(titulo)
	
	boton = Button.new()
	boton.text = "JUGAR"
	boton.add_theme_font_size_override("font_size", 22)
	boton.position = Vector2(255, 270)
	boton.size = Vector2(130, 42)
	boton.pressed.connect(_on_boton)
	add_child(boton)


func _on_boton():
	get_tree().change_scene_to_file("res://nivel_1.tscn")

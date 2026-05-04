extends Node2D

var bloque_escena = preload("res://bloque.tscn")
var terminado = false
var panel
var titulo_label
var boton_retry
var espacio_sprite
var espacio_timer = 0.0
var mostrar_hint = true


func _ready():
	_crear_bloques()
	_crear_ui()
	_crear_hint_espacio()


func _crear_bloques():
	var cols = 22
	var filas = 8
	var bloque_w = 26
	var bloque_h = 26
	var total_w = cols * bloque_w
	var inicio_x = (640 - total_w) / 2 + bloque_w / 2
	var inicio_y = 25 + bloque_h / 2
	for f in filas:
		for c in cols:
			var b = bloque_escena.instantiate()
			b.position = Vector2(inicio_x + c * bloque_w, inicio_y + f * bloque_h)
			$Bloques.add_child(b)


func _crear_hint_espacio():
	espacio_sprite = Sprite2D.new()
	espacio_sprite.texture = preload("res://Espacio.png")
	espacio_sprite.position = Vector2(320, 400)
	espacio_sprite.scale = Vector2(2, 2)
	add_child(espacio_sprite)


func _crear_ui():
	var canvas = CanvasLayer.new()
	canvas.name = "OverlayUI"
	add_child(canvas)
	
	panel = ColorRect.new()
	panel.color = Color(0, 0, 0, 0.7)
	panel.size = Vector2(640, 480)
	panel.visible = false
	canvas.add_child(panel)
	
	titulo_label = Label.new()
	titulo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	titulo_label.add_theme_font_size_override("font_size", 52)
	titulo_label.add_theme_color_override("font_color", Color.WHITE)
	titulo_label.position = Vector2(120, 140)
	titulo_label.size = Vector2(400, 80)
	canvas.add_child(titulo_label)
	titulo_label.visible = false
	
	boton_retry = Button.new()
	boton_retry.text = "REINTENTAR"
	boton_retry.add_theme_font_size_override("font_size", 20)
	boton_retry.position = Vector2(240, 260)
	boton_retry.size = Vector2(160, 42)
	boton_retry.pressed.connect(_on_reintentar)
	boton_retry.visible = false
	canvas.add_child(boton_retry)


func _process(delta):
	if terminado:
		return
	
	if mostrar_hint and espacio_sprite:
		espacio_timer += delta
		espacio_sprite.visible = fmod(espacio_timer, 0.8) < 0.5
		if Input.is_action_just_pressed("ui_accept"):
			mostrar_hint = false
			espacio_sprite.queue_free()
			espacio_sprite = null
	
	if $Pelota.position.y > 500:
		_perder()
	if $Bloques.get_child_count() == 0:
		_ganar()


func _perder():
	terminado = true
	$Pelota.is_active = false
	$MusicaJuego.stop()
	$MusicaMenu.play()
	panel.visible = true
	titulo_label.visible = true
	titulo_label.text = "GAME OVER"
	boton_retry.visible = true


func _ganar():
	terminado = true
	$Pelota.is_active = false
	$MusicaJuego.stop()
	$MusicaMenu.play()
	panel.visible = true
	titulo_label.visible = true
	titulo_label.text = "GAME OVER!"
	boton_retry.visible = true


func _on_reintentar():
	get_tree().reload_current_scene()

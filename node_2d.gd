extends CharacterBody2D


var SPEED = 600
var cargando = false
var puede_cargar = true

var tex_normal = preload("res://PlataformaEntera.png")
var tex_carga = preload("res://Plataforma2.png")


func _ready():
	$HitboxCarga/CollisionShape2D.disabled = true
	$HitboxCarga.body_entered.connect(_on_hitbox_body_entered)


func _physics_process(delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_just_pressed("ui_accept") and puede_cargar:
		cargar()
	
	move_and_slide()


func cargar():
	cargando = true
	puede_cargar = false
	$Sprite2D.texture = tex_carga
	$HitboxCarga/CollisionShape2D.disabled = false
	$SfxCarga.play()
	await get_tree().physics_frame
	for body in $HitboxCarga.get_overlapping_bodies():
		if body.is_in_group("pelota"):
			body.activar_super()
	await get_tree().create_timer(0.35).timeout
	$HitboxCarga/CollisionShape2D.disabled = true
	$Sprite2D.texture = tex_normal
	cargando = false
	await get_tree().create_timer(0.5).timeout
	puede_cargar = true


func _on_hitbox_body_entered(body):
	if body.is_in_group("pelota"):
		body.activar_super()

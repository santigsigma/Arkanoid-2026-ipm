extends CharacterBody2D


var SPEED = 175
var is_active = true
var super_activo = false
var timer_super = 0.0
var anim_timer = 0.0

# las texturas de la bola
var sprite_normal = preload("res://Bola.png")
var sprite_super1 = preload("res://BolaSUPER1.png")
var sprite_super2 = preload("res://BolaSUPER2.png")


func _ready():
	add_to_group("pelota")
	velocity = Vector2(SPEED * -1, SPEED)


func _physics_process(delta):
	if is_active:
		var collision = move_and_collide(velocity * delta)
		
		if collision:
			velocity = velocity.bounce(collision.get_normal())
			# le meto un random chiquito al rebote
			velocity = velocity.rotated(randf_range(-0.04, 0.04))
		
		# para que no se quede moviendose horizontal
		if velocity.y > 0 and velocity.y < 80:
			velocity.y = -175
		if velocity.x == 0:
			velocity.x = -175
	
	# la animacion de super bola
	if super_activo:
		timer_super -= delta
		anim_timer += delta
		if fmod(anim_timer, 0.3) < 0.15:
			$Sprite2D.texture = sprite_super1
		else:
			$Sprite2D.texture = sprite_super2
		
		if timer_super <= 0:
			desactivar_super()


func activar_super():
	if super_activo:
		return
	super_activo = true
	timer_super = 1.5
	anim_timer = 0.0
	velocity = velocity.normalized() * (SPEED * 2.33)


func desactivar_super():
	super_activo = false
	$Sprite2D.texture = sprite_normal
	var dir = velocity.normalized()
	velocity = dir * SPEED
	anim_timer = 0.0

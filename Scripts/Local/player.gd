extends CharacterBody2D

var speed: float = 100
var dashVelocity: float = 1000

var dashCooldown: float = 10
var attackCooldown: float = 1
var dashMovementDisableTime: float = 5

var isDashing: bool = false
var ableToDash: bool = true

@onready var dashCooldownTimer: Timer = $dashCooldown

func _physics_process(delta: float) -> void:
	var direction: Vector2
	direction.x = Input.get_axis("moveLeft","moveRight")
	direction.y = Input.get_axis("moveUp","moveDown")
	
	self.velocity = direction * speed * delta
	
	if Input.is_action_just_pressed("dash") && ableToDash:
		isDashing = true
		ableToDash = false
		self.velocity = direction * dashVelocity * delta
		
		await get_tree().create_timer(dashMovementDisableTime).timeout
		isDashing = false
		
		dashCooldownTimer.wait_time = dashCooldown - dashMovementDisableTime
		await dashCooldownTimer.timeout
		ableToDash = true
	
	print(dashCooldownTimer.time_left)

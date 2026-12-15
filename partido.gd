extends Node2D

@onready var balon: RigidBody2D = $Balon
@onready var defensa: RigidBody2D = $Defensa
@onready var articulacion: PinJoint2D = $Articulacion
@onready var brazo: Line2D = $Brazo
@onready var porteria: Area2D = $Porteria
@onready var resultado: Label = $Resultado

func _ready() -> void:
	porteria.body_entered.connect(_on_porteria_body_entered)

func _process(_delta: float) -> void:
	brazo.points = PackedVector2Array([articulacion.position, defensa.position])

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE:
			_on_soltar_pressed()
		elif event.keycode == KEY_R:
			_on_reiniciar_pressed()

func _on_soltar_pressed() -> void:
	balon.freeze = false

func _on_reiniciar_pressed() -> void:
	get_tree().reload_current_scene()

func _on_porteria_body_entered(body: Node2D) -> void:
	if body == balon:
		resultado.text = "¡GOL!"

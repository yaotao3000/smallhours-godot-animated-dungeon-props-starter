class_name SmallHoursInteractiveProp
extends Node3D

@export var open_animation: String = "Open"
@export var close_animation: String = "Close"
@export var loop_animation: String = ""

var is_active: bool = false
var _anim_player: AnimationPlayer

func _ready() -> void:
	_anim_player = _find_anim_player(self)
	if _anim_player != null and loop_animation != "" and _anim_player.has_animation(loop_animation):
		var a: Animation = _anim_player.get_animation(loop_animation)
		if a != null:
			a.loop_mode = Animation.LOOP_LINEAR
		_anim_player.play(loop_animation)

func toggle() -> void:
	if _anim_player == null:
		return
	is_active = not is_active
	var target: String = open_animation if is_active else close_animation
	if _anim_player.has_animation(target):
		_anim_player.play(target)

func _find_anim_player(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer:
		return n as AnimationPlayer
	for c in n.get_children():
		var f := _find_anim_player(c)
		if f != null:
			return f
	return null

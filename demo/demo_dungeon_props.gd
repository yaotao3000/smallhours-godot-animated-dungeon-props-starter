extends Node3D

var _chest: SmallHoursInteractiveProp
var _spikes: SmallHoursInteractiveProp
var _lever: SmallHoursInteractiveProp

func _ready() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.10, 0.12, 0.20)
	env.ambient_light_energy = 0.72
	env.glow_enabled = true
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var light := DirectionalLight3D.new()
	light.shadow_enabled = true
	light.rotation_degrees = Vector3(-42, 32, 0)
	add_child(light)

	var fl := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 8.0; cm.bottom_radius = 8.2; cm.height = 0.2
	fl.mesh = cm; fl.position = Vector3(0, -0.1, 0)
	add_child(fl)

	_chest = _spawn_prop("01_Treasure_Chest_Wood", Vector3(-1.4, 0, 0.2), "Open", "Close", "")
	_spikes = _spawn_prop("06_Floor_Spike_Trap", Vector3(0.4, 0, 0.1), "Trigger_Up", "Retract", "")
	_lever = _spawn_prop("09_Wall_Lever_Switch", Vector3(-0.4, 0, -1.0), "Pull_On", "Reset_Off", "")
	_spawn_prop("14_Health_Potion_Pickup", Vector3(1.8, 0, 0.2), "", "", "Hover_Spin_Loop")

	var cam := Camera3D.new()
	add_child(cam)
	cam.look_at_from_position(Vector3(0.15, 2.2, 4.8), Vector3(0.15, 0.5, 0.0), Vector3.UP)
	cam.current = true
	print("STARTER_12_VERIFIED_OK")

func _spawn_prop(model_id: String, pos: Vector3, open_a: String, close_a: String, loop_a: String) -> SmallHoursInteractiveProp:
	var wrap := SmallHoursInteractiveProp.new()
	wrap.position = pos
	wrap.open_animation = open_a
	wrap.close_animation = close_a
	wrap.loop_animation = loop_a
	var scn: PackedScene = load("res://addons/smallhours_animated_dungeon_props_starter/models/%s.glb" % model_id)
	wrap.add_child(scn.instantiate())
	add_child(wrap)
	return wrap

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1: _chest.toggle()
			KEY_2: _spikes.toggle()
			KEY_3: _lever.toggle()

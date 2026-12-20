extends Camera3D
class_name BrackenfordMapCamera

## Interactive editor-style overview camera for inspecting the assembled settlement.
## No map geometry is generated here; the camera frames the actual world assembly.

@export var map_focus := Vector3(-35.0, 0.0, -25.0)
@export_range(140.0, 700.0, 5.0) var overview_size := 390.0
@export_range(25.0, 85.0, 1.0) var overview_pitch_degrees := 58.0
@export var min_zoom := 150.0
@export var max_zoom := 680.0
@export var zoom_step := 24.0
@export var orbit_sensitivity := 0.22
@export var pan_sensitivity := 0.0018

var _yaw_degrees := 0.0
var _pitch_degrees := 58.0
var _touch_points: Dictionary = {}
var _last_pinch_distance := 0.0
var _hud_label: Label

func _ready() -> void:
	current = true
	_pitch_degrees = overview_pitch_degrees
	_reset_view()
	_create_hud()

func _process(delta: float) -> void:
	var move := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		move.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		move.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		move.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		move.y += 1.0
	if move.length_squared() > 0.0:
		var right := global_transform.basis.x
		var forward := global_transform.basis.z
		var horizontal_right := Vector3(right.x, 0.0, right.z).normalized()
		var horizontal_forward := Vector3(forward.x, 0.0, forward.z).normalized()
		map_focus += (horizontal_right * move.x + horizontal_forward * move.y) * size * delta * 0.75
		_update_camera()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_zoom(-zoom_step)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_zoom(zoom_step)
	elif event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			_orbit(event.relative)
		elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) or Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
			_pan(event.relative)
	elif event is InputEventScreenTouch:
		if event.pressed:
			_touch_points[event.index] = event.position
			if _touch_points.size() == 2:
				_last_pinch_distance = _current_pinch_distance()
		else:
			_touch_points.erase(event.index)
			if _touch_points.size() < 2:
				_last_pinch_distance = 0.0
	elif event is InputEventScreenDrag:
		var previous_count := _touch_points.size()
		_touch_points[event.index] = event.position
		if previous_count == 1:
			_orbit(event.relative)
		elif _touch_points.size() >= 2:
			var distance_now := _current_pinch_distance()
			if _last_pinch_distance > 0.0:
				_zoom((_last_pinch_distance - distance_now) * 0.55)
			_last_pinch_distance = distance_now
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_R:
			_reset_view()
		elif event.keycode == KEY_PLUS or event.keycode == KEY_KP_ADD:
			_zoom(-zoom_step)
		elif event.keycode == KEY_MINUS or event.keycode == KEY_KP_SUBTRACT:
			_zoom(zoom_step)

func _reset_view() -> void:
	map_focus = Vector3(-35.0, 0.0, -25.0)
	_yaw_degrees = 0.0
	_pitch_degrees = overview_pitch_degrees
	projection = PROJECTION_ORTHOGONAL
	size = overview_size
	_update_camera()

func _update_camera() -> void:
	var yaw := deg_to_rad(_yaw_degrees)
	var pitch := deg_to_rad(_pitch_degrees)
	var distance := maxf(size * 0.95, 210.0)
	var horizontal := cos(pitch) * distance
	global_position = map_focus + Vector3(sin(yaw) * horizontal, sin(pitch) * distance, cos(yaw) * horizontal)
	look_at(map_focus, Vector3.UP)

func _orbit(relative: Vector2) -> void:
	_yaw_degrees -= relative.x * orbit_sensitivity
	_pitch_degrees = clampf(_pitch_degrees - relative.y * orbit_sensitivity, 18.0, 82.0)
	_update_camera()

func _pan(relative: Vector2) -> void:
	var right := global_transform.basis.x
	var forward := global_transform.basis.z
	var horizontal_right := Vector3(right.x, 0.0, right.z).normalized()
	var horizontal_forward := Vector3(forward.x, 0.0, forward.z).normalized()
	map_focus += (-horizontal_right * relative.x + horizontal_forward * relative.y) * size * pan_sensitivity
	_update_camera()

func _zoom(amount: float) -> void:
	size = clampf(size + amount, min_zoom, max_zoom)
	_update_camera()

func _current_pinch_distance() -> float:
	var points: Array = _touch_points.values()
	if points.size() < 2:
		return 0.0
	return points[0].distance_to(points[1])

func _create_hud() -> void:
	var layer := CanvasLayer.new()
	layer.name = "MapPreviewHUD"
	add_child(layer)
	var panel := PanelContainer.new()
	panel.name = "ControlsPanel"
	panel.position = Vector2(18.0, 18.0)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(panel)
	var label := Label.new()
	label.text = "BRACKENFORD  |  VISTA DE MAPA\nArrastrar: orbitar   •   Rueda / pellizcar: zoom\nBotón derecho: desplazar   •   WASD / flechas: mover\nR: restablecer vista"
	label.add_theme_font_size_override("font_size", 16)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(label)
	_hud_label = label

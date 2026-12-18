extends Node
class_name SaveService

signal save_completed(slot_id: String)
signal save_failed(slot_id: String, reason: String)
signal load_completed(slot_id: String, data: Dictionary)
signal load_failed(slot_id: String, reason: String)

const SAVE_VERSION: int = 1
const SAVE_DIRECTORY: String = "user://saves"

func save_game(slot_id: String, payload: Dictionary) -> bool:
	if not _is_valid_slot_id(slot_id):
		save_failed.emit(slot_id, "Invalid save slot id.")
		return false
	var directory_error := DirAccess.make_dir_recursive_absolute(
		ProjectSettings.globalize_path(SAVE_DIRECTORY)
	)
	if directory_error != OK and directory_error != ERR_ALREADY_EXISTS:
		save_failed.emit(slot_id, "Could not create save directory.")
		return false

	var document := {
		"save_version": SAVE_VERSION,
		"saved_at_unix": int(Time.get_unix_time_from_system()),
		"payload": payload.duplicate(true)
	}
	var path := _slot_path(slot_id)
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		save_failed.emit(slot_id, "Could not open save file for writing.")
		return false
	file.store_string(JSON.stringify(document))
	file.flush()
	var write_error := file.get_error()
	file.close()
	if write_error != OK:
		save_failed.emit(slot_id, "Save write did not complete cleanly.")
		return false
	save_completed.emit(slot_id)
	return true

func load_game(slot_id: String) -> Dictionary:
	if not _is_valid_slot_id(slot_id):
		load_failed.emit(slot_id, "Invalid save slot id.")
		return {}
	var path := _slot_path(slot_id)
	if not FileAccess.file_exists(path):
		load_failed.emit(slot_id, "Save slot does not exist.")
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		load_failed.emit(slot_id, "Could not open save file.")
		return {}
	var raw_text := file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(raw_text)
	if not parsed is Dictionary:
		load_failed.emit(slot_id, "Save data is malformed.")
		return {}
	var document: Dictionary = parsed
	var version := int(document.get("save_version", 0))
	if version < 1 or version > SAVE_VERSION:
		load_failed.emit(slot_id, "Unsupported save version.")
		return {}
	var payload: Variant = document.get("payload", {})
	if not payload is Dictionary:
		load_failed.emit(slot_id, "Save payload is malformed.")
		return {}
	load_completed.emit(slot_id, payload)
	return payload

func _is_valid_slot_id(slot_id: String) -> bool:
	if slot_id.is_empty() or slot_id.length() > 32:
		return false
	for character in slot_id:
		if not (character.is_valid_identifier() or character == "-"):
			return false
	return true

func _slot_path(slot_id: String) -> String:
	return "%s/%s.json" % [SAVE_DIRECTORY, slot_id]

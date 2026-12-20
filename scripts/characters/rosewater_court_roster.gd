extends RefCounted
class_name RosewaterCourtRoster

## Converts Rosewater Court's adult NPC records into the shared CharacterProfile resource.
## The existing NpcSchedule remains the source of daily location and activity.

static func build_profiles(settlement_data: Dictionary, wardrobe_data: Dictionary) -> Array[CharacterProfile]:
	var looks_by_npc: Dictionary = {}
	for look_variant in wardrobe_data.get("npc_looks", []):
		if look_variant is Dictionary:
			looks_by_npc[String(look_variant.get("npc_id", ""))] = look_variant

	var profiles: Array[CharacterProfile] = []
	for npc_variant in settlement_data.get("npcs", []):
		if not npc_variant is Dictionary:
			continue
		var npc: Dictionary = npc_variant
		if int(npc.get("age", 0)) < 18:
			continue
		var npc_id := String(npc.get("id", ""))
		var look: Dictionary = looks_by_npc.get(npc_id, {})
		var profile := CharacterProfile.new()
		profile.character_id = StringName(npc_id)
		profile.display_name = String(npc.get("name", npc_id))
		profile.race_id = StringName(str(npc.get("race_id", "human")))
		profile.is_player_character = false
		profile.is_adult = true
		profile.body_profile_id = StringName(str(look.get("body_profile_id", "human_adult_average")))
		profile.skeleton_profile_id = StringName(str(look.get("skeleton_profile_id", "humanoid_adult")))
		var npc_profile: Variant = npc.get("profile", {})
		if not npc_profile is Dictionary:
			npc_profile = {}
		profile.appearance = {
			"age": int(npc.get("age", 18)),
			"role": str(npc.get("role", "")),
			"wardrobe_id": str(look.get("outfit_id", "")),
			"wardrobe_look": look.duplicate(true),
			"npc_profile": npc_profile.duplicate(true)
		}
		profile.equipped_items = _equipped_items(look)
		profile.relationship_data = {
			"consent_state": "not_offered",
			"affinity": 0.0,
			"boundaries": look.get("boundaries", []).duplicate(true)
		}
		profiles.append(profile)
	return profiles

static func active_profiles_at_location(settlement_data: Dictionary, wardrobe_data: Dictionary, period: String, location_id: String) -> Array[CharacterProfile]:
	var active_ids: Dictionary = {}
	for npc in NpcSchedule.active_at_location(settlement_data, period, location_id):
		active_ids[String(npc.get("id", ""))] = true

	var active_profiles: Array[CharacterProfile] = []
	for profile in build_profiles(settlement_data, wardrobe_data):
		if active_ids.has(String(profile.character_id)):
			active_profiles.append(profile)
	return active_profiles

static func _equipped_items(look: Dictionary) -> Dictionary:
	var equipped: Dictionary = {}
	for item_id_variant in look.get("equipped_item_ids", []):
		var item_id := String(item_id_variant)
		if not item_id.is_empty():
			equipped[item_id] = true
	return equipped

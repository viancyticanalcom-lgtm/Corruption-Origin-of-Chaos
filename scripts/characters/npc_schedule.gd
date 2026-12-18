extends RefCounted
class_name NpcSchedule

static func period_for_hour(hour: int) -> String:
	var normalized_hour := posmod(hour, 24)
	if normalized_hour >= 5 and normalized_hour < 8:
		return "dawn"
	if normalized_hour >= 8 and normalized_hour < 12:
		return "morning"
	if normalized_hour >= 12 and normalized_hour < 16:
		return "midday"
	if normalized_hour >= 16 and normalized_hour < 21:
		return "evening"
	return "night"

static func location_for_period(npc: Dictionary, period: String) -> String:
	var schedule: Variant = npc.get("schedule", {})
	if schedule is Dictionary and schedule.has(period):
		return String(schedule[period])
	return String(npc.get("workplace", ""))

static func district_for_location(settlement: Dictionary, location_id: String) -> String:
	var buildings: Variant = settlement.get("buildings", [])
	if buildings is Array:
		for building in buildings:
			if building is Dictionary and String(building.get("id", "")) == location_id:
				return String(building.get("district", ""))
	var layout: Variant = settlement.get("layout", {})
	if layout is Dictionary:
		var districts: Variant = layout.get("districts", [])
		if districts is Array:
			for district in districts:
				if district is Dictionary and String(district.get("id", "")) == location_id:
					return location_id
	return ""

static func active_in_district(settlement: Dictionary, period: String, district_id: String) -> Array[Dictionary]:
	var active: Array[Dictionary] = []
	var npcs: Variant = settlement.get("npcs", [])
	if not npcs is Array:
		return active
	for npc in npcs:
		if not npc is Dictionary:
			continue
		var location_id := location_for_period(npc, period)
		if district_for_location(settlement, location_id) == district_id:
			active.append(npc)
	return active

static func active_at_location(settlement: Dictionary, period: String, location_id: String) -> Array[Dictionary]:
	var active: Array[Dictionary] = []
	var npcs: Variant = settlement.get("npcs", [])
	if not npcs is Array:
		return active
	for npc in npcs:
		if not npc is Dictionary:
			continue
		if location_for_period(npc, period) == location_id:
			active.append(npc)
	return active

class_name PiloCurrency
extends RefCounted

const COPPER_VALUE: int = 1
const BRONZE_VALUE: int = 10
const SILVER_VALUE: int = 100
const GOLD_VALUE: int = 1000

static func is_valid_amount(copper_value: int) -> bool:
	return copper_value >= 0

static func to_denominations(copper_value: int) -> Dictionary:
	if not is_valid_amount(copper_value):
		return {}
	var remaining := copper_value
	var gold := remaining / GOLD_VALUE
	remaining %= GOLD_VALUE
	var silver := remaining / SILVER_VALUE
	remaining %= SILVER_VALUE
	var bronze := remaining / BRONZE_VALUE
	var copper := remaining % BRONZE_VALUE
	return {
		"pilo_gold": gold,
		"pilo_silver": silver,
		"pilo_bronze": bronze,
		"pilo_copper": copper,
		"copper_value_total": copper_value
	}

static func from_denominations(gold: int, silver: int, bronze: int, copper: int) -> int:
	if gold < 0 or silver < 0 or bronze < 0 or copper < 0:
		return -1
	return gold * GOLD_VALUE + silver * SILVER_VALUE + bronze * BRONZE_VALUE + copper

extends Button

@export var upgrade: UpgradeData

func _ready() -> void:
	pressed.connect(_on_pressed)
	Currency.changed.connect(refresh)
	Stats.stats_changed.connect(_refresh)
	_refresh()

func _on_pressed() -> void:
	Stats.buy(upgrade)

func _refresh() -> void:
	var lvl: int = Stats.levels.get(upgrade.id, 0)
	if lvl >= upgrade.max_level:
		text = "%s (comprado)" % upgrade.display_name
		disabled = true
		return
	var cost: float = Stats.get_cost(upgrade)
	text = "%s (%d)" % [upgrade.display_name, int(cost)]
	disabled = Currency.money < cost

func refresh(_c: float) -> void:
	_refresh()

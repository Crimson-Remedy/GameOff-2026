
class_name UpgradeEffect extends Resource

enum Operation {ADD, MULT_TOTAL}

@export var stat: StringName
@export var op: Operation = Operation.MULT_TOTAL
@export var value_per_level: float = 1.0

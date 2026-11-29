class_name EnemyHealthLabel
## Shared floating health readout for regular enemies, following the boss precedent.
## A small billboarded Label3D positioned above the model; never takes input.

static func make(height: float) -> Label3D:
	var label := Label3D.new()
	label.name = "HealthLabel"
	label.position.y = height
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.font_size = 32
	label.pixel_size = 0.01
	label.outline_size = 8
	label.modulate = Color.WHITE
	return label


static func update_text(label: Label3D, health: int, max_health: int) -> void:
	if label != null:
		label.text = "%d / %d" % [health, max_health]

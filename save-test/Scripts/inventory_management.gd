extends Node

@onready var text: RichTextLabel = $"../RichTextLabel"

@export var inventory : Inventory
@export var item : Item

func _ready() -> void:
	update_inventory()

func update_inventory():
	text.text = "Inventory:\n"
	for i in inventory.inventory:
		text.text += i.item_name + "\n"


func _on_add_item_pressed() -> void:
	inventory.inventory.append(item)
	update_inventory()


func _on_delete_item_pressed() -> void:
	if inventory.inventory.size() > 0:
		inventory.inventory.remove_at(0)
	update_inventory()

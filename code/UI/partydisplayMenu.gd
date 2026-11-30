extends PanelContainer

@export var player : Player

func _process(delta):
	if !$"..".visible: visible = false

func _unhandled_input(event):
	if event is InputEventMouseButton:
		var hover = get_viewport().gui_get_hovered_control()
		if hover:
			print(hover)
			print(hover.visible)
			if !hover.visible:
				visible = false
		else:
			visible = false


func _on_party_box_pressed():
	for I in %TeamContainer.get_children(): I.queue_free()
	for I in %BoxGrid.get_children(): I.queue_free()
	
	$"../../PlayerUI".render(player)
	
	visible = true
	for I in player.party:
		var viewport = GlobalVars.createAgentViewport(I,true)
		var newButton = Button.new()
		newButton.add_child(viewport)
		newButton.icon = viewport.get_texture()
		%TeamContainer.add_child(newButton)
		newButton.expand_icon = true
		newButton.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		newButton.draw.connect(func():
			newButton.custom_minimum_size.y = newButton.size.x)
		newButton.pressed.connect(func():
			GlobalVars.playerBox.append(I)
			player.party.erase(I)
			_on_party_box_pressed()
			
			)
	await get_tree().process_frame
	
	for I in GlobalVars.playerBox:
		var viewport = GlobalVars.createAgentViewport(I,true)
		var newButton = Button.new()
		newButton.add_child(viewport)
		newButton.icon = viewport.get_texture()
		%BoxGrid.add_child(newButton)
		newButton.expand_icon = true
		newButton.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		newButton.draw.connect(func():
			newButton.custom_minimum_size.y = newButton.size.x)
		newButton.pressed.connect(func():
			player.party.append(I)
			GlobalVars.playerBox.erase(I)
			_on_party_box_pressed()
			)
		if player.party.size() >= 4:
			newButton.disabled = true

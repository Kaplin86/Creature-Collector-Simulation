extends PanelContainer

var agentHash : Agent

func render(agent : Agent):
	$VBoxContainer/Row1/NAME.text = agent.name
	$VBoxContainer/Row1/LV.text = "LV. " + str(agent.level)
	$VBoxContainer/HPBAR.max_value = agent._HPHash
	$VBoxContainer/HPBAR.value = agent.HP
	
	var typings = agent.getTyping()
	$VBoxContainer/Row1/TypingContainer/Typing1.texture = load("res://art/typings/"+str(typings[0])+".png")
	if typings.size() == 2:
		$VBoxContainer/Row1/TypingContainer/Typing2.texture = load("res://art/typings/"+str(typings[1])+".png")
	else:
		$VBoxContainer/Row1/TypingContainer/Typing2.texture = null
	
	agentHash = agent

func _process(delta):
	if agentHash:
		#print(agentHash," ", agentHash.HP, " - ", agentHash._HPHash)
		$VBoxContainer/HPBAR.value = lerp($VBoxContainer/HPBAR.value,agentHash.HP,delta * 2)

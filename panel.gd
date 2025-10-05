extends Panel

func _on_ready() -> void:
	%cardA.frame_coords = CardConsts.CARD_UNKNOWN_B
	%cardB.frame_coords = CardConsts.CARD_UNKNOWN_R

func _on_card_a_frame_changed() -> void:
	$groupA/l_true_frame.text = str(%cardA.frame)
	$l_iframe_a.text = str(%cardA.frame % CardConsts.SHEET_ROW)

func _on_card_b_frame_changed() -> void:
	$groupB/l_true_frame.text = str(%cardB.frame)
	$l_iframe_b.text = str(%cardB.frame % CardConsts.SHEET_ROW)

class_name Presentation extends FakeWindow
var slides:Array[PackedScene]
var root:Control=Control.new()
var current_slide:Control
var current_slide_index:int
var nav_controls_size =20

func openFile(path):
	var pres = load(path) as PresentationResource
	slides=pres.slides

func loadContent():
	var content = baseContent()
	var background = ColorRect.new()
	background.color= Color(0.2,0.2,0.2)
	openFile(file_path)
	if slides.size() <1:
		print("Presentation empty, res: ",file_path)
		return
	content.add_child(root)
	
	switch_to_slide(0)
	
	var nav_button_container:HBoxContainer= HBoxContainer.new()
	var button_right: Button = Button.new()
	var button_left: Button = Button.new()
	
	button_left.button_down.connect(switch_back)
	button_right.button_down.connect(switch_forward)
	
	root.add_child(nav_button_container)
	nav_button_container.add_child(button_left)
	nav_button_container.add_child(button_right)
	
	button_left.custom_minimum_size =Vector2(nav_controls_size,nav_controls_size)
	button_right.custom_minimum_size = Vector2(nav_controls_size, nav_controls_size)
	nav_button_container.set_anchors_and_offsets_preset(
		Control.PRESET_BOTTOM_LEFT,
		Control.PRESET_MODE_MINSIZE
	)
	return content

func switch_back(): switch_to_slide(current_slide_index-1)
func switch_forward(): switch_to_slide(current_slide_index+1)

func switch_to_slide(index:int):
	if index<0 or index>slides.size()-1:
		print("Reached end of slides")
		return
	if current_slide!= null and current_slide.get_parent() == root:
		root.remove_child(current_slide)
	current_slide=slides.get(index).instantiate()
	current_slide_index=index
	root.add_child(current_slide)
	root.move_child(current_slide,0)

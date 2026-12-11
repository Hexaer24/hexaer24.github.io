class_name DesktopButton extends VBoxContainer
@export var file_uid:String
@onready var desktop:Desktop=Broadcast.desktop
var background
var extension:FileMetadataResource.FileType
var icon_button:TextureButton

func _ready() -> void:
	focus_mode=Control.FOCUS_NONE
	var label=Label.new()
	add_child(label)
	icon_button=$TextureButton
	icon_button.connect("gui_input",desktop._on_texture_button_button_down.bind(self))
	
	var file_metadata:FileMetadataResource=load(file_uid)
	if file_metadata==null:
		print("Button has malformed file_uid, resource: '", file_uid, "' failed to load")
		return
	label.text = file_metadata.file_name
	set_button(file_metadata.file_type)

func set_button(ext:FileMetadataResource.FileType):
	match ext:
		FileMetadataResource.FileType.TEXT:
			icon_button.texture_normal= load("res://assets/notepad.png")
			icon_button.texture_hover=load("res://assets/notepad-hover.png")
		FileMetadataResource.FileType.DIR:
			icon_button.texture_normal = load("res://assets/folder.png")
		FileMetadataResource.FileType.MUSIC:
			icon_button.texture_normal=load("res://assets/disk.png")
			icon_button.texture_hover=null
	

class_name Desktop extends Control

var file_associations := {
	FileMetadataResource.FileType.TEXT: Notepad,
	FileMetadataResource.FileType.DIR: Folder,
	FileMetadataResource.FileType.MUSIC: MusicPlayer,
	FileMetadataResource.FileType.PRESENTATION: Presentation,
	"png": "ImageViewer"
}

func _ready() -> void:
	var window=create_window("uid://baex7ex1hkcwg")
	window.position=get_parent().size/3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func create_window(path_uid:String):
	var window = open_file(path_uid)
	window.mouse_filter=Control.MOUSE_FILTER_STOP
	window.connect("gui_input",_on_window_clicked.bind(window))
	add_child(window)
	return window

func _on_texture_button_button_down(event: InputEvent, button: DesktopButton) -> void:
	if event is InputEventMouseButton and event.pressed:
		var window =create_window(button.file_uid)
		window.position=button.position

func _on_window_clicked(event: InputEvent, window:FakeWindow):
	if event is InputEventMouseButton and event.pressed:
		window.move_to_front()

func open_file(file_uid: String):
	var file_metadata:FileMetadataResource = load(file_uid)
	var app_name=file_associations[file_metadata.file_type]
	var app_instance =app_name.new()
	app_instance.file_path=file_metadata.uid
	return app_instance

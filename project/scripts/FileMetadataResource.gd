class_name FileMetadataResource extends Resource

enum FileType{
	TEXT,
	MUSIC,
	PRESENTATION,
	DIR
}

@export var file_name:String
@export var uid:String
@export var file_type:FileType

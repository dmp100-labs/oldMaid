extends Control

# 전환할 다음 씬 경로 (파일시스템 도크에서 드래그하여 경로 수정 가능)
@export_file("*.tscn") var next_scene_path: String = "res://scenes/inGame.tscn"

# 자식 버튼 노드 참조
@onready var start_button: Button = $MenuButtons/Start
@onready var quit_button: Button = $MenuButtons/Quit

func _ready() -> void:
	# 버튼 클릭 시그널을 함수에 연결
	start_button.pressed.connect(_on_start_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)

# 시작 버튼 클릭 시
func _on_start_button_pressed() -> void:
	# 지정한 씬 파일로 화면 전환
	var error = get_tree().change_scene_to_file(next_scene_path)
	if error != OK:
		print("씬 전환 실패: ", error)

# 종료 버튼 클릭 시
func _on_quit_button_pressed() -> void:
	get_tree().quit()

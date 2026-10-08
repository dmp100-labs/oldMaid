extends Control
# 현재 스크립트를 Control 노드에 연결

# 씬에 있는 버튼을 변수로 가져옴
@onready var start_btn: Button = $StartBtn
@onready var quit_btn: Button = $QuitBtn


# 씬이 준비되면 한 번 실행ㄴ
func _ready() -> void:
	# 버튼의 pressed 신호와 함수 연결
	start_btn.pressed.connect(_on_start_btn_pressed)
	quit_btn.pressed.connect(_on_quit_btn_pressed)


# 시작 버튼을 눌렀을 때 실행
func _on_start_btn_pressed() -> void:
	print("시작 버튼 눌림")
	# 가위바위보 시작 구현


# 종료 버튼을 눌렀을 때 실행
func _on_quit_btn_pressed() -> void:
	# TitleScreen 씬으로 전환
	get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")

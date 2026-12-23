extends Control

## 结算面板中的前五名排行榜：名次 / 得分 / 最高连击
## 本次上榜行用金色边框 + 文字闪动 + ★ 标记突出显示

const GOLD: Color = Color(1.0, 0.85, 0.35)
const HEADER_COLOR: Color = Color(0.72, 0.74, 0.86)
const ROW_TEXT: Color = Color(0.92, 0.93, 0.98)
const ROW_BG: Color = Color(1.0, 1.0, 1.0, 0.05)
const HIT_BG: Color = Color(1.0, 0.78, 0.25, 0.18)

var _board: Node = null
var _font: Font = null
var _flash_time: float = 0.0

func _ready() -> void:
	_font = ThemeDB.fallback_font
	_board = get_tree().get_first_node_in_group("leaderboard")
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(delta: float) -> void:
	_flash_time += delta
	queue_redraw()

# 结算时刷新数据（确保拿到最新提交结果）
func show_board() -> void:
	_board = get_tree().get_first_node_in_group("leaderboard")
	_flash_time = 0.0
	queue_redraw()

func _draw() -> void:
	if _font == null:
		return
	var entries: Array = _board.get("entries") if _board != null else []
	var last_rank: int = _board.get("last_rank") if _board != null else -1

	# 列区域
	var col_rank := Rect2(20.0, 0.0, 90.0, 28.0)
	var col_score := Rect2(180.0, 0.0, 160.0, 28.0)
	var col_combo := Rect2(340.0, 0.0, 160.0, 28.0)
	# 标题行
	draw_string(_font, Vector2(col_rank.position.x, 20.0), I18n.t("名次"), HORIZONTAL_ALIGNMENT_CENTER, col_rank.size.x, 17, HEADER_COLOR)
	draw_string(_font, Vector2(col_score.position.x, 20.0), I18n.t("得分"), HORIZONTAL_ALIGNMENT_CENTER, col_score.size.x, 17, HEADER_COLOR)
	draw_string(_font, Vector2(col_combo.position.x, 20.0), I18n.t("最高连击"), HORIZONTAL_ALIGNMENT_CENTER, col_combo.size.x, 17, HEADER_COLOR)
	draw_line(Vector2(14.0, 30.0), Vector2(506.0, 30.0), Color(1.0, 0.82, 0.42, 0.3), 1.0)

	# 数据行
	var flash := 0.5 + 0.5 * sin(_flash_time * 7.0)
	for i in range(5):
		var row_y := 34.0 + float(i) * 44.0
		var row := Rect2(10.0, row_y, 500.0, 42.0)
		var is_hit := (i == last_rank)
		if is_hit:
			draw_rect(row, HIT_BG)
			draw_rect(row, GOLD, false, 2.0)
		else:
			draw_rect(row, ROW_BG)

		var base_y := row_y + 30.0
		if i < entries.size():
			var entry: Dictionary = entries[i]
			var score: int = int(entry["score"])
			var combo: int = int(entry["combo"])
			# 上榜行文字在白色与金色之间闪烁
			var text_color := ROW_TEXT
			if is_hit:
				text_color = ROW_TEXT.lerp(GOLD, flash)
			var rank_text := "%d" % (i + 1)
			var score_text := "%d" % score
			var combo_text := "x%d" % combo
			draw_string(_font, Vector2(col_rank.position.x, base_y), rank_text, HORIZONTAL_ALIGNMENT_CENTER, col_rank.size.x, 24, text_color)
			draw_string(_font, Vector2(col_score.position.x, base_y), score_text, HORIZONTAL_ALIGNMENT_CENTER, col_score.size.x, 24, text_color)
			draw_string(_font, Vector2(col_combo.position.x, base_y), combo_text, HORIZONTAL_ALIGNMENT_CENTER, col_combo.size.x, 24, text_color)
			# 上榜行 ★ 标记（同步闪烁）
			if is_hit:
				var star_alpha := 0.4 + 0.6 * flash
				draw_string(_font, Vector2(30.0, base_y), "★", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(1.0, 0.85, 0.3, star_alpha))
		else:
			# 空位
			var dim := Color(0.5, 0.5, 0.6, 0.6)
			draw_string(_font, Vector2(col_rank.position.x, base_y), "%d" % (i + 1), HORIZONTAL_ALIGNMENT_CENTER, col_rank.size.x, 22, dim)
			draw_string(_font, Vector2(col_score.position.x, base_y), "—", HORIZONTAL_ALIGNMENT_CENTER, col_score.size.x, 22, dim)
			draw_string(_font, Vector2(col_combo.position.x, base_y), "—", HORIZONTAL_ALIGNMENT_CENTER, col_combo.size.x, 22, dim)

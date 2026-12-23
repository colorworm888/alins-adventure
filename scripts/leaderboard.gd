extends Node

## 本地排行榜：持久化前五名得分（含最高连击），按分数降序、同分比连击
## 数据存于 user://leaderboard.json

const SAVE_PATH: String = "user://leaderboard.json"
const MAX_ENTRIES: int = 5

var entries: Array = []          # 每项: {"score": int, "combo": int, "id": int}
var last_rank: int = -1          # 本次上榜名次（0-based），-1 表示未上榜
var _next_id: int = 1

func _ready() -> void:
	add_to_group("leaderboard")
	load_entries()

func load_entries() -> void:
	entries.clear()
	_next_id = 1
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var text := file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(text)
	if parsed is Array:
		for item in parsed:
			if item is Dictionary and item.has("score") and item.has("combo"):
				var id := int(item.get("id", 0))
				entries.append({
					"score": int(item["score"]),
					"combo": int(item["combo"]),
					"id": id,
				})
				_next_id = maxi(_next_id, id + 1)
	_sort_entries()

func _sort_entries() -> void:
	# 分数降序；同分按连击降序；再同按 id 升序（早的靠前）
	entries.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if a["score"] != b["score"]:
			return a["score"] > b["score"]
		if a["combo"] != b["combo"]:
			return a["combo"] > b["combo"]
		return a["id"] < b["id"])
	if entries.size() > MAX_ENTRIES:
		entries = entries.slice(0, MAX_ENTRIES)

# 提交本局成绩，返回上榜名次（1~5），未上榜返回 -1
func submit(score: int, combo: int) -> int:
	last_rank = -1
	if score <= 0:
		# 0 分不入榜（避免空记录污染榜单）
		return -1
	var new_id := _next_id
	_next_id += 1
	entries.append({"score": score, "combo": combo, "id": new_id})
	_sort_entries()
	for i in range(entries.size()):
		if entries[i]["id"] == new_id:
			last_rank = i
			break
	save_entries()
	if last_rank < 0:
		return -1
	return last_rank + 1

func save_entries() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_warning(I18n.t("排行榜存档失败：无法打开 %s") % SAVE_PATH)
		return
	file.store_string(JSON.stringify(entries))
	file.close()

func clear_all() -> void:
	entries.clear()
	last_rank = -1
	_next_id = 1
	save_entries()

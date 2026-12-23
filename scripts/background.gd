extends Node2D

## 十一主题背景：草原/森林/雪原/火山/雨林/雪山/南极/沙漠/湖泊/海洋/太空
## 通过 set_theme(主题名) 切换，视差滚动

# 草原配色
const G_SKY_TOP: Color = Color(0.38, 0.72, 0.96)
const G_SKY_MID: Color = Color(0.62, 0.85, 0.98)
const G_SKY_LOW: Color = Color(0.90, 0.96, 0.86)
const G_HILL_FAR: Color = Color(0.45, 0.72, 0.44)
const G_HILL_NEAR: Color = Color(0.30, 0.62, 0.32)

# 森林配色（温寒带：冷蓝灰天空、墨绿针叶、白雪）
const F_SKY_TOP: Color = Color(0.20, 0.30, 0.45)
const F_SKY_MID: Color = Color(0.42, 0.55, 0.66)
const F_SKY_LOW: Color = Color(0.72, 0.82, 0.85)
const F_HILL_FAR: Color = Color(0.32, 0.45, 0.48)
const F_HILL_NEAR: Color = Color(0.16, 0.30, 0.28)

# 雪原配色（第三关：极光夜空、冰蓝雪山、雪松、飘雪）
const S_SKY_TOP: Color = Color(0.08, 0.16, 0.32)
const S_SKY_MID: Color = Color(0.22, 0.42, 0.62)
const S_SKY_LOW: Color = Color(0.62, 0.80, 0.90)
const S_MOUNT_FAR: Color = Color(0.45, 0.60, 0.75)
const S_MOUNT_NEAR: Color = Color(0.30, 0.45, 0.62)

# 火山配色（第四关：暗红天空、火山锥、熔岩、火星）
const V_SKY_TOP: Color = Color(0.16, 0.06, 0.08)
const V_SKY_MID: Color = Color(0.42, 0.14, 0.10)
const V_SKY_LOW: Color = Color(0.85, 0.35, 0.12)
const V_LAVA: Color = Color(1.0, 0.45, 0.08)
const V_LAVA_HOT: Color = Color(1.0, 0.85, 0.30)

# 第五~十一关配色
const R_SKY_TOP: Color = Color(0.10, 0.32, 0.20)   # 雨林
const R_SKY_LOW: Color = Color(0.42, 0.68, 0.38)
const M_SKY_TOP: Color = Color(0.40, 0.62, 0.86)   # 雪山
const M_SKY_LOW: Color = Color(0.88, 0.94, 0.99)
const A_SKY_TOP: Color = Color(0.12, 0.24, 0.46)   # 南极
const A_SKY_LOW: Color = Color(0.70, 0.86, 0.94)
const D_SKY_TOP: Color = Color(0.55, 0.32, 0.16)   # 沙漠
const D_SKY_LOW: Color = Color(0.96, 0.82, 0.52)
const L_SKY_TOP: Color = Color(0.30, 0.62, 0.82)   # 湖泊
const L_SKY_LOW: Color = Color(0.78, 0.92, 0.90)
const O_SKY_TOP: Color = Color(0.02, 0.12, 0.30)   # 海洋
const O_SKY_LOW: Color = Color(0.06, 0.42, 0.55)
const P_SKY_TOP: Color = Color(0.02, 0.01, 0.08)   # 太空
const P_SKY_LOW: Color = Color(0.10, 0.06, 0.20)

# 昆虫王国（微观草丛）：暖黄绿 + 阳光 + 巨型花草
const I_SKY_TOP: Color = Color(0.55, 0.88, 0.72)
const I_SKY_MID: Color = Color(0.80, 0.95, 0.66)
const I_SKY_LOW: Color = Color(0.98, 0.97, 0.72)
const I_LEAF_FAR: Color = Color(0.36, 0.70, 0.38)
const I_LEAF_NEAR: Color = Color(0.18, 0.52, 0.26)
const I_SUN: Color = Color(1.0, 0.95, 0.55)

# 第十二关：糖果王国
const Y_SKY_TOP: Color = Color(0.98, 0.62, 0.82)
const Y_SKY_MID: Color = Color(1.0, 0.80, 0.88)
const Y_SKY_LOW: Color = Color(1.0, 0.94, 0.85)
const Y_PINK: Color = Color(1.0, 0.55, 0.72)
const Y_CREAM: Color = Color(1.0, 0.86, 0.90)
const Y_CHOCO: Color = Color(0.45, 0.24, 0.18)
# 第十三关：云端天空城
const K_SKY_TOP: Color = Color(0.30, 0.62, 0.94)
const K_SKY_MID: Color = Color(0.58, 0.82, 0.98)
const K_SKY_LOW: Color = Color(0.88, 0.96, 1.0)
const K_ISLAND: Color = Color(0.42, 0.72, 0.52)
# 第十四关：梦境星河
const N_SKY_TOP: Color = Color(0.10, 0.08, 0.30)
const N_SKY_MID: Color = Color(0.28, 0.18, 0.52)
const N_SKY_LOW: Color = Color(0.52, 0.32, 0.66)
const N_STAR: Color = Color(1.0, 0.92, 0.65)
# 第十二关：赛博朋克飞船内部
const C_SKY_TOP: Color = Color(0.03, 0.02, 0.10)
const C_SKY_MID: Color = Color(0.10, 0.04, 0.22)
const C_SKY_LOW: Color = Color(0.22, 0.06, 0.30)
const C_NEON_CYAN: Color = Color(0.20, 1.0, 0.95)
const C_NEON_PINK: Color = Color(1.0, 0.25, 0.65)
const C_NEON_PURPLE: Color = Color(0.65, 0.35, 1.0)
const C_METAL: Color = Color(0.10, 0.12, 0.20)

var theme_name: String = "grassland"
var _time: float = 0.0
var _parallax: float = 0.0
var _scroll: float = 0.0            # 持续累加的世界滚动距离（横版卷轴：主体原地跑，场景向左流动）
var _tile_base: int = 0             # 当前图层世界索引基数（供形状相位使用，保证循环无缝）
const SCROLL_SPEED: float = 46.0    # 基础滚动速度 px/s（各层乘以不同 factor 形成视差）
var _clouds: Array[Dictionary] = []
var _flowers: Array[Dictionary] = []
var _butterflies: Array[Dictionary] = []
var _snow: Array[Dictionary] = []
var _embers: Array[Dictionary] = []
var _bubbles: Array[Dictionary] = []
var _stars: Array[Dictionary] = []
var _data_rain: Array[Dictionary] = []   # 赛博关：数据流光柱
var _insects: Array[Dictionary] = []     # 昆虫王国：飞舞的小虫/花粉
var _sparkles: Array[Dictionary] = []    # 糖果/云端/梦境：通用漂浮粒子（糖霜/气泡/星尘）
var _player: Node2D = null

func _ready() -> void:
	randomize()
	_player = get_tree().get_first_node_in_group("player")
	_init_scenery()

func _init_scenery() -> void:
	_clouds.clear(); _flowers.clear(); _butterflies.clear(); _snow.clear(); _embers.clear(); _bubbles.clear(); _stars.clear(); _data_rain.clear(); _insects.clear(); _sparkles.clear()
	for i in range(7):
		_clouds.append({"x": randf_range(0.0, 960.0), "y": randf_range(50.0, 220.0),
			"scale": randf_range(0.7, 1.5), "speed": randf_range(5.0, 14.0)})
	for i in range(34):
		_flowers.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(450.0, 468.0),
			"size": randf_range(2.5, 4.5), "phase": randf_range(0.0, TAU)})
	for i in range(5):
		_butterflies.append({"x": randf_range(0.0, 960.0), "y": randf_range(300.0, 430.0),
			"speed": randf_range(22.0, 40.0), "phase": randf_range(0.0, TAU), "scale": randf_range(0.8, 1.3)})
	for i in range(60):
		_snow.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(-20.0, 500.0),
			"speed": randf_range(20.0, 55.0), "size": randf_range(1.5, 3.8), "phase": randf_range(0.0, TAU)})
	for i in range(46):
		_embers.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(0.0, 520.0),
			"speed": randf_range(28.0, 78.0), "size": randf_range(1.6, 4.0), "phase": randf_range(0.0, TAU)})
	for i in range(40):
		_bubbles.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(0.0, 520.0),
			"speed": randf_range(18.0, 46.0), "size": randf_range(2.0, 6.0), "phase": randf_range(0.0, TAU)})
	for i in range(90):
		_stars.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(-20.0, 460.0),
			"size": randf_range(0.8, 2.6), "phase": randf_range(0.0, TAU)})
	for i in range(26):
		_data_rain.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(-100.0, 500.0),
			"speed": randf_range(70.0, 190.0), "len": randf_range(18.0, 54.0),
			"phase": randf_range(0.0, TAU), "pink": i % 3 == 0})
	for i in range(24):
		_insects.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(60.0, 470.0),
			"speed": randf_range(10.0, 34.0), "size": randf_range(1.8, 3.6),
			"phase": randf_range(0.0, TAU), "kind": i % 3})
	for i in range(46):
		_sparkles.append({"x": randf_range(-40.0, 1000.0), "y": randf_range(20.0, 470.0),
			"speed": randf_range(8.0, 26.0), "size": randf_range(1.5, 3.6),
			"phase": randf_range(0.0, TAU), "kind": i % 3})

func set_theme(name: String) -> void:
	if name not in ["grassland", "forest", "snowfield", "volcano", "rainforest",
		"snowmountain", "antarctica", "desert", "lake", "ocean", "space", "insect",
		"candy", "skycity", "dream", "cyber"]:
		return
	theme_name = name
	queue_redraw()

# 视差层的滚动状态：period 为图案重复周期(px)
# 返回 [offset(0~period 的平移量), base(已滚过的周期数，作为世界索引基数)]
# 把持续滚动 _scroll 与玩家左右移动 _parallax 叠加：主体走、场景也跟着动
func _layer(factor: float, period: float) -> Array:
	var shift: float = (_scroll + _parallax) * factor
	var base: int = int(floor(shift / period))
	var offset: float = shift - float(base) * period
	_tile_base = base
	return [offset, base]

# 把粒子 x 坐标按 span 循环到 [lo, lo+span)，实现无限滚动不露白
func _wrap(v: float, span: float, lo: float) -> float:
	var r: float = fmod(v, span)
	if r < 0.0:
		r += span
	return lo + r

func _process(delta: float) -> void:
	_time += delta
	# 主体原地奔跑，场景持续向左滚动（横版卷轴），玩家左右移动额外叠加视差
	_scroll += delta * SCROLL_SPEED
	if _player != null:
		_parallax = (_player.global_position.x - 480.0) * 0.25
	for cloud in _clouds:
		cloud["x"] = float(cloud["x"]) - float(cloud["speed"]) * delta
		if cloud["x"] < -160.0:
			cloud["x"] = 1120.0
	if theme_name == "insect":
		# 昆虫王国：小虫/花粉横向飘飞 + 轻微上下摆动
		for b in _insects:
			var ix: float = float(b["x"]) - float(b["speed"]) * delta
			if ix < -60.0:
				ix = 1020.0
				b["y"] = randf_range(60.0, 470.0)
			b["x"] = ix
	elif theme_name == "grassland" or theme_name == "rainforest" or theme_name == "lake":
		# 蝴蝶/蜻蜓横向飞舞
		for b in _butterflies:
			var bx: float = float(b["x"]) - float(b["speed"]) * delta
			if bx < -60.0:
				bx = 1020.0
			b["x"] = bx
	elif theme_name == "volcano" or theme_name == "desert":
		# 火星/沙尘上升飘动
		for e in _embers:
			e["y"] = float(e["y"]) - float(e["speed"]) * delta
			e["x"] = float(e["x"]) + sin(_time * 2.0 + float(e["phase"])) * 22.0 * delta
			if e["y"] < -20.0:
				e["y"] = 520.0
				e["x"] = randf_range(-40.0, 1000.0)
	elif theme_name == "candy" or theme_name == "skycity" or theme_name == "dream":
		# 糖果糖霜 / 云端气泡 / 梦境星尘：横向飘移 + 上下摆动
		for sp in _sparkles:
			var sx: float = float(sp["x"]) - float(sp["speed"]) * delta
			if sx < -40.0:
				sx = 1020.0
				sp["y"] = randf_range(20.0, 470.0)
			sp["x"] = sx
	elif theme_name == "cyber":
		# 数据流光柱向下坠落（赛博朋克飞船内部）
		for d in _data_rain:
			d["y"] = float(d["y"]) + float(d["speed"]) * delta
			if d["y"] > 540.0:
				d["y"] = -80.0
				d["x"] = randf_range(-40.0, 1000.0)
	elif theme_name == "ocean" or theme_name == "space":
		# 气泡上升 / 星点固化（星星在 _draw 里按 _time 闪烁）
		if theme_name == "ocean":
			for b in _bubbles:
				b["y"] = float(b["y"]) - float(b["speed"]) * delta
				b["x"] = float(b["x"]) + sin(_time * 2.0 + float(b["phase"])) * 10.0 * delta
				if b["y"] < -20.0:
					b["y"] = 520.0
					b["x"] = randf_range(-40.0, 1000.0)
	else:
		# 森林/雪原/雪山/南极/湖泊都飘雪
		for s in _snow:
			s["y"] = float(s["y"]) + float(s["speed"]) * delta
			s["x"] = float(s["x"]) + sin(_time * 1.5 + float(s["phase"])) * 12.0 * delta
			if s["y"] > 505.0:
				s["y"] = -20.0
				s["x"] = randf_range(-40.0, 1000.0)
	queue_redraw()

func _draw() -> void:
	match theme_name:
		"forest":
			_draw_forest()
		"snowfield":
			_draw_snowfield()
		"volcano":
			_draw_volcano()
		"rainforest":
			_draw_rainforest()
		"snowmountain":
			_draw_snowmountain()
		"antarctica":
			_draw_antarctica()
		"desert":
			_draw_desert()
		"lake":
			_draw_lake()
		"ocean":
			_draw_ocean()
		"space":
			_draw_space()
		"insect":
			_draw_insect()
		"candy":
			_draw_candy()
		"skycity":
			_draw_skycity()
		"dream":
			_draw_dream()
		"cyber":
			_draw_cyber()
		_:
			_draw_grassland()

# ============ 草原主题 ============
func _draw_grassland() -> void:
	_draw_sky(G_SKY_TOP, G_SKY_MID, G_SKY_LOW)
	_draw_sun()
	for cloud in _clouds:
		_draw_cloud(Vector2(float(cloud["x"]) - _parallax * 0.5, float(cloud["y"])), float(cloud["scale"]))
	_draw_hills(360.0, 70.0, G_HILL_FAR, 1.2)
	_draw_hills(430.0, 55.0, G_HILL_NEAR, 1.8)
	_draw_fence()
	_draw_grass()
	_draw_flowers()
	for b in _butterflies:
		_draw_butterfly(b)

func _draw_sky(top: Color, mid: Color, low: Color) -> void:
	var bands := 40
	var band_h := 500.0 / bands
	for i in range(bands):
		var t := float(i) / float(bands - 1)
		var color: Color
		if t < 0.6:
			color = top.lerp(mid, t / 0.6)
		else:
			color = mid.lerp(low, (t - 0.6) / 0.4)
		draw_rect(Rect2(-100.0, -20.0 + i * band_h, 1160.0, band_h + 2.0), color)

func _draw_sun() -> void:
	var center := Vector2(820.0 - _parallax * 0.25, 95.0)
	var rays := 12
	for i in range(rays):
		var a := float(i) / float(rays) * TAU + _time * 0.12
		var inner := 44.0
		var outer := 74.0 + sin(_time * 2.0 + float(i)) * 4.0
		draw_line(center + Vector2(cos(a), sin(a)) * inner,
			center + Vector2(cos(a), sin(a)) * outer,
			Color(1.0, 0.92, 0.45, 0.55), 3.0)
	for i in range(3):
		var r := 52.0 - float(i) * 8.0
		draw_circle(center, r, Color(1.0, 0.95, 0.6, 0.18))
	draw_circle(center, 32.0, Color(1.0, 0.94, 0.55))

func _draw_cloud(pos: Vector2, scale: float) -> void:
	var white := Color(1.0, 1.0, 1.0, 0.92)
	var shade := Color(0.88, 0.93, 1.0, 0.75)
	draw_circle(pos + Vector2(0.0, 8.0 * scale), 26.0 * scale, shade)
	draw_circle(pos, 24.0 * scale, white)
	draw_circle(pos + Vector2(26.0 * scale, 8.0 * scale), 19.0 * scale, white)
	draw_circle(pos + Vector2(-24.0 * scale, 8.0 * scale), 17.0 * scale, white)
	draw_circle(pos + Vector2(6.0 * scale, -14.0 * scale), 21.0 * scale, white)

func _draw_hills(base_y: float, height: float, color: Color, parallax_factor: float) -> void:
	var spacing := 115.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var points := PackedVector2Array()
	var x := -240.0 - frac
	var index: int = base - 2
	var left_x := x
	while x <= 1160.0:
		var wave := absf(sin(float(index) * 1.4))
		var h := height * (0.4 + 0.6 * wave)
		points.append(Vector2(x, base_y - h))
		x += spacing
		index += 1
	points.append(Vector2(x, 540.0))
	points.append(Vector2(left_x, 540.0))
	draw_colored_polygon(points, color)

func _draw_fence() -> void:
	var shift := (_scroll + _parallax) * 2.0
	var color := Color(0.72, 0.55, 0.36, 0.9)
	for i in range(16):
		var x := _wrap(float(i) * 90.0 - 120.0 - shift, 1440.0, -120.0)
		draw_rect(Rect2(x, 452.0, 8.0, 34.0), color)
		draw_rect(Rect2(x, 458.0, 78.0, 6.0), color)
		draw_rect(Rect2(x, 474.0, 78.0, 6.0), color)

func _draw_grass() -> void:
	var shift := (_scroll + _parallax) * 2.2
	var base_y := 478.0
	for i in range(70):
		var x := _wrap(float(i) * 15.0 - shift, 1050.0, 0.0)
		var h := 9.0 + 7.0 * absf(sin(float(i) * 2.3))
		var sway := sin(_time * 2.2 + float(i) * 0.7) * 3.5
		var color := Color(0.16, 0.42, 0.20, 0.65)
		var blade := PackedVector2Array([
			Vector2(x - 4.0, base_y), Vector2(x + sway, base_y - h), Vector2(x + 4.0, base_y),
		])
		draw_colored_polygon(blade, color)

func _draw_flowers() -> void:
	var petal_colors := [Color(1.0, 0.45, 0.5), Color(1.0, 0.9, 0.4), Color(0.95, 0.75, 1.0), Color.WHITE]
	for i in range(_flowers.size()):
		var f: Dictionary = _flowers[i]
		var x: float = _wrap(float(f["x"]) - (_scroll + _parallax) * 2.2, 1040.0, -40.0)
		var y: float = float(f["y"])
		var s: float = float(f["size"])
		var phase: float = float(f["phase"])
		var sway := sin(_time * 1.8 + phase) * 2.0
		var c: Color = petal_colors[i % petal_colors.size()]
		var center := Vector2(x + sway, y)
		draw_circle(center, s, c)
		draw_circle(center + Vector2(-s, 0.0), s * 0.7, c)
		draw_circle(center + Vector2(s, 0.0), s * 0.7, c)
		draw_circle(center + Vector2(0.0, -s), s * 0.7, c)
		draw_circle(center + Vector2(0.0, s), s * 0.7, c)
		draw_circle(center, s * 0.5, Color(1.0, 0.85, 0.2))

func _draw_butterfly(data: Dictionary) -> void:
	var x: float = float(data["x"]) - _parallax * 0.8
	var y: float = float(data["y"]) + sin(_time * 2.0 + float(data["phase"])) * 16.0
	var s: float = float(data["scale"])
	var flap := absf(sin(_time * 9.0 + float(data["phase"])))
	var wing_color := Color(1.0, 0.7, 0.85, 0.9)
	var spread := 4.0 + flap * 8.0
	draw_circle(Vector2(x - spread, y - 3.0), 6.0 * s, wing_color)
	draw_circle(Vector2(x + spread, y - 3.0), 6.0 * s, wing_color)
	draw_circle(Vector2(x - spread * 0.7, y + 4.0), 4.5 * s, Color(1.0, 0.85, 0.5, 0.9))
	draw_circle(Vector2(x + spread * 0.7, y + 4.0), 4.5 * s, Color(1.0, 0.85, 0.5, 0.9))
	draw_rect(Rect2(x - 1.5 * s, y - 4.0 * s, 3.0 * s, 12.0 * s), Color(0.3, 0.25, 0.2))

# ============ 温寒带森林主题 ============
func _draw_forest() -> void:
	_draw_sky(F_SKY_TOP, F_SKY_MID, F_SKY_LOW)
	_draw_moon()
	for cloud in _clouds:
		_draw_cloud(Vector2(float(cloud["x"]) - _parallax * 0.5, float(cloud["y"])), float(cloud["scale"] * 0.85))
	_draw_hills(340.0, 90.0, F_HILL_FAR, 1.2)
	# 远景针叶林（两层）
	_draw_pine_forest(400.0, 0.85, Color(0.14, 0.28, 0.26), 1.6, 1)
	_draw_pine_forest(455.0, 1.15, Color(0.09, 0.20, 0.19), 2.2, 2)
	_draw_snow_ground()
	_draw_snowfall()

func _draw_moon() -> void:
	var center := Vector2(180.0 - _parallax * 0.2, 100.0)
	for i in range(3):
		draw_circle(center, 40.0 - float(i) * 7.0, Color(0.92, 0.96, 1.0, 0.12))
	draw_circle(center, 26.0, Color(0.96, 0.98, 1.0))
	# 月亮暗面制造弯月感
	draw_circle(center + Vector2(9.0, -5.0), 23.0, F_SKY_MID)

func _draw_pine_forest(base_y: float, scale: float, color: Color, parallax_factor: float, layer: int) -> void:
	var spacing := 70.0 * scale
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var i: int = base - 2
	var x := -160.0 - frac
	while x <= 1160.0:
		var h := (120.0 + 50.0 * absf(sin(float(i) * 2.1 + float(layer)))) * scale
		var w := 34.0 * scale
		var top_y := base_y - h
		# 树干
		draw_rect(Rect2(x - 3.0 * scale, base_y - 12.0 * scale, 6.0 * scale, 16.0 * scale), Color(0.22, 0.16, 0.12, 0.9))
		# 三层三角形树冠
		for k in range(3):
			var ty := top_y + float(k) * h * 0.28
			var tw := w * (0.6 + float(k) * 0.28)
			var tri := PackedVector2Array([
				Vector2(x, ty),
				Vector2(x - tw, ty + h * 0.42),
				Vector2(x + tw, ty + h * 0.42),
			])
			draw_colored_polygon(tri, color)
			# 积雪（树冠顶部浅色）
			if k == 0:
				var snowtri := PackedVector2Array([
					Vector2(x, ty),
					Vector2(x - tw * 0.45, ty + h * 0.20),
					Vector2(x + tw * 0.45, ty + h * 0.20),
				])
				draw_colored_polygon(snowtri, Color(0.90, 0.94, 0.98, 0.8))
		x += spacing
		i += 1

func _draw_snow_ground() -> void:
	# 地面覆雪
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.88, 0.93, 0.96))
	# 起伏雪堆
	var sh1 := (_scroll + _parallax) * 2.0
	for i in range(20):
		var x := _wrap(float(i) * 60.0 - 100.0 - sh1, 1200.0, -100.0)
		draw_circle(Vector2(x, 476.0), 26.0, Color(0.92, 0.96, 0.98))
	# 松树落针/小草露出的暗点
	var sh2 := (_scroll + _parallax) * 2.2
	for i in range(30):
		var x := _wrap(float(i) * 34.0 - 40.0 - sh2, 1020.0, -40.0)
		var h := 5.0 + 4.0 * absf(sin(float(i) * 1.9))
		draw_line(Vector2(x, 478.0), Vector2(x + sin(_time + float(i)) * 2.0, 478.0 - h), Color(0.30, 0.42, 0.38, 0.7), 1.5)

func _draw_snowfall() -> void:
	for s in _snow:
		var x: float = _wrap(float(s["x"]) - (_scroll + _parallax) * 1.2, 1040.0, -40.0)
		var y: float = float(s["y"])
		var size: float = float(s["size"])
		draw_circle(Vector2(x, y), size, Color(1.0, 1.0, 1.0, 0.75))

# ============ 冰封雪原主题（第三关）============
func _draw_snowfield() -> void:
	_draw_sky(S_SKY_TOP, S_SKY_MID, S_SKY_LOW)
	_draw_aurora()
	_draw_stars_snow()
	for cloud in _clouds:
		_draw_cloud(Vector2(float(cloud["x"]) - _parallax * 0.5, float(cloud["y"])), float(cloud["scale"] * 0.7))
	_draw_snow_mountains(330.0, 120.0, S_MOUNT_FAR, 1.2, 1)
	_draw_snow_mountains(400.0, 95.0, S_MOUNT_NEAR, 1.9, 2)
	_draw_snow_pines(452.0, 1.0, Color(0.16, 0.28, 0.36), 2.2)
	_draw_ice_ground()
	_draw_snowfall()

func _draw_aurora() -> void:
	# 极光：几条随时间起伏的半透明彩带
	var bands := [
		{"color": Color(0.35, 1.0, 0.70, 0.22), "y": 70.0, "amp": 34.0, "freq": 0.9},
		{"color": Color(0.40, 0.85, 1.0, 0.20), "y": 110.0, "amp": 46.0, "freq": 1.3},
		{"color": Color(0.75, 0.55, 1.0, 0.14), "y": 55.0, "amp": 28.0, "freq": 1.7},
	]
	for b in bands:
		var y0: float = float(b["y"])
		var amp: float = float(b["amp"])
		var freq: float = float(b["freq"])
		var band_color: Color = b["color"]
		var pts := PackedVector2Array()
		for i in range(14):
			var x := -120.0 + float(i) * 92.0
			var wave := sin(_time * 0.6 + float(i) * freq * 0.5) * amp
			pts.append(Vector2(x - _parallax * 0.4, y0 + wave))
		for i in range(13, -1, -1):
			var x := -120.0 + float(i) * 92.0
			var wave := sin(_time * 0.6 + float(i) * freq * 0.5) * amp
			pts.append(Vector2(x - _parallax * 0.4, y0 + wave + 60.0))
		draw_colored_polygon(pts, band_color)

func _draw_stars_snow() -> void:
	# 用云的 x 位置当作固定星点（避免新增随机源导致闪烁）
	for i in range(_clouds.size()):
		var x := _wrap(float(_clouds[i]["x"]) * 0.8 - (_scroll + _parallax) * 0.15, 864.0, 0.0)
		var y := 40.0 + float(i) * 18.0
		var tw := 0.5 + 0.5 * sin(_time * 2.0 + float(i))
		draw_circle(Vector2(x, y), 1.6 + tw, Color(1.0, 1.0, 1.0, 0.5 + tw * 0.4))

func _draw_snow_mountains(base_y: float, height: float, color: Color, parallax_factor: float, layer: int) -> void:
	var spacing := 150.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var x := -200.0 - frac
	var i: int = base - 2
	while x <= 1160.0:
		var h := height * (0.6 + 0.4 * absf(sin(float(i) * 1.7 + float(layer))))
		var half_w := 90.0
		var peak := Vector2(x, base_y - h)
		var tri := PackedVector2Array([
			Vector2(x - half_w, base_y + 40.0), peak, Vector2(x + half_w, base_y + 40.0),
		])
		draw_colored_polygon(tri, color)
		# 雪顶
		var cap := PackedVector2Array([
			peak,
			Vector2(x - half_w * 0.32, base_y - h + h * 0.34),
			Vector2(x, base_y - h + h * 0.22),
			Vector2(x + half_w * 0.30, base_y - h + h * 0.36),
		])
		draw_colored_polygon(cap, Color(0.94, 0.97, 1.0, 0.92))
		x += 150.0
		i += 1

func _draw_snow_pines(base_y: float, scale: float, color: Color, parallax_factor: float) -> void:
	var spacing := 82.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var i: int = base - 2
	var x := -140.0 - frac
	while x <= 1160.0:
		var h := (70.0 + 34.0 * absf(sin(float(i) * 2.3))) * scale
		var w := 24.0 * scale
		draw_rect(Rect2(x - 2.5 * scale, base_y - 10.0 * scale, 5.0 * scale, 14.0 * scale), Color(0.24, 0.22, 0.24))
		for k in range(3):
			var ty := base_y - h + float(k) * h * 0.30
			var tw := w * (0.6 + float(k) * 0.3)
			draw_colored_polygon(PackedVector2Array([
				Vector2(x, ty), Vector2(x - tw, ty + h * 0.40), Vector2(x + tw, ty + h * 0.40),
			]), color)
			draw_colored_polygon(PackedVector2Array([
				Vector2(x, ty), Vector2(x - tw * 0.5, ty + h * 0.20), Vector2(x + tw * 0.5, ty + h * 0.20),
			]), Color(0.90, 0.95, 1.0, 0.85))
		x += 82.0
		i += 1

func _draw_ice_ground() -> void:
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.80, 0.88, 0.95))
	var sh1 := (_scroll + _parallax) * 2.0
	for i in range(22):
		var x := _wrap(float(i) * 56.0 - 100.0 - sh1, 1232.0, -100.0)
		draw_circle(Vector2(x, 476.0), 24.0, Color(0.90, 0.95, 1.0))
	# 冰面反光
	var sh2 := (_scroll + _parallax) * 2.2
	for i in range(16):
		var x := _wrap(float(i) * 70.0 - 80.0 - sh2, 1120.0, -80.0)
		draw_line(Vector2(x, 488.0), Vector2(x + 26.0, 488.0), Color(0.55, 0.82, 1.0, 0.5), 2.0)

# ============ 火山主题（第四关）============
func _draw_volcano() -> void:
	_draw_sky(V_SKY_TOP, V_SKY_MID, V_SKY_LOW)
	_draw_ash_clouds()
	_draw_volcano_cone()
	_draw_lava_ground()
	_draw_embers()

func _draw_ash_clouds() -> void:
	for i in range(6):
		var x := fmod(float(i) * 220.0 + 60.0 - _time * 6.0 - _parallax * 0.3, 1240.0) - 140.0
		var y := 60.0 + float(i % 3) * 42.0
		draw_circle(Vector2(x, y), 56.0, Color(0.12, 0.07, 0.08, 0.42))
		draw_circle(Vector2(x + 40.0, y + 10.0), 44.0, Color(0.12, 0.07, 0.08, 0.42))

func _draw_volcano_cone() -> void:
	# 远景火山锥（偏右，避开战斗区）
	var cx := 760.0 - _parallax * 0.5
	var peak_y := 150.0
	var base_y := 470.0
	var cone := PackedVector2Array([
		Vector2(cx - 360.0, base_y), Vector2(cx - 90.0, peak_y + 18.0),
		Vector2(cx - 42.0, peak_y), Vector2(cx + 42.0, peak_y),
		Vector2(cx + 90.0, peak_y + 18.0), Vector2(cx + 360.0, base_y),
	])
	draw_colored_polygon(cone, Color(0.20, 0.10, 0.10))
	# 火山口熔岩光
	draw_circle(Vector2(cx, peak_y + 6.0), 30.0, Color(1.0, 0.35, 0.08, 0.30))
	draw_circle(Vector2(cx, peak_y + 6.0), 16.0, V_LAVA)
	# 火山口喷出的火光柱
	var glow := 0.7 + 0.3 * sin(_time * 3.0)
	draw_colored_polygon(PackedVector2Array([
		Vector2(cx - 12.0, peak_y), Vector2(cx, peak_y - 46.0 * glow), Vector2(cx + 12.0, peak_y),
	]), Color(1.0, 0.55, 0.15, 0.5))
	# 山坡熔岩流
	draw_line(Vector2(cx - 20.0, peak_y + 24.0), Vector2(cx - 120.0, base_y), V_LAVA * glow, 5.0)
	draw_line(Vector2(cx + 18.0, peak_y + 26.0), Vector2(cx + 150.0, base_y), V_LAVA * glow, 4.0)
	# 左侧小火山
	var cx2 := 120.0 - _parallax * 0.4
	draw_colored_polygon(PackedVector2Array([
		Vector2(cx2 - 180.0, base_y), Vector2(cx2 - 30.0, 260.0),
		Vector2(cx2 + 30.0, 260.0), Vector2(cx2 + 180.0, base_y),
	]), Color(0.16, 0.09, 0.09))
	draw_circle(Vector2(cx2, 262.0), 12.0, V_LAVA)

func _draw_lava_ground() -> void:
	# 焦黑地面
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.14, 0.09, 0.09))
	# 地面熔岩裂缝（发光）
	var glow := 0.8 + 0.2 * sin(_time * 2.5)
	var shift := (_scroll + _parallax) * 2.0
	for i in range(10):
		var x := _wrap(float(i) * 120.0 - 100.0 - shift, 1200.0, -100.0)
		draw_line(Vector2(x, 480.0), Vector2(x + 46.0, 480.0), V_LAVA * glow, 3.0)
		draw_line(Vector2(x + 46.0, 480.0), Vector2(x + 74.0, 494.0), V_LAVA_HOT * glow, 2.0)
		draw_circle(Vector2(x + 20.0, 480.0), 4.0, V_LAVA_HOT * glow)

func _draw_embers() -> void:
	for e in _embers:
		var x: float = _wrap(float(e["x"]) - (_scroll + _parallax) * 1.1, 1040.0, -40.0)
		var y: float = float(e["y"])
		var size: float = float(e["size"])
		var a := 0.5 + 0.5 * sin(_time * 4.0 + float(e["phase"]))
		draw_circle(Vector2(x, y), size, Color(1.0, 0.55, 0.18, 0.45 + a * 0.4))
		draw_circle(Vector2(x, y), size * 0.45, Color(1.0, 0.9, 0.5, 0.7))

# ============ 热带雨林（第五关）============
func _draw_rainforest() -> void:
	_draw_sky(R_SKY_TOP, Color(0.20, 0.52, 0.30), R_SKY_LOW)
	_draw_sun_rain()
	# 远景雨林树冠层
	_draw_jungle_canopy(360.0, 0.9, Color(0.10, 0.34, 0.18), 1.2)
	_draw_jungle_canopy(430.0, 1.3, Color(0.06, 0.26, 0.14), 1.9)
	# 垂挂藤蔓
	_draw_vines()
	# 大棕榈叶前景
	_draw_palm_leaves()
	# 地面植被
	_draw_jungle_floor()
	# 蝴蝶（当作林间彩蝶）
	for b in _butterflies:
		_draw_butterfly(b)
	# 薄雾
	for i in range(4):
		var my: float = 300.0 + float(i) * 45.0
		draw_rect(Rect2(-100.0, my, 1160.0, 18.0), Color(0.75, 0.92, 0.78, 0.06))

func _draw_sun_rain() -> void:
	var center := Vector2(800.0 - _parallax * 0.2, 90.0)
	draw_circle(center, 40.0, Color(1.0, 0.96, 0.65, 0.20))
	draw_circle(center, 26.0, Color(1.0, 0.97, 0.72))
	# 穿过树冠的光柱
	for i in range(3):
		var lx: float = center.x - 60.0 + float(i) * 55.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(lx, 120.0), Vector2(lx + 24.0, 120.0),
			Vector2(lx + 60.0, 470.0), Vector2(lx - 40.0, 470.0),
		]), Color(1.0, 0.95, 0.6, 0.05))

func _draw_jungle_canopy(base_y: float, scale: float, color: Color, parallax_factor: float) -> void:
	var spacing: float = 90.0 * scale
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var x: float = -160.0 - frac
	var i: int = base - 2
	while x <= 1160.0:
		var r: float = (52.0 + 22.0 * absf(sin(float(i) * 1.7))) * scale
		draw_circle(Vector2(x, base_y - r * 0.4), r, color)
		draw_circle(Vector2(x + r * 0.7, base_y - r * 0.2), r * 0.7, color)
		x += 90.0 * scale
		i += 1

func _draw_vines() -> void:
	var shift := (_scroll + _parallax) * 1.4
	for i in range(12):
		var vx: float = _wrap(float(i) * 95.0 - 60.0 - shift, 1140.0, -60.0)
		var vy: float = 0.0
		var length: float = 120.0 + 80.0 * absf(sin(float(i) * 2.3))
		var sway: float = sin(_time * 1.5 + float(i)) * 8.0
		draw_line(Vector2(vx, vy), Vector2(vx + sway, length), Color(0.12, 0.38, 0.16, 0.8), 2.5)
		draw_circle(Vector2(vx + sway, length), 3.0, Color(0.25, 0.55, 0.22))

func _draw_palm_leaves() -> void:
	# 左右前景大棕榈叶
	for side in [-1.0, 1.0]:
		var bx: float = 480.0 + side * 560.0 - _parallax * 2.4
		for k in range(5):
			var ang: float = float(k) * 0.5 - 0.9
			var ex: float = bx - side * (150.0 + float(k) * 22.0)
			var ey: float = 80.0 + float(k) * 26.0
			draw_colored_polygon(PackedVector2Array([
				Vector2(bx, 520.0), Vector2(ex, ey), Vector2(ex - side * 30.0, ey + 26.0),
			]), Color(0.08, 0.30, 0.14, 0.75))

func _draw_jungle_floor() -> void:
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.16, 0.38, 0.18))
	var shift := (_scroll + _parallax) * 2.2
	for i in range(40):
		var x: float = _wrap(float(i) * 28.0 - 100.0 - shift, 1120.0, -100.0)
		var h: float = 12.0 + 10.0 * absf(sin(float(i) * 1.9))
		var sway: float = sin(_time * 2.0 + float(i)) * 4.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - 6.0, 478.0), Vector2(x + sway, 478.0 - h), Vector2(x + 6.0, 478.0),
		]), Color(0.20, 0.54, 0.22, 0.9))

# ============ 雪山（第六关）============
func _draw_snowmountain() -> void:
	_draw_sky(M_SKY_TOP, Color(0.68, 0.82, 0.94), M_SKY_LOW)
	_draw_moon()
	# 高耸雪山（三层）
	_draw_snow_mountains(340.0, 180.0, Color(0.55, 0.68, 0.82), 1.0, 1)
	_draw_snow_mountains(410.0, 140.0, Color(0.40, 0.56, 0.74), 1.7, 2)
	_draw_snow_mountains(460.0, 90.0, Color(0.30, 0.46, 0.64), 2.3, 3)
	# 山脊雪松
	_draw_snow_pines(474.0, 0.9, Color(0.18, 0.32, 0.30), 2.6)
	# 雪地
	_draw_snow_ground()
	_draw_snowfall()

# ============ 南极洲（第七关）============
func _draw_antarctica() -> void:
	_draw_sky(A_SKY_TOP, Color(0.35, 0.58, 0.78), A_SKY_LOW)
	_draw_aurora()
	_draw_stars_snow()
	# 远处冰山（半透明蓝）
	_draw_icebergs(360.0, 100.0, Color(0.55, 0.78, 0.88, 0.85), 1.2)
	_draw_icebergs(430.0, 70.0, Color(0.70, 0.88, 0.95, 0.9), 1.9)
	# 冰原
	_draw_ice_ground()
	# 企鹅剪影（远景，静态）
	for i in range(4):
		var px: float = 120.0 + float(i) * 240.0 - _parallax * 2.0
		draw_circle(Vector2(px, 462.0), 9.0, Color(0.15, 0.20, 0.28))
		draw_circle(Vector2(px - 2.0, 456.0), 6.0, Color(0.15, 0.20, 0.28))
	_draw_snowfall()

func _draw_icebergs(base_y: float, height: float, color: Color, parallax_factor: float) -> void:
	var spacing: float = 190.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var x: float = -200.0 - frac
	var i: int = base - 2
	while x <= 1160.0:
		var h: float = height * (0.6 + 0.4 * absf(sin(float(i) * 1.5)))
		var hw: float = 80.0
		var pts := PackedVector2Array([
			Vector2(x - hw, base_y + 40.0), Vector2(x - hw * 0.5, base_y - h * 0.5),
			Vector2(x - hw * 0.2, base_y - h), Vector2(x + hw * 0.3, base_y - h * 0.6),
			Vector2(x + hw, base_y + 40.0),
		])
		draw_colored_polygon(pts, color)
		# 冰山高光面
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - hw * 0.2, base_y - h), Vector2(x + hw * 0.3, base_y - h * 0.6),
			Vector2(x, base_y + 40.0),
		]), Color(0.88, 0.96, 1.0, 0.5))
		x += 190.0
		i += 1

# ============ 沙漠（第八关）============
func _draw_desert() -> void:
	_draw_sky(D_SKY_TOP, Color(0.82, 0.58, 0.28), D_SKY_LOW)
	draw_circle(Vector2(760.0 - _parallax * 0.2, 100.0), 46.0, Color(1.0, 0.92, 0.55, 0.25))
	draw_circle(Vector2(760.0 - _parallax * 0.2, 100.0), 30.0, Color(1.0, 0.94, 0.62))
	# 远景沙丘
	_draw_dunes(370.0, 70.0, Color(0.78, 0.58, 0.32), 1.2)
	_draw_dunes(440.0, 55.0, Color(0.88, 0.68, 0.38), 1.9)
	# 仙人掌
	_draw_cacti()
	# 沙尘
	_draw_embers()
	# 沙地
	_draw_sand_ground()

func _draw_dunes(base_y: float, height: float, color: Color, parallax_factor: float) -> void:
	var spacing: float = 100.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var pts := PackedVector2Array()
	var x: float = -240.0 - frac
	var i: int = base - 2
	var left_x := x
	while x <= 1160.0:
		var h: float = height * (0.5 + 0.5 * sin(float(i) * 1.1))
		pts.append(Vector2(x, base_y - h))
		x += spacing
		i += 1
	pts.append(Vector2(x, 540.0))
	pts.append(Vector2(left_x, 540.0))
	draw_colored_polygon(pts, color)

func _draw_cacti() -> void:
	var shift := (_scroll + _parallax) * 2.0
	for i in range(5):
		var cx: float = _wrap(150.0 + float(i) * 220.0 - shift, 1100.0, 150.0)
		draw_rect(Rect2(cx, 400.0, 18.0, 80.0), Color(0.24, 0.52, 0.28))
		draw_rect(Rect2(cx - 20.0, 420.0, 22.0, 10.0), Color(0.24, 0.52, 0.28))
		draw_rect(Rect2(cx - 20.0, 400.0, 10.0, 30.0), Color(0.24, 0.52, 0.28))
		draw_rect(Rect2(cx + 16.0, 410.0, 20.0, 10.0), Color(0.24, 0.52, 0.28))
		draw_rect(Rect2(cx + 26.0, 390.0, 10.0, 30.0), Color(0.24, 0.52, 0.28))

func _draw_sand_ground() -> void:
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.86, 0.68, 0.38))
	var shift := (_scroll + _parallax) * 2.2
	for i in range(24):
		var x: float = _wrap(float(i) * 50.0 - 100.0 - shift, 1200.0, -100.0)
		draw_arc(Vector2(x, 480.0), 16.0, PI, TAU, 10, Color(0.72, 0.54, 0.28), 1.5)

# ============ 湖泊（第九关）============
func _draw_lake() -> void:
	_draw_sky(L_SKY_TOP, Color(0.55, 0.80, 0.86), L_SKY_LOW)
	# 远山
	_draw_hills(350.0, 75.0, Color(0.42, 0.62, 0.58), 1.1)
	_draw_hills(410.0, 50.0, Color(0.30, 0.52, 0.46), 1.7)
	# 湖面（上方天空倒影）
	draw_rect(Rect2(-100.0, 440.0, 1160.0, 100.0), Color(0.32, 0.66, 0.78))
	_draw_lake_ripples()
	# 荷叶
	_draw_lilypads()
	# 蜻蜓（复用蝴蝶绘制）
	for b in _butterflies:
		_draw_butterfly(b)
	# 芦苇
	_draw_reeds()

func _draw_lake_ripples() -> void:
	var shift := (_scroll + _parallax) * 2.0
	for i in range(9):
		var ry: float = 448.0 + float(i) * 11.0
		var off: float = sin(_time * 1.5 + float(i)) * 14.0
		for j in range(7):
			var rx: float = _wrap(float(j) * 200.0 - 100.0 + off - shift, 1200.0, -100.0)
			draw_line(Vector2(rx, ry), Vector2(rx + 60.0, ry), Color(0.75, 0.92, 0.92, 0.35), 1.5)
	# 阳光倒影
	for i in range(6):
		var x: float = 760.0 - _parallax * 0.5 + sin(_time * 2.0 + float(i)) * 10.0
		draw_line(Vector2(x - 20.0, 450.0 + float(i) * 8.0), Vector2(x + 20.0, 450.0 + float(i) * 8.0),
			Color(1.0, 0.95, 0.7, 0.25), 2.0)

func _draw_lilypads() -> void:
	var shift := (_scroll + _parallax) * 2.2
	for i in range(6):
		var lx: float = _wrap(120.0 + float(i) * 170.0 - shift, 1020.0, 120.0)
		var ly: float = 470.0 + float(i % 2) * 14.0
		draw_circle(Vector2(lx, ly), 18.0, Color(0.30, 0.62, 0.32))
		draw_arc(Vector2(lx, ly), 18.0, 0.0, TAU, 12, Color(0.18, 0.46, 0.22), 2.0)
		if i % 2 == 0:
			draw_circle(Vector2(lx - 4.0, ly - 4.0), 5.0, Color(1.0, 0.75, 0.85))

func _draw_reeds() -> void:
	var shift := (_scroll + _parallax) * 2.4
	for i in range(14):
		var rx: float = _wrap(float(i) * 78.0 - 60.0 - shift, 1092.0, -60.0)
		var h: float = 30.0 + 20.0 * absf(sin(float(i) * 2.1))
		var sway: float = sin(_time * 2.0 + float(i)) * 4.0
		draw_line(Vector2(rx, 480.0), Vector2(rx + sway, 480.0 - h), Color(0.32, 0.58, 0.28), 2.5)
		draw_circle(Vector2(rx + sway, 480.0 - h), 3.0, Color(0.55, 0.42, 0.28))

# ============ 海洋（第十关）============
func _draw_ocean() -> void:
	_draw_sky(O_SKY_TOP, Color(0.03, 0.28, 0.45), O_SKY_LOW)
	# 水面光带
	var shift := (_scroll + _parallax) * 0.4
	for i in range(6):
		var lx: float = _wrap(200.0 + float(i) * 180.0 - shift, 1080.0, 200.0)
		draw_colored_polygon(PackedVector2Array([
			Vector2(lx, 0.0), Vector2(lx + 30.0, 0.0),
			Vector2(lx + 90.0, 480.0), Vector2(lx - 60.0, 480.0),
		]), Color(0.45, 0.85, 0.95, 0.05))
	# 珊瑚礁（底部）
	_draw_coral()
	# 水草
	_draw_seaweed()
	# 气泡
	for b in _bubbles:
		var bx: float = _wrap(float(b["x"]) - (_scroll + _parallax) * 1.0, 1040.0, -40.0)
		var by: float = float(b["y"])
		var bs: float = float(b["size"])
		draw_circle(Vector2(bx, by), bs, Color(0.7, 0.92, 1.0, 0.35))
		draw_circle(Vector2(bx - bs * 0.3, by - bs * 0.3), bs * 0.35, Color(1.0, 1.0, 1.0, 0.6))
	# 海底沙地
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.20, 0.42, 0.48))

func _draw_coral() -> void:
	var shift := (_scroll + _parallax) * 2.0
	for i in range(9):
		var cx: float = _wrap(80.0 + float(i) * 120.0 - shift, 1080.0, 80.0)
		var ch: float = 24.0 + 18.0 * absf(sin(float(i) * 2.0))
		var c: Color = Color(0.95, 0.45, 0.55) if i % 2 == 0 else Color(0.95, 0.65, 0.35)
		draw_line(Vector2(cx, 476.0), Vector2(cx, 476.0 - ch), c, 5.0)
		draw_line(Vector2(cx, 476.0 - ch * 0.6), Vector2(cx - 14.0, 476.0 - ch), c, 4.0)
		draw_line(Vector2(cx, 476.0 - ch * 0.5), Vector2(cx + 14.0, 476.0 - ch * 0.9), c, 4.0)
		draw_circle(Vector2(cx, 476.0 - ch), 4.0, c.lightened(0.2))

func _draw_seaweed() -> void:
	var shift := (_scroll + _parallax) * 2.2
	for i in range(12):
		var wx: float = _wrap(40.0 + float(i) * 88.0 - shift, 1056.0, 40.0)
		var h: float = 40.0 + 30.0 * absf(sin(float(i) * 1.7))
		var sway: float = sin(_time * 2.0 + float(i)) * 12.0
		draw_line(Vector2(wx, 478.0), Vector2(wx + sway, 478.0 - h), Color(0.20, 0.62, 0.42, 0.85), 3.0)
		draw_line(Vector2(wx + sway * 0.5, 478.0 - h * 0.5), Vector2(wx + sway - 8.0, 478.0 - h), Color(0.25, 0.70, 0.48, 0.8), 2.0)

# ============ 太空（第十一关）============
func _draw_space() -> void:
	_draw_sky(P_SKY_TOP, Color(0.05, 0.03, 0.14), P_SKY_LOW)
	# 闪烁星空
	for s in _stars:
		var sx: float = _wrap(float(s["x"]) - (_scroll + _parallax) * 0.4, 1040.0, -40.0)
		var sy: float = float(s["y"])
		var tw: float = 0.5 + 0.5 * sin(_time * 2.5 + float(s["phase"]))
		var ss: float = float(s["size"])
		draw_circle(Vector2(sx, sy), ss, Color(1.0, 1.0, 1.0, 0.35 + tw * 0.6))
	# 星云
	_draw_nebula()
	# 行星（带光环）
	_draw_planet()
	# 流星
	for i in range(3):
		var prog: float = fmod(_time * 0.6 + float(i) * 0.33, 1.0)
		var mx: float = -100.0 + prog * 1300.0
		var my: float = 60.0 + float(i) * 90.0 + prog * 40.0
		draw_line(Vector2(mx, my), Vector2(mx - 60.0, my - 18.0), Color(0.8, 0.9, 1.0, 0.5 * (1.0 - prog)), 2.0)
	# 空间站平台（地面）
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.12, 0.14, 0.20))
	var shift := (_scroll + _parallax) * 2.0
	for i in range(24):
		var gx: float = _wrap(float(i) * 48.0 - 100.0 - shift, 1152.0, -100.0)
		draw_line(Vector2(gx, 476.0), Vector2(gx, 508.0), Color(0.30, 0.36, 0.48), 2.0)
		draw_circle(Vector2(gx, 480.0), 1.5, Color(0.4, 0.85, 1.0, 0.7))

func _draw_nebula() -> void:
	var shift := (_scroll + _parallax) * 0.3
	for i in range(6):
		var nx: float = _wrap(240.0 + float(i) * 220.0 - shift, 1320.0, 240.0)
		var ny: float = 130.0 + float(i % 2) * 70.0
		var c: Color = Color(0.55, 0.25, 0.75, 0.10) if i % 2 == 0 else Color(0.20, 0.45, 0.85, 0.10)
		for k in range(4):
			draw_circle(Vector2(nx + float(k) * 26.0, ny + sin(_time * 0.5 + float(k)) * 10.0), 46.0, c)

func _draw_planet() -> void:
	var cx: float = 780.0 - _parallax * 0.25
	var cy: float = 140.0
	# 行星本体
	draw_circle(Vector2(cx, cy), 58.0, Color(0.35, 0.55, 0.75))
	draw_circle(Vector2(cx - 16.0, cy - 14.0), 44.0, Color(0.45, 0.68, 0.85))
	# 条纹
	for i in range(3):
		draw_arc(Vector2(cx, cy), 40.0 + float(i) * 8.0, 0.4, 2.6, 12, Color(0.25, 0.42, 0.62, 0.6), 3.0)
	# 光环
	draw_arc(Vector2(cx, cy), 84.0, 0.0, PI, 24, Color(0.85, 0.75, 0.55, 0.7), 5.0)
	draw_arc(Vector2(cx, cy), 84.0, PI, TAU, 24, Color(0.85, 0.75, 0.55, 0.35), 5.0)

# ============ 第十二关：赛博朋克飞船内部 ============
func _draw_cyber() -> void:
	# 深紫霓虹舱室背景
	_draw_sky(C_SKY_TOP, C_SKY_MID, C_SKY_LOW)
	# 顶部舱壁横梁与霓虹灯带
	_draw_cyber_ceiling()
	# 远景：巨大落地观景窗外的霓虹都市天际线
	_draw_cyber_city()
	# 中景：全息投影屏（旋转的星球数据）
	_draw_hologram()
	# 侧壁：金属立柱 + 电路纹 + 霓虹竖灯（视差滚动）
	_draw_cyber_pillars()
	# 数据流光柱
	for d in _data_rain:
		var dx: float = float(d["x"])
		var dy: float = float(d["y"])
		var dl: float = float(d["len"])
		var c: Color = C_NEON_PINK if bool(d["pink"]) else C_NEON_CYAN
		var a: float = 0.25 + 0.25 * absf(sin(_time * 3.0 + float(d["phase"])))
		draw_line(Vector2(dx, dy), Vector2(dx, dy - dl), Color(c.r, c.g, c.b, a), 2.0)
		draw_circle(Vector2(dx, dy), 2.2, Color(c.r, c.g, c.b, a + 0.2))
	# 地面：金属网格 + 霓虹边线
	_draw_cyber_floor()

func _draw_cyber_ceiling() -> void:
	# 顶部横梁（随滚动平移）
	draw_rect(Rect2(-100.0, 0.0, 1160.0, 46.0), Color(0.05, 0.06, 0.12))
	var shift := (_scroll + _parallax) * 1.6
	for i in range(14):
		var x: float = _wrap(float(i) * 90.0 - 100.0 - shift, 1260.0, -100.0)
		draw_rect(Rect2(x, 0.0, 8.0, 46.0), Color(0.16, 0.18, 0.28))
		draw_line(Vector2(x + 8.0, 40.0), Vector2(x + 80.0, 40.0), C_NEON_CYAN * (0.5 + 0.5 * sin(_time * 2.0 + float(i))), 2.0)
	# 顶部霓虹灯带
	draw_rect(Rect2(-100.0, 40.0, 1160.0, 3.0), Color(C_NEON_CYAN.r, C_NEON_CYAN.g, C_NEON_CYAN.b, 0.5))

func _draw_cyber_city() -> void:
	# 观景窗框
	var win := Rect2(60.0, 60.0, 840.0, 300.0)
	draw_rect(win, Color(0.04, 0.06, 0.16, 0.9))
	# 窗外霓虹都市：两层建筑剪影 + 霓虹窗格
	_draw_cyber_skyline(300.0, 120.0, Color(0.10, 0.10, 0.26), 1.1, 1)
	_draw_cyber_skyline(330.0, 90.0, Color(0.16, 0.08, 0.28), 1.7, 2)
	# 巨型霓虹广告牌
	var bx: float = 700.0 - _parallax * 0.6
	draw_rect(Rect2(bx, 96.0, 120.0, 70.0), Color(0.25, 0.05, 0.30, 0.8))
	draw_rect(Rect2(bx, 96.0, 120.0, 70.0), C_NEON_PINK * (0.6 + 0.4 * sin(_time * 3.0)), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(bx, 132.0), "NEO", HORIZONTAL_ALIGNMENT_CENTER, 120.0, 26, C_NEON_CYAN)
	# 窗框边线与反光
	draw_rect(win, Color(0.35, 0.45, 0.65, 0.7), false, 5.0)
	draw_line(Vector2(win.position.x, win.position.y), Vector2(win.position.x + 300.0, win.position.y + 300.0), Color(1.0, 1.0, 1.0, 0.05), 40.0)

func _draw_cyber_skyline(base_y: float, height: float, color: Color, parallax_factor: float, layer: int) -> void:
	var spacing := 74.0
	var t := _layer(parallax_factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var i: int = base - 2
	var x := 40.0 - frac
	while x <= 940.0:
		var h: float = height * (0.5 + 0.5 * absf(sin(float(i) * 1.9 + float(layer))))
		var w: float = 58.0
		draw_rect(Rect2(x, base_y - h, w, h), color)
		# 霓虹窗格
		var neon: Color = C_NEON_CYAN if i % 2 == 0 else C_NEON_PINK
		for k in range(3):
			for j in range(2):
				if (i + k + j + layer) % 3 == 0:
					continue
				var wx: float = x + 10.0 + float(j) * 22.0
				var wy: float = base_y - h + 12.0 + float(k) * 26.0
				if wy < base_y - 4.0:
					draw_rect(Rect2(wx, wy, 10.0, 12.0), Color(neon.r, neon.g, neon.b, 0.55))
		x += spacing
		i += 1

func _draw_hologram() -> void:
	# 右侧悬浮全息投影：旋转的数据星球
	var cx: float = 838.0 - _parallax * 0.8
	var cy: float = 200.0
	var pulse := 0.6 + 0.4 * sin(_time * 2.0)
	# 投影底座
	draw_rect(Rect2(cx - 56.0, 300.0, 112.0, 12.0), Color(0.16, 0.20, 0.32))
	draw_circle(Vector2(cx, 300.0), 40.0, Color(C_NEON_CYAN.r, C_NEON_CYAN.g, C_NEON_CYAN.b, 0.12 * pulse))
	# 星球本体
	draw_circle(Vector2(cx, cy), 46.0, Color(0.20, 0.55, 0.75, 0.55))
	draw_circle(Vector2(cx - 12.0, cy - 10.0), 32.0, Color(0.35, 0.75, 0.90, 0.35))
	# 旋转数据环
	for k in range(3):
		var a0: float = _time * (0.7 + float(k) * 0.35) + float(k) * 2.0
		draw_arc(Vector2(cx, cy), 54.0 + float(k) * 8.0, a0, a0 + 1.8, 20,
			Color(C_NEON_PURPLE.r, C_NEON_PURPLE.g, C_NEON_PURPLE.b, 0.6), 2.5)
	# 底座到星球的光束
	draw_colored_polygon(PackedVector2Array([
		Vector2(cx - 8.0, 300.0), Vector2(cx + 8.0, 300.0),
		Vector2(cx + 30.0, cy + 20.0), Vector2(cx - 30.0, cy + 20.0),
	]), Color(C_NEON_CYAN.r, C_NEON_CYAN.g, C_NEON_CYAN.b, 0.10))

func _draw_cyber_pillars() -> void:
	var shift := (_scroll + _parallax) * 2.0
	for i in range(9):
		var x: float = _wrap(float(i) * 150.0 - 90.0 - shift, 1350.0, -90.0)
		# 金属立柱
		draw_rect(Rect2(x, 56.0, 26.0, 416.0), C_METAL)
		draw_rect(Rect2(x, 56.0, 4.0, 416.0), Color(0.22, 0.26, 0.38))
		# 霓虹竖灯
		var neon: Color = C_NEON_CYAN if i % 2 == 0 else C_NEON_PINK
		var a: float = 0.45 + 0.35 * sin(_time * 2.5 + float(i))
		draw_rect(Rect2(x + 9.0, 70.0, 6.0, 380.0), Color(neon.r, neon.g, neon.b, a))
		# 电路节点
		for k in range(5):
			var ny: float = 90.0 + float(k) * 80.0
			draw_circle(Vector2(x + 13.0, ny), 4.0, Color(1.0, 1.0, 1.0, 0.4))
			draw_line(Vector2(x + 13.0, ny), Vector2(x + 46.0, ny), Color(neon.r, neon.g, neon.b, 0.35), 1.5)

func _draw_cyber_floor() -> void:
	# 金属地面
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.06, 0.08, 0.15))
	# 霓虹边线
	draw_rect(Rect2(-100.0, 470.0, 1160.0, 3.0), Color(C_NEON_PINK.r, C_NEON_PINK.g, C_NEON_PINK.b, 0.7))
	# 网格地板（透视感）
	var shift := (_scroll + _parallax) * 2.0
	for i in range(26):
		var gx: float = _wrap(float(i) * 48.0 - 100.0 - shift, 1248.0, -100.0)
		draw_line(Vector2(gx, 474.0), Vector2(gx - 6.0, 510.0), Color(C_NEON_CYAN.r, C_NEON_CYAN.g, C_NEON_CYAN.b, 0.35), 1.5)
	for j in range(3):
		var gy: float = 480.0 + float(j) * 12.0
		draw_line(Vector2(-100.0, gy), Vector2(1060.0, gy), Color(C_NEON_CYAN.r, C_NEON_CYAN.g, C_NEON_CYAN.b, 0.18), 1.0)

# ============ 第十一关：昆虫王国（微观草丛） ============
func _draw_insect() -> void:
	# 暖黄绿天空 + 阳光光晕
	_draw_sky(I_SKY_TOP, I_SKY_MID, I_SKY_LOW)
	_draw_insect_sun()
	# 远景：柔和远山草坡 + 漂浮蒲公英
	_draw_insect_farhills()
	_draw_insect_dandelions()
	# 阳光光柱（斜射）
	_draw_insect_rays()
	# 中景：巨型草叶（视差滚动）
	_draw_insect_grass(0.9, 96.0, I_LEAF_FAR, 1)
	_draw_insect_grass(1.6, 74.0, I_LEAF_NEAR, 2)
	# 巨型花朵（花茎+花瓣+花心）
	_draw_insect_flowers()
	# 飞舞的小虫与花粉
	for b in _insects:
		_draw_insect_bug(b)
	# 近景草叶 + 地面（覆盖底部）
	_draw_insect_grass(2.4, 58.0, Color(0.12, 0.40, 0.20), 3)
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.14, 0.38, 0.18))
	draw_rect(Rect2(-100.0, 470.0, 1160.0, 3.0), Color(0.45, 0.82, 0.35, 0.8))

func _draw_insect_sun() -> void:
	var cx: float = 820.0 - _parallax * 0.3
	var cy: float = 110.0
	var pulse: float = 1.0 + 0.06 * sin(_time * 1.5)
	for i in range(4):
		var r: float = (70.0 + float(i) * 26.0) * pulse
		draw_circle(Vector2(cx, cy), r, Color(I_SUN.r, I_SUN.g, I_SUN.b, 0.05))
	draw_circle(Vector2(cx, cy), 54.0, I_SUN)
	draw_circle(Vector2(cx, cy), 40.0, Color(1.0, 1.0, 0.85))

func _draw_insect_farhills() -> void:
	# 两层柔和草坡，随滚动无缝平移
	for layer in range(2):
		var base_y: float = 330.0 + float(layer) * 34.0
		var span: float = 200.0
		var t := _layer(0.5 + float(layer) * 0.3, span)
		var frac: float = t[0]
		var base: int = t[1]
		var col: Color = Color(0.52, 0.80, 0.48) if layer == 0 else Color(0.38, 0.70, 0.40)
		var i: int = base - 2
		var x: float = -100.0 - frac
		while x <= 1060.0:
			var h: float = 70.0 + 30.0 * absf(sin(float(i) * 1.3 + float(layer)))
			draw_circle(Vector2(x, base_y), h, col)
			draw_rect(Rect2(x - h, base_y, h * 2.0, 200.0), col)
			x += span
			i += 1

func _draw_insect_dandelions() -> void:
	# 蒲公英绒球：细茎 + 白色放射绒毛，缓慢飘移
	for i in range(6):
		var span: float = 260.0
		var x: float = _wrap(float(i) * 165.0 - 60.0 - (_scroll + _parallax) * 0.7, 990.0, -60.0)
		var y: float = 250.0 + float(i % 3) * 46.0 + sin(_time * 0.9 + float(i)) * 6.0
		draw_line(Vector2(x, y + 60.0), Vector2(x, y), Color(0.35, 0.62, 0.30, 0.8), 2.0)
		for k in range(9):
			var a: float = float(k) / 9.0 * TAU + _time * 0.15
			var ex: float = x + cos(a) * 16.0
			var ey: float = y + sin(a) * 16.0
			draw_line(Vector2(x, y), Vector2(ex, ey), Color(1.0, 1.0, 1.0, 0.55), 1.2)
			draw_circle(Vector2(ex, ey), 1.6, Color(1.0, 1.0, 1.0, 0.7))
		draw_circle(Vector2(x, y), 3.0, Color(0.95, 0.92, 0.72))

func _draw_insect_rays() -> void:
	# 从右上角斜射的半透明阳光光柱
	var cx: float = 820.0 - _parallax * 0.3
	for i in range(5):
		var spread: float = 34.0 + float(i) * 20.0
		var shimmer: float = 0.045 + 0.02 * sin(_time * 1.2 + float(i))
		draw_colored_polygon(PackedVector2Array([
			Vector2(cx - 12.0, 110.0), Vector2(cx + 12.0, 110.0),
			Vector2(cx + spread + 220.0, 480.0), Vector2(cx + spread - 60.0, 480.0),
		]), Color(1.0, 0.98, 0.65, shimmer))

func _draw_insect_grass(factor: float, spacing: float, color: Color, layer: int) -> void:
	# 巨型草叶：每片由两条弧边构成，顶部随风摆动
	var t := _layer(factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var i: int = base - 2
	var x: float = -100.0 - frac
	while x <= 1060.0:
		var h: float = 70.0 + 40.0 * absf(sin(float(i) * 2.1 + float(layer)))
		var sway: float = sin(_time * 1.6 + float(i) * 0.7 + float(layer)) * 10.0
		var bx: float = x
		var by: float = 478.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(bx - 12.0, by), Vector2(bx + sway - 4.0, by - h),
			Vector2(bx + sway + 6.0, by - h * 0.85), Vector2(bx + 14.0, by),
		]), color)
		# 叶脉高光
		draw_line(Vector2(bx, by), Vector2(bx + sway, by - h * 0.9), Color(1.0, 1.0, 0.8, 0.18), 1.5)
		x += spacing
		i += 1

func _draw_insect_flowers() -> void:
	# 巨型花朵：花茎 + 五瓣 + 花心，随滚动平移、随风轻摆
	var petals := [Color(1.0, 0.45, 0.60), Color(1.0, 0.75, 0.30), Color(0.85, 0.55, 1.0)]
	for i in range(7):
		var span: float = 300.0
		var x: float = _wrap(float(i) * 200.0 - 80.0 - (_scroll + _parallax) * 1.1, 1400.0, -80.0)
		var stem_h: float = 120.0 + float(i % 3) * 34.0
		var by: float = 478.0
		var sway: float = sin(_time * 1.2 + float(i)) * 6.0
		var cy: float = by - stem_h + sway
		# 花茎
		draw_line(Vector2(x, by), Vector2(x + sway, cy), Color(0.20, 0.55, 0.22), 4.0)
		# 叶子
		draw_colored_polygon(PackedVector2Array([
			Vector2(x, by - 30.0), Vector2(x - 34.0, by - 46.0), Vector2(x - 4.0, by - 52.0),
		]), I_LEAF_FAR)
		# 花瓣
		var pc: Color = petals[i % petals.size()]
		for k in range(5):
			var a: float = float(k) / 5.0 * TAU + _time * 0.25
			var px: float = x + sway + cos(a) * 15.0
			var py: float = cy + sin(a) * 15.0
			draw_circle(Vector2(px, py), 12.0, pc)
		draw_circle(Vector2(x + sway, cy), 9.0, Color(1.0, 0.88, 0.25))
		draw_circle(Vector2(x + sway, cy), 4.0, Color(0.75, 0.45, 0.12))

func _draw_insect_bug(data: Dictionary) -> void:
	# 三种小飞虫：蝴蝶(0)/蜜蜂(1)/光点花粉(2)
	var x: float = float(data["x"])
	var y: float = float(data["y"]) + sin(_time * 2.0 + float(data["phase"])) * 8.0
	var s: float = float(data["size"])
	var kind: int = int(data["kind"])
	if kind == 0:
		# 小蝴蝶：两对扇动翅膀
		var flap: float = 0.5 + 0.5 * absf(sin(_time * 9.0 + float(data["phase"])))
		draw_circle(Vector2(x - 5.0, y), 4.5 * s * (0.5 + flap), Color(1.0, 0.62, 0.80, 0.85))
		draw_circle(Vector2(x + 5.0, y), 4.5 * s * (0.5 + flap), Color(1.0, 0.62, 0.80, 0.85))
		draw_circle(Vector2(x, y), 2.0 * s, Color(0.4, 0.25, 0.35))
	elif kind == 1:
		# 小蜜蜂：黄黑条纹 + 振翅
		draw_circle(Vector2(x, y), 5.0 * s, Color(1.0, 0.82, 0.25))
		draw_rect(Rect2(x - 4.0 * s, y - 1.5 * s, 8.0 * s, 1.6 * s), Color(0.2, 0.15, 0.1))
		draw_circle(Vector2(x - 5.0 * s, y - 4.0 * s), 2.6 * s, Color(1.0, 1.0, 1.0, 0.5))
	else:
		# 光点花粉
		var tw: float = 0.4 + 0.6 * absf(sin(_time * 3.0 + float(data["phase"])))
		draw_circle(Vector2(x, y), s * tw, Color(1.0, 0.98, 0.7, 0.65))

# ============ 第十二关：糖果王国 ============
func _draw_candy() -> void:
	_draw_sky(Y_SKY_TOP, Y_SKY_MID, Y_SKY_LOW)
	# 棉花糖云
	for i in range(7):
		var cx: float = _wrap(float(i) * 165.0 - 40.0 - (_scroll + _parallax) * 0.7, 1155.0, -40.0)
		var cy: float = 80.0 + float(i % 3) * 46.0
		var pc: Color = Y_PINK if i % 2 == 0 else Color(0.72, 0.85, 1.0)
		_draw_candy_cloud(Vector2(cx, cy), 0.9 + float(i % 3) * 0.15, pc)
	# 棒棒糖山丘（远景滚动）
	_draw_candy_hills(0.8, 220.0, Color(1.0, 0.72, 0.84), 1)
	_draw_candy_hills(1.4, 180.0, Color(0.98, 0.58, 0.75), 2)
	# 巧克力河
	_draw_choco_river()
	# 棒棒糖树
	_draw_lollipops()
	# 糖霜粒子
	for sp in _sparkles:
		var x: float = float(sp["x"])
		var y: float = float(sp["y"]) + sin(_time * 2.0 + float(sp["phase"])) * 8.0
		var s: float = float(sp["size"])
		var c: Color = Y_PINK if int(sp["kind"]) == 0 else (Color(1.0, 0.9, 0.45) if int(sp["kind"]) == 1 else Color(0.7, 0.9, 1.0))
		draw_circle(Vector2(x, y), s, Color(c.r, c.g, c.b, 0.75))
	# 近景糖霜地面
	_draw_candy_ground()

func _draw_candy_cloud(pos: Vector2, scale: float, color: Color) -> void:
	var c := Color(color.r, color.g, color.b, 0.85)
	draw_circle(pos + Vector2(0, 8 * scale), 26 * scale, c)
	draw_circle(pos + Vector2(-22 * scale, 10 * scale), 20 * scale, c)
	draw_circle(pos + Vector2(24 * scale, 10 * scale), 18 * scale, c)
	draw_circle(pos + Vector2(6 * scale, -12 * scale), 22 * scale, c)
	# 高光
	draw_circle(pos + Vector2(-8 * scale, -14 * scale), 6 * scale, Color(1.0, 1.0, 1.0, 0.5))

func _draw_candy_hills(factor: float, spacing: float, color: Color, layer: int) -> void:
	var t := _layer(factor, spacing)
	var frac: float = t[0]
	var base: int = t[1]
	var i: int = base - 2
	var x: float = -100.0 - frac
	while x <= 1060.0:
		var h: float = 60.0 + 24.0 * absf(sin(float(i) * 1.7 + float(layer)))
		draw_circle(Vector2(x + spacing * 0.5, 440.0), h * 1.1, color)
		draw_rect(Rect2(x, 440.0, spacing, 100.0), color)
		x += spacing
		i += 1

func _draw_choco_river() -> void:
	# 蜿蜒巧克力河（半透明带反光）
	var pts := PackedVector2Array()
	for i in range(20):
		var x: float = -100.0 + float(i) * 60.0
		var y: float = 452.0 + sin(float(i) * 0.7 + _time * 0.8) * 6.0
		pts.append(Vector2(x, y))
	var lower := PackedVector2Array(pts)
	for i in range(pts.size() - 1, -1, -1):
		lower.append(Vector2(pts[i].x, pts[i].y + 18.0))
	if lower.size() >= 3:
		draw_colored_polygon(lower, Y_CHOCO)
		for i in range(pts.size()):
			draw_circle(pts[i], 2.5, Color(1.0, 0.85, 0.6, 0.35))

func _draw_lollipops() -> void:
	var colors := [Color(1.0, 0.45, 0.62), Color(0.55, 0.85, 1.0), Color(1.0, 0.85, 0.4), Color(0.75, 0.6, 1.0)]
	for i in range(8):
		var span: float = 300.0
		var x: float = _wrap(float(i) * 180.0 - 60.0 - (_scroll + _parallax) * 1.6, 1440.0, -60.0)
		var y: float = 448.0
		var stem: float = 74.0 + float(i % 3) * 20.0
		draw_line(Vector2(x, y), Vector2(x, y - stem), Color(1.0, 0.95, 0.85), 5.0)
		var cy: float = y - stem
		var c: Color = colors[i % colors.size()]
		var r: float = 20.0 + float(i % 2) * 5.0
		draw_circle(Vector2(x, cy), r + 4.0, Color(1.0, 1.0, 1.0, 0.6))
		draw_circle(Vector2(x, cy), r, c)
		# 螺旋
		for k in range(16):
			var a: float = float(k) * 0.7 + _time * 0.4
			var rr: float = 2.0 + float(k) * 1.15
			if rr > r - 2.0:
				break
			draw_circle(Vector2(x + cos(a) * rr, cy + sin(a) * rr), 2.0, Color(1.0, 1.0, 1.0, 0.7))

func _draw_candy_ground() -> void:
	draw_rect(Rect2(-100.0, 472.0, 1160.0, 40.0), Color(0.98, 0.72, 0.80))
	draw_rect(Rect2(-100.0, 470.0, 1160.0, 3.0), Color(1.0, 0.45, 0.62))
	var shift: float = (_scroll + _parallax) * 2.0
	for i in range(30):
		var gx: float = _wrap(float(i) * 40.0 - 100.0 - shift, 1200.0, -100.0)
		draw_circle(Vector2(gx, 490.0), 4.0, Color(1.0, 1.0, 1.0, 0.4))

# ============ 第十三关：云端天空城 ============
func _draw_skycity() -> void:
	_draw_sky(K_SKY_TOP, K_SKY_MID, K_SKY_LOW)
	# 太阳光晕
	draw_circle(Vector2(820.0 - _parallax * 0.2, 100.0), 80.0, Color(1.0, 0.98, 0.75, 0.18))
	draw_circle(Vector2(820.0 - _parallax * 0.2, 100.0), 44.0, Color(1.0, 0.97, 0.72))
	# 彩虹桥
	_draw_rainbow_bridge()
	# 远景云海
	for i in range(8):
		var cx: float = _wrap(float(i) * 150.0 - 60.0 - (_scroll + _parallax) * 0.6, 1200.0, -60.0)
		var cy: float = 250.0 + float(i % 4) * 34.0
		_draw_candy_cloud(Vector2(cx, cy), 1.1, Color(1.0, 1.0, 1.0))
	# 漂浮岛 + 城堡
	_draw_sky_islands()
	# 热气球
	_draw_balloons()
	# 云端气泡粒子
	for sp in _sparkles:
		var x: float = float(sp["x"])
		var y: float = float(sp["y"]) + sin(_time * 1.5 + float(sp["phase"])) * 10.0
		draw_circle(Vector2(x, y), float(sp["size"]), Color(1.0, 1.0, 1.0, 0.6))
	# 云朵地面
	_draw_sky_ground()

func _draw_rainbow_bridge() -> void:
	var cols := [Color(1.0, 0.5, 0.5, 0.35), Color(1.0, 0.75, 0.4, 0.35), Color(1.0, 0.95, 0.5, 0.35),
		Color(0.5, 0.95, 0.6, 0.35), Color(0.5, 0.8, 1.0, 0.35), Color(0.75, 0.6, 1.0, 0.35)]
	for i in range(cols.size()):
		draw_arc(Vector2(480.0, 400.0), 300.0 + float(i) * 10.0, PI * 1.05, PI * 1.95, 40, cols[i], 6.0)

func _draw_sky_islands() -> void:
	for i in range(5):
		var span: float = 340.0
		var x: float = _wrap(float(i) * 240.0 - 40.0 - (_scroll + _parallax) * 1.2, 1200.0, -40.0)
		var y: float = 300.0 + float(i % 2) * 90.0
		# 岛体（上宽下尖）
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - 70.0, y), Vector2(x + 70.0, y),
			Vector2(x + 34.0, y + 34.0), Vector2(x, y + 58.0), Vector2(x - 34.0, y + 34.0),
		]), Color(0.55, 0.38, 0.24))
		# 草地顶
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - 70.0, y), Vector2(x + 70.0, y),
			Vector2(x + 58.0, y - 10.0), Vector2(x - 58.0, y - 10.0),
		]), K_ISLAND)
		# 小城堡
		if i % 2 == 0:
			draw_rect(Rect2(x - 22.0, y - 54.0, 44.0, 44.0), Color(0.95, 0.90, 0.82))
			draw_colored_polygon(PackedVector2Array([
				Vector2(x - 28.0, y - 54.0), Vector2(x, y - 78.0), Vector2(x + 28.0, y - 54.0),
			]), Color(0.85, 0.45, 0.55))
			draw_rect(Rect2(x - 5.0, y - 30.0, 10.0, 20.0), Color(0.45, 0.32, 0.22))

func _draw_balloons() -> void:
	var cols := [Color(1.0, 0.45, 0.55), Color(0.45, 0.75, 1.0), Color(1.0, 0.82, 0.4)]
	for i in range(6):
		var span: float = 260.0
		var x: float = _wrap(float(i) * 200.0 - 30.0 - (_scroll + _parallax) * 1.5, 1230.0, -30.0)
		var y: float = 120.0 + float(i % 3) * 70.0 + sin(_time * 0.8 + float(i)) * 8.0
		var c: Color = cols[i % cols.size()]
		var r: float = 24.0
		draw_circle(Vector2(x, y), r, c)
		draw_circle(Vector2(x - 8.0, y - 8.0), 6.0, Color(1.0, 1.0, 1.0, 0.35))
		draw_line(Vector2(x - 10.0, y + r - 2.0), Vector2(x - 6.0, y + r + 12.0), Color(0.4, 0.3, 0.2), 1.0)
		draw_line(Vector2(x + 10.0, y + r - 2.0), Vector2(x + 6.0, y + r + 12.0), Color(0.4, 0.3, 0.2), 1.0)
		draw_rect(Rect2(x - 8.0, y + r + 12.0, 16.0, 12.0), Color(0.6, 0.4, 0.25))

func _draw_sky_ground() -> void:
	# 蓬松云朵地面
	for i in range(10):
		var x: float = _wrap(float(i) * 110.0 - 60.0 - (_scroll + _parallax) * 2.0, 1100.0, -60.0)
		draw_circle(Vector2(x, 486.0), 34.0, Color(1.0, 1.0, 1.0, 0.95))
	draw_rect(Rect2(-100.0, 480.0, 1160.0, 60.0), Color(0.92, 0.96, 1.0))
	draw_rect(Rect2(-100.0, 478.0, 1160.0, 3.0), Color(1.0, 1.0, 1.0))

# ============ 第十四关：梦境星河 ============
func _draw_dream() -> void:
	_draw_sky(N_SKY_TOP, N_SKY_MID, N_SKY_LOW)
	# 银河带
	_draw_galaxy()
	# 星星（复用 _stars 闪烁）
	for st in _stars:
		var sx: float = float(st["x"])
		var sy: float = float(st["y"])
		var tw: float = 0.4 + 0.6 * absf(sin(_time * 2.0 + float(st["phase"])))
		draw_circle(Vector2(sx, sy), float(st["size"]) * tw, Color(1.0, 0.96, 0.8, 0.5 + tw * 0.5))
	# 月亮船
	_draw_moon_boat()
	# 漂浮梦境岛
	_draw_dream_islands()
	# 星尘粒子
	for sp in _sparkles:
		var x: float = float(sp["x"])
		var y: float = float(sp["y"]) + sin(_time * 1.8 + float(sp["phase"])) * 12.0
		var s: float = float(sp["size"])
		draw_circle(Vector2(x, y), s, Color(N_STAR.r, N_STAR.g, N_STAR.b, 0.75))
		if s > 2.8:
			draw_line(Vector2(x - s * 2.0, y), Vector2(x + s * 2.0, y), Color(1.0, 0.95, 0.7, 0.5), 1.0)
			draw_line(Vector2(x, y - s * 2.0), Vector2(x, y + s * 2.0), Color(1.0, 0.95, 0.7, 0.5), 1.0)
	# 星云地面
	_draw_dream_ground()

func _draw_galaxy() -> void:
	# 斜向银河：两层半透明光带 + 密集星点
	for layer in range(2):
		var shift: float = (_scroll + _parallax) * (0.3 + float(layer) * 0.2)
		var alpha: float = 0.05 + float(layer) * 0.03
		var bob: float = sin(shift * 0.01) * 12.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(-100.0, 120.0 + bob), Vector2(1060.0, 40.0 + bob),
			Vector2(1060.0, 130.0 + bob), Vector2(-100.0, 210.0 + bob),
		]), Color(0.7, 0.6, 1.0, alpha))
	var i: int = 0
	while i < 60:
		var x: float = _wrap(float(i) * 46.0 - (_scroll + _parallax) * 0.4, 1100.0, -100.0)
		var y: float = 120.0 + (x / 960.0) * 90.0 + sin(float(i) * 2.1) * 26.0
		draw_circle(Vector2(x, y), 1.8, Color(1.0, 0.9, 1.0, 0.65))
		i += 1

func _draw_moon_boat() -> void:
	var cx: float = 760.0 - _parallax * 0.4
	var cy: float = 150.0 + sin(_time * 0.6) * 6.0
	# 弯月
	draw_circle(Vector2(cx, cy), 52.0, Color(1.0, 0.94, 0.62, 0.9))
	draw_circle(Vector2(cx + 22.0, cy - 14.0), 46.0, N_SKY_TOP)
	# 小船（月牙下方）
	draw_colored_polygon(PackedVector2Array([
		Vector2(cx - 46.0, cy + 44.0), Vector2(cx + 46.0, cy + 44.0),
		Vector2(cx + 30.0, cy + 62.0), Vector2(cx - 30.0, cy + 62.0),
	]), Color(0.45, 0.32, 0.55))

func _draw_dream_islands() -> void:
	for i in range(4):
		var span: float = 360.0
		var x: float = _wrap(float(i) * 280.0 - 40.0 - (_scroll + _parallax) * 1.0, 1160.0, -40.0)
		var y: float = 320.0 + float(i % 2) * 80.0 + sin(_time + float(i)) * 6.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(x - 60.0, y), Vector2(x + 60.0, y),
			Vector2(x, y + 50.0),
		]), Color(0.42, 0.30, 0.62))
		draw_circle(Vector2(x, y - 4.0), 58.0, Color(0.55, 0.42, 0.78, 0.5))
		# 岛上的小星星
		draw_circle(Vector2(x, y - 20.0), 5.0, Color(1.0, 0.92, 0.6))
	for k in range(3):
		var zx: float = _wrap(float(k) * 340.0 - 20.0 - (_scroll + _parallax) * 1.5, 1040.0, -20.0)
		var zy: float = 200.0 + float(k) * 60.0
		draw_string(ThemeDB.fallback_font, Vector2(zx, zy), "Z z z", HORIZONTAL_ALIGNMENT_LEFT, 100.0, 20, Color(0.8, 0.75, 1.0, 0.5))

func _draw_dream_ground() -> void:
	# 紫色星云软地面
	var bands := 6
	for i in range(bands):
		var c: Color = Color(0.30, 0.20, 0.48).lerp(Color(0.52, 0.36, 0.68), float(i) / float(bands - 1))
		draw_rect(Rect2(-100.0, 472.0 + float(i) * 10.0, 1160.0, 12.0), c)
	draw_rect(Rect2(-100.0, 470.0, 1160.0, 3.0), Color(0.85, 0.70, 1.0, 0.7))
	for i in range(20):
		var gx: float = _wrap(float(i) * 52.0 - (_scroll + _parallax) * 2.0, 1040.0, -40.0)
		draw_circle(Vector2(gx, 486.0 + float(i % 3) * 10.0), 2.0, Color(1.0, 0.92, 0.7, 0.6))

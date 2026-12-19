import sys

base = "/workspace/.build/up/"

# ---------- 1) BoardView：新增提示字段 ----------
p = base + "smali/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

if "hintValid" in s:
    sys.exit("already patched")

anchor = ".field private lastMove:Lcom/pikafish/xiangqi/Board$Move;"
assert anchor in s
s = s.replace(anchor, """.field private hintC1:I

.field private hintC2:I

.field private hintR1:I

.field private hintR2:I

.field private hintValid:Z

.field private lastMove:Lcom/pikafish/xiangqi/Board$Move;""", 1)

# ---------- 2) onDraw：两个分支都画箭头 ----------
old = """    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawLegalTargets(Landroid/graphics/Canvas;)V

    return-void"""
new = """    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawLegalTargets(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawHint(Landroid/graphics/Canvas;)V

    return-void"""
cnt = s.count(old)
assert cnt == 2, "onDraw blocks: %d" % cnt
s = s.replace(old, new, 2)

# ---------- 3) setState：走子后清除提示 ----------
old = """.method public setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 0
"""
new = """.method public setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 1
"""
assert old in s
s = s.replace(old, new, 1)

old = """    .line 66
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    return-void
.end method"""
new = """    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    return-void
.end method"""
assert old in s
s = s.replace(old, new, 1)

# ---------- 4) 新增 setHintUci + drawHint（用 sx/sy，支持翻转棋盘） ----------
extra = """

.method public setHintUci(Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_end

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_end

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v0, 0x61

    if-lt v2, v0, :cond_end

    const/16 v1, 0x69

    if-gt v2, v1, :cond_end

    const/16 v0, 0x30

    if-lt v3, v0, :cond_end

    const/16 v1, 0x39

    if-gt v3, v1, :cond_end

    const/16 v0, 0x61

    if-lt v4, v0, :cond_end

    const/16 v1, 0x69

    if-gt v4, v1, :cond_end

    const/16 v0, 0x30

    if-lt v5, v0, :cond_end

    const/16 v1, 0x39

    if-gt v5, v1, :cond_end

    const/16 v0, 0x61

    sub-int/2addr v2, v0

    sub-int/2addr v4, v0

    const/16 v0, 0x30

    sub-int/2addr v3, v0

    sub-int/2addr v5, v0

    if-ne v2, v4, :cond_set

    if-ne v3, v5, :cond_end

    :cond_set
    iput v2, p0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I

    iput v3, p0, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    iput v4, p0, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    iput v5, p0, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    :cond_end
    return-void
.end method

.method private drawHint(Landroid/graphics/Canvas;)V
    .locals 14

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    if-eqz v0, :cond_end

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v9

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sy(I)F

    move-result v10

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v11

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sy(I)F

    move-result v12

    sub-float v11, v11, v9

    sub-float v12, v12, v10

    mul-float v0, v11, v11

    mul-float v1, v12, v12

    add-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_ok

    return-void

    :cond_ok
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    if-eqz v0, :cond_blue

    iget-char v1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    const/16 v2, 0x72

    if-ne v1, v2, :cond_blue

    const v0, -0x4feff0

    goto :setc

    :cond_blue
    const v0, -0xe59192

    :setc
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v0, 0xff

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    const v0, 0x3eb33333    # 0.35f

    const/16 v1, 0x24

    int-to-float v1, v1

    div-float v0, v0, v1

    mul-float v2, v11, v0

    mul-float v3, v12, v0

    iget v13, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v0, 0x3df5c28f    # 0.12f

    mul-float v0, v13, v0

    const/16 v1, 0x24

    int-to-float v1, v1

    div-float v5, v0, v1

    const/4 v4, 0x0

    move v0, v9

    move v1, v10

    const/4 v6, 0x0

    const/16 v7, 0x24

    :loop_a
    if-ge v6, v7, :end_a

    invoke-virtual {p1, v0, v1, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v0, v2

    add-float/2addr v1, v3

    add-float/2addr v4, v5

    add-int/lit8 v6, v6, 0x1

    goto :loop_a

    :end_a
    const/4 v6, 0x0

    const/16 v7, 0x30

    int-to-float v13, v7

    const v0, 0x3f266666    # 0.65f

    div-float v0, v0, v13

    mul-float v2, v11, v0

    mul-float v3, v12, v0

    iget v13, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v0, 0x3e8f5c29    # 0.28f

    mul-float v4, v13, v0

    int-to-float v0, v7

    div-float v0, v4, v0

    move v5, v0

    const v0, 0x3eb33333    # 0.35f

    mul-float v13, v11, v0

    add-float v13, v13, v9

    mul-float v0, v12, v0

    add-float v0, v0, v10

    move v1, v0

    move v0, v13

    :loop_b
    if-ge v6, v7, :end_b

    invoke-virtual {p1, v0, v1, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v0, v2

    add-float/2addr v1, v3

    sub-float/2addr v4, v5

    add-int/lit8 v6, v6, 0x1

    goto :loop_b

    :end_b
    :cond_end
    return-void
.end method
"""
s = s + extra
open(p, "w", encoding="utf-8").write(s)

# ---------- 5) MainActivity：boardView 改 public ----------
p = base + "smali/com/pikafish/xiangqi/MainActivity.smali"
s = open(p, encoding="utf-8").read()
old = ".field private boardView:Lcom/pikafish/xiangqi/BoardView;"
new = ".field public boardView:Lcom/pikafish/xiangqi/BoardView;"
assert old in s
s = s.replace(old, new, 1)
open(p, "w", encoding="utf-8").write(s)

# ---------- 6) 两个 onInfo 注入 ----------
for cls in ["MainActivity$5", "MainActivity$6"]:
    p = base + "smali/com/pikafish/xiangqi/%s.smali" % cls
    s = open(p, encoding="utf-8").read()
    old = """.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 4
"""
    new = """.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 4

    iget-object v0, p0, Lcom/pikafish/xiangqi/%s;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-object v0, v0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    iget-object v1, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->setHintUci(Ljava/lang/String;)V
""" % cls
    assert old in s, cls
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)

print("patched uploaded app")

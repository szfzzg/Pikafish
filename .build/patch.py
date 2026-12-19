import re, io, sys

p = "/workspace/.build/src/smali_classes3/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

# 1) 提示相关字段改为静态（跨实例共享）
fields = ["hintC1", "hintC2", "hintR1", "hintR2", "hintRed", "hintValid"]
for f in fields:
    old = re.search(r"^\.field private %s(:[IZ])$" % f, s, re.M)
    if not old:
        sys.exit("field not found: " + f)
    s = s.replace(old.group(0), ".field private static %s%s" % (f, old.group(1)))

# 2) iget/iput -> sget/sput
pat = re.compile(r"^(\s*)i(get|put)(-boolean)? (v\d+|p\d+), p0, Lcom/pikafish/xiangqi/BoardView;->hint(C1|C2|R1|R2|Red|Valid):([IZ])$", re.M)
n = len(pat.findall(s))
s = pat.sub(lambda m: "%ss%s%s %s, Lcom/pikafish/xiangqi/BoardView;->hint%s:%s" %
            (m.group(1), m.group(2), m.group(3) or "", m.group(4), m.group(5), m.group(6)), s)

# 3) 新增代际字段
anchor = ".field private hintBmp:Landroid/graphics/Bitmap;"
if anchor not in s:
    sys.exit("hintBmp field not found")
s = s.replace(anchor, anchor + "\n\n.field private static hintGen:I\n\n.field private static lastDrawGen:I", 1)

# 4) 重写 drawHint：按绘制时坐标直接画
i = s.index(".method private drawHint(Landroid/graphics/Canvas;)V")
j = s.index(".end method", i) + len(".end method")
new_draw = """.method private drawHint(Landroid/graphics/Canvas;)V
    .locals 17

    sget-boolean v0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    if-eqz v0, :cond_end

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v0

    sget v1, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->sy(I)F

    move-result v1

    sget v2, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v2

    sget v3, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/BoardView;->sy(I)F

    move-result v3

    sub-float v4, v2, v0

    sub-float v5, v3, v1

    mul-float v6, v4, v4

    mul-float v7, v5, v5

    add-float v6, v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_draw

    return-void

    :cond_draw
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-boolean v9, Lcom/pikafish/xiangqi/BoardView;->hintRed:Z

    if-eqz v9, :cond_blue

    const v9, -0x4feff0

    goto :goto_color

    :cond_blue
    const v9, -0xe59192

    :goto_color
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v9, 0xdc

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v9, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v10, 0x3df5c28f    # 0.12f

    mul-float v9, v9, v10

    iget v10, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v11, 0x3e8f5c29    # 0.28f

    mul-float v10, v10, v11

    const/4 v11, 0x0

    const/16 v12, 0x24

    :loop_a
    if-ge v11, v12, :end_a

    int-to-float v13, v11

    int-to-float v14, v12

    div-float v13, v13, v14

    const v14, 0x3eb33333    # 0.35f

    mul-float v14, v13, v14

    mul-float v15, v4, v14

    add-float v15, v15, v0

    mul-float v16, v5, v14

    add-float v16, v16, v1

    mul-float v14, v9, v13

    invoke-virtual {p1, v15, v16, v14, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :loop_a

    :end_a
    const/4 v11, 0x0

    const/16 v12, 0x30

    :loop_b
    if-ge v11, v12, :end_b

    int-to-float v13, v11

    int-to-float v14, v12

    div-float v13, v13, v14

    const v14, 0x3f266666    # 0.65f

    mul-float v14, v13, v14

    const v15, 0x3eb33333    # 0.35f

    add-float v14, v14, v15

    mul-float v15, v4, v14

    add-float v15, v15, v0

    mul-float v16, v5, v14

    add-float v16, v16, v1

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v14, v14, v13

    mul-float v14, v10, v14

    invoke-virtual {p1, v15, v16, v14, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :loop_b

    :end_b
    sget v11, Lcom/pikafish/xiangqi/BoardView;->hintGen:I

    sget v12, Lcom/pikafish/xiangqi/BoardView;->lastDrawGen:I

    if-ne v11, v12, :cond_end

    sput v11, Lcom/pikafish/xiangqi/BoardView;->lastDrawGen:I

    const-string v11, "PKQ"

    const-string v12, "D ok"

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_end
    return-void
.end method"""
s = s[:i] + new_draw + s[j:]

# 5) updateHintBitmap 改为只递增代际（不再用离屏位图）
i = s.index(".method private updateHintBitmap()V")
j = s.index(".end method", i) + len(".end method")
new_upd = """.method private updateHintBitmap()V
    .locals 1

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintGen:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/pikafish/xiangqi/BoardView;->hintGen:I

    return-void
.end method"""
s = s[:i] + new_upd + s[j:]

open(p, "w", encoding="utf-8").write(s)
print("iget/iput replaced:", n)

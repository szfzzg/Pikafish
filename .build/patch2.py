import re, sys

p = "/workspace/.build/src/smali_classes3/com/pikafish/xiangqi/BoardView.smali"
s = open(p, encoding="utf-8").read()

i = s.index(".method private drawHint(Landroid/graphics/Canvas;)V")
j = s.index(".end method", i) + len(".end method")

new_draw = """.method private drawHint(Landroid/graphics/Canvas;)V
    .locals 14

    sget-boolean v0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    if-eqz v0, :cond_end

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintC1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v9

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sy(I)F

    move-result v10

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->sx(I)F

    move-result v11

    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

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

    sget-boolean v0, Lcom/pikafish/xiangqi/BoardView;->hintRed:Z

    if-eqz v0, :cond_blue

    const v0, -0x4feff0

    goto :goto_color

    :cond_blue
    const v0, -0xe59192

    :goto_color
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v0, 0xdc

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
    sget v0, Lcom/pikafish/xiangqi/BoardView;->hintGen:I

    sget v1, Lcom/pikafish/xiangqi/BoardView;->lastDrawGen:I

    if-ne v0, v1, :cond_end

    sput v0, Lcom/pikafish/xiangqi/BoardView;->lastDrawGen:I

    const-string v0, "PKQ"

    const-string v1, "D ok"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_end
    return-void
.end method"""

s = s[:i] + new_draw + s[j:]
open(p, "w", encoding="utf-8").write(s)
print("drawHint rewritten")

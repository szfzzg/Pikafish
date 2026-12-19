.class public final Lcom/pikafish/xiangqi/BoardPainter;
.super Ljava/lang/Object;
.source "BoardPainter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/view/View;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V
    .locals 7

    .line 13
    nop

    .line 15
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, p1, p2}, Lcom/pikafish/xiangqi/CustomSkin;->drawBoard(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/view/View;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    const/4 v0, 0x1

    .line 18
    :cond_0
    goto :goto_0

    .line 16
    :catchall_0
    move-exception p2

    .line 17
    nop

    .line 19
    :goto_0
    if-nez v0, :cond_1

    .line 21
    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move-object v6, p7

    :try_start_1
    invoke-static/range {v0 .. v6}, Lcom/pikafish/xiangqi/BoardPainter;->drawBuiltin(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 22
    :goto_1
    goto :goto_2

    :catchall_1
    move-exception p2

    goto :goto_1

    .line 25
    :cond_1
    :goto_2
    :try_start_2
    sget-boolean p2, Lcom/pikafish/xiangqi/Cal;->grid:Z

    if-eqz p2, :cond_2

    .line 26
    invoke-static {p0, p1, p4, p5, p6}, Lcom/pikafish/xiangqi/Cal;->drawGrid(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    .line 28
    :catchall_2
    move-exception p0

    :cond_2
    :goto_3
    nop

    .line 29
    return-void
.end method

.method private static drawBuiltin(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;FFFLandroid/graphics/RectF;)V
    .locals 2

    .line 32
    if-nez p2, :cond_0

    return-void

    .line 33
    :cond_0
    const v0, 0x433c7000    # 188.4375f

    div-float v0, p3, v0

    .line 34
    const v1, 0x433eaaab

    div-float/2addr p3, v1

    .line 35
    const/high16 v1, 0x42d90000    # 108.5f

    mul-float v1, v1, v0

    sub-float/2addr p4, v1

    .line 36
    const/high16 v1, 0x42ca0000    # 101.0f

    mul-float v1, v1, p3

    sub-float/2addr p5, v1

    .line 37
    const v1, 0x44d78000    # 1724.0f

    mul-float v0, v0, v1

    add-float/2addr v0, p4

    .line 38
    const/high16 v1, 0x44f00000    # 1920.0f

    mul-float p3, p3, v1

    add-float/2addr p3, p5

    .line 39
    invoke-virtual {p6, p4, p5, v0, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 40
    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 41
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 42
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 43
    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3, p6, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 44
    return-void
.end method

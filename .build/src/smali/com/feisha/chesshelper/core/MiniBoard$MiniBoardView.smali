.class final Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;
.super Landroid/view/View;
.source "MiniBoard.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/MiniBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MiniBoardView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000c\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0015J\u0018\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;",
        "Landroid/view/View;",
        "ctx",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "piecePaint",
        "Landroid/graphics/Paint;",
        "onDraw",
        "",
        "cv",
        "Landroid/graphics/Canvas;",
        "arrowPts",
        "",
        "mv",
        "",
        "side",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final piecePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 376
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 378
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->piecePaint:Landroid/graphics/Paint;

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 381
    invoke-virtual {p0, p1, v0}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private final arrowPts(Ljava/lang/String;C)[F
    .locals 11

    const/4 v0, 0x0

    .line 438
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x61

    const/4 v2, 0x1

    .line 439
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    const/4 v4, 0x2

    .line 440
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v5, v5, -0x61

    const/4 v6, 0x3

    .line 441
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    const/16 v7, 0x77

    const/4 v8, 0x4

    const/high16 v9, 0x42400000    # 48.0f

    const/high16 v10, 0x428a0000    # 69.0f

    if-ne p2, v7, :cond_0

    .line 444
    new-array p2, v8, [F

    int-to-float v1, v1

    mul-float/2addr v1, v10

    add-float/2addr v1, v9

    aput v1, p2, v0

    rsub-int/lit8 v0, v3, 0x9

    int-to-float v0, v0

    mul-float/2addr v0, v10

    add-float/2addr v0, v9

    aput v0, p2, v2

    int-to-float v0, v5

    mul-float/2addr v0, v10

    add-float/2addr v0, v9

    .line 445
    aput v0, p2, v4

    rsub-int/lit8 p1, p1, 0x9

    int-to-float p1, p1

    mul-float/2addr p1, v10

    add-float/2addr p1, v9

    aput p1, p2, v6

    return-object p2

    .line 449
    :cond_0
    new-array p2, v8, [F

    rsub-int/lit8 v1, v1, 0x8

    int-to-float v1, v1

    mul-float/2addr v1, v10

    add-float/2addr v1, v9

    aput v1, p2, v0

    int-to-float v0, v3

    mul-float/2addr v0, v10

    add-float/2addr v0, v9

    aput v0, p2, v2

    rsub-int/lit8 v0, v5, 0x8

    int-to-float v0, v0

    mul-float/2addr v0, v10

    add-float/2addr v0, v9

    .line 450
    aput v0, p2, v4

    int-to-float p1, p1

    mul-float/2addr p1, v10

    add-float/2addr p1, v9

    aput p1, p2, v6

    return-object p2
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    const-string v1, "cv"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 386
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getBoardBmp$p()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 387
    :cond_0
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x44208000    # 642.0f

    div-float/2addr v3, v4

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-gtz v5, :cond_1

    :goto_0
    return-void

    .line 389
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 390
    invoke-virtual {v2, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 393
    iget-object v3, v0, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->piecePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 395
    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-static {v1}, Lcom/feisha/chesshelper/core/MiniBoard;->access$currentState(Lcom/feisha/chesshelper/core/MiniBoard;)Lcom/feisha/chesshelper/core/MiniBoard$BoardState;

    move-result-object v8

    .line 396
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getFen()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v3, 0x0

    if-lez v1, :cond_2

    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getFen()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/feisha/chesshelper/core/MiniBoard;->access$expandFen(Lcom/feisha/chesshelper/core/MiniBoard;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v3

    .line 397
    :goto_1
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getFen()Ljava/lang/String;

    move-result-object v4

    const-string v5, " b"

    const/4 v9, 0x0

    const/4 v10, 0x2

    invoke-static {v4, v5, v9, v10, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x77

    if-eqz v3, :cond_3

    const/16 v3, 0x62

    move v11, v3

    goto :goto_2

    :cond_3
    move v11, v4

    :goto_2
    if-eqz v1, :cond_8

    move v3, v9

    :goto_3
    const/16 v5, 0xa

    if-ge v3, v5, :cond_8

    move v5, v9

    :goto_4
    const/16 v6, 0x9

    if-ge v5, v6, :cond_7

    mul-int/lit8 v6, v3, 0xa

    add-int/2addr v6, v5

    .line 403
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_6

    .line 404
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x2f

    if-eq v6, v7, :cond_6

    const/16 v7, 0x31

    if-eq v6, v7, :cond_6

    .line 406
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getPieceBmps$p()Ljava/util/HashMap;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    if-nez v6, :cond_4

    goto :goto_6

    :cond_4
    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v12, 0x428a0000    # 69.0f

    if-ne v11, v4, :cond_5

    int-to-float v13, v5

    mul-float/2addr v13, v12

    add-float/2addr v13, v7

    int-to-float v14, v3

    goto :goto_5

    :cond_5
    rsub-int/lit8 v13, v5, 0x8

    int-to-float v13, v13

    mul-float/2addr v13, v12

    add-float/2addr v13, v7

    rsub-int/lit8 v14, v3, 0x9

    int-to-float v14, v14

    :goto_5
    mul-float/2addr v14, v12

    add-float/2addr v14, v7

    .line 416
    iget-object v7, v0, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->piecePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6, v13, v14, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_6
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    if-ne v11, v4, :cond_9

    .line 422
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getRedPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    move-result-object v1

    goto :goto_7

    :cond_9
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getBlackPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    move-result-object v1

    :goto_7
    move-object v3, v1

    if-ne v11, v4, :cond_a

    .line 423
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getBlackPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    move-result-object v1

    goto :goto_8

    :cond_a
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getRedPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    move-result-object v1

    :goto_8
    move-object v12, v1

    .line 424
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getBest()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v13, 0x3

    const/4 v14, 0x4

    const/4 v15, 0x1

    if-lt v1, v14, :cond_b

    .line 425
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getBest()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->arrowPts(Ljava/lang/String;C)[F

    move-result-object v1

    aget v4, v1, v9

    aget v5, v1, v15

    aget v6, v1, v10

    aget v7, v1, v13

    .line 426
    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-static/range {v1 .. v7}, Lcom/feisha/chesshelper/core/MiniBoard;->access$drawArrow(Lcom/feisha/chesshelper/core/MiniBoard;Landroid/graphics/Canvas;Lcom/feisha/chesshelper/core/MiniBoard$Pen;FFFF)V

    .line 428
    :cond_b
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getPonder()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v1, v14, :cond_c

    .line 429
    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->getPonder()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v11}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->arrowPts(Ljava/lang/String;C)[F

    move-result-object v1

    aget v4, v1, v9

    aget v5, v1, v15

    aget v6, v1, v10

    aget v7, v1, v13

    .line 430
    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    move-object/from16 v2, p1

    move-object v3, v12

    invoke-static/range {v1 .. v7}, Lcom/feisha/chesshelper/core/MiniBoard;->access$drawArrow(Lcom/feisha/chesshelper/core/MiniBoard;Landroid/graphics/Canvas;Lcom/feisha/chesshelper/core/MiniBoard$Pen;FFFF)V

    .line 433
    :cond_c
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

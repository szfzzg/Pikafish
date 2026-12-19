.class public Lcom/pikafish/xiangqi/BoardView;
.super Landroid/view/View;
.source "BoardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pikafish/xiangqi/BoardView$Listener;
    }
.end annotation


# static fields
.field private static final FILES:Ljava/lang/String; = "abcdefghi"


# instance fields
.field private board:Lcom/pikafish/xiangqi/Board;

.field private cell:F

.field private lastMove:Lcom/pikafish/xiangqi/Board$Move;

.field private hintC1:I

.field private hintC2:I

.field private hintR1:I

.field private hintR2:I

.field private hintValid:Z

.field private left:F

.field private legalTargets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lcom/pikafish/xiangqi/BoardView$Listener;

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private selectedC:I

.field private selectedR:I

.field private top:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 41
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    .line 29
    new-instance p1, Lcom/pikafish/xiangqi/Board;

    invoke-direct {p1}, Lcom/pikafish/xiangqi/Board;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    const/4 p1, -0x1

    .line 31
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->selectedR:I

    .line 32
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->selectedC:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 36
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    .line 38
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    .line 42
    invoke-direct {p0}, Lcom/pikafish/xiangqi/BoardView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    .line 29
    new-instance p1, Lcom/pikafish/xiangqi/Board;

    invoke-direct {p1}, Lcom/pikafish/xiangqi/Board;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    const/4 p1, -0x1

    .line 31
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->selectedR:I

    .line 32
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->selectedC:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 36
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    .line 38
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    .line 47
    invoke-direct {p0}, Lcom/pikafish/xiangqi/BoardView;->init()V

    return-void
.end method

.method private drawBorder(Landroid/graphics/Canvas;)V
    .locals 10

    .line 113
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 114
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v1, -0x85b5dd

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 115
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 116
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v2

    iget v3, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v5

    iget v6, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v6, v4

    sub-float/2addr v5, v6

    const/16 v6, 0x8

    .line 117
    invoke-direct {p0, v6}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v7

    iget v8, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v8, v4

    add-float/2addr v7, v8

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v8

    iget v9, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v9, v4

    add-float/2addr v8, v9

    .line 116
    invoke-virtual {v0, v2, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 118
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 120
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v2, -0x4675a4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v4, 0x3c9374bc    # 0.018f

    mul-float/2addr v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v2

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v5, 0x3e19999a    # 0.15f

    mul-float/2addr v4, v5

    sub-float/2addr v2, v4

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v3

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 123
    invoke-direct {p0, v6}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v4

    iget v6, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v1

    iget v6, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v6, v5

    add-float/2addr v1, v6

    .line 122
    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 124
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawCheck(Landroid/graphics/Canvas;)V
    .locals 4

    .line 251
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->isInCheck()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/Board;->findKing(C)[I

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 258
    :cond_1
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 259
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 260
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v2, -0x18b3c4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v1, 0x1

    .line 261
    aget v1, v0, v1

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v1

    const/4 v2, 0x0

    aget v0, v0, v2

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v0

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawGrid(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    .line 145
    iget-object v1, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 146
    iget-object v1, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v2, -0x75a4cc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    iget-object v1, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v3, 0x3c83126f    # 0.016f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    const/16 v4, 0x8

    if-ge v2, v3, :cond_0

    .line 150
    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v6

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v7

    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v8

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v9

    iget-object v10, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_1
    const/4 v3, 0x5

    const/16 v5, 0x9

    if-ge v2, v5, :cond_3

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    goto :goto_2

    .line 156
    :cond_1
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v7

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v8

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v9

    const/4 v6, 0x4

    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v10

    iget-object v11, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 157
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v13

    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v14

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v15

    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v16

    iget-object v3, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v3

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 154
    :cond_2
    :goto_2
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v6

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v7

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v8

    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v9

    iget-object v10, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x3

    .line 160
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v7

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v8

    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v9

    const/4 v4, 0x2

    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v10

    iget-object v11, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 161
    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v13

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v14

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v15

    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v16

    iget-object v1, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v1

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 162
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v7

    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v8

    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v9

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v10

    iget-object v11, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 163
    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v13

    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v14

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v15

    invoke-direct {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v16

    iget-object v1, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v17, v1

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawLastMove(Landroid/graphics/Canvas;)V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    if-nez v0, :cond_0

    return-void

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 132
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v1, 0x55f2c14e

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v1

    .line 134
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    iget v1, v1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    iget v2, v2, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/pikafish/xiangqi/BoardView;->drawSquareHighlight(Landroid/graphics/Canvas;IIF)V

    .line 135
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    iget v1, v1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    iget v2, v2, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/pikafish/xiangqi/BoardView;->drawSquareHighlight(Landroid/graphics/Canvas;IIF)V

    return-void
.end method

.method private drawLegalTargets(Landroid/graphics/Canvas;)V
    .locals 7

    .line 275
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->legalTargets:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 278
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/pikafish/xiangqi/Board$Move;

    .line 279
    iget v2, v1, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v2

    iget v3, v1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v3

    .line 280
    iget-object v4, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v4, v4, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v5, v1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    aget-object v4, v4, v5

    iget v1, v1, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    aget-char v1, v4, v1

    const/16 v4, 0x2e

    const v5, -0xd174a9

    if-ne v1, v4, :cond_1

    .line 281
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 282
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 283
    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v4, 0x3de147ae    # 0.11f

    mul-float/2addr v1, v4

    iget-object v4, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 285
    :cond_1
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 286
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v6, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v6

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 287
    iget-object v1, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, v4

    iget-object v4, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private drawMarks(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 167
    filled-new-array {v1, v2}, [I

    move-result-object v3

    const/4 v4, 0x7

    filled-new-array {v1, v4}, [I

    move-result-object v5

    filled-new-array {v4, v2}, [I

    move-result-object v6

    filled-new-array {v4, v4}, [I

    move-result-object v7

    const/4 v4, 0x3

    const/4 v15, 0x0

    filled-new-array {v4, v15}, [I

    move-result-object v8

    filled-new-array {v4, v1}, [I

    move-result-object v9

    const/4 v10, 0x4

    filled-new-array {v4, v10}, [I

    move-result-object v11

    const/4 v12, 0x6

    filled-new-array {v4, v12}, [I

    move-result-object v13

    const/16 v14, 0x8

    filled-new-array {v4, v14}, [I

    move-result-object v16

    filled-new-array {v12, v15}, [I

    move-result-object v17

    filled-new-array {v12, v1}, [I

    move-result-object v1

    filled-new-array {v12, v10}, [I

    move-result-object v18

    filled-new-array {v12, v12}, [I

    move-result-object v19

    filled-new-array {v12, v14}, [I

    move-result-object v20

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v11

    move-object v10, v13

    move-object/from16 v11, v16

    move-object/from16 v12, v17

    move-object v13, v1

    move v1, v14

    move-object/from16 v14, v18

    move/from16 v17, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v20

    filled-new-array/range {v3 .. v16}, [[I

    move-result-object v3

    .line 172
    iget-object v4, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    iget-object v4, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v5, -0x5f8eb6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    iget-object v4, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v6, 0x3c656042    # 0.014f

    mul-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move/from16 v15, v17

    :goto_0
    const/16 v4, 0xe

    if-ge v15, v4, :cond_5

    .line 175
    aget-object v4, v3, v15

    .line 176
    aget v5, v4, v17

    aget v4, v4, v2

    .line 177
    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v6

    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v5

    const/4 v7, -0x1

    move v8, v7

    :goto_1
    if-gt v8, v2, :cond_4

    move v9, v7

    :goto_2
    if-gt v9, v2, :cond_3

    if-gez v8, :cond_0

    if-eqz v4, :cond_2

    :cond_0
    if-lez v8, :cond_1

    if-ne v4, v1, :cond_1

    goto :goto_3

    :cond_1
    int-to-float v10, v8

    const v11, 0x3dcccccd    # 0.1f

    mul-float v12, v10, v11

    .line 183
    iget v13, v0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float v14, v12, v13

    add-float v19, v6, v14

    int-to-float v14, v9

    mul-float/2addr v11, v14

    mul-float v16, v11, v13

    add-float v20, v5, v16

    const v16, 0x3e4ccccd    # 0.2f

    mul-float v10, v10, v16

    mul-float/2addr v10, v13

    add-float v21, v6, v10

    mul-float/2addr v13, v11

    add-float v22, v5, v13

    iget-object v10, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v18, p1

    move-object/from16 v23, v10

    invoke-virtual/range {v18 .. v23}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 185
    iget v10, v0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float v13, v12, v10

    add-float v19, v6, v13

    mul-float/2addr v11, v10

    add-float v20, v5, v11

    mul-float/2addr v12, v10

    add-float v21, v6, v12

    mul-float v14, v14, v16

    mul-float/2addr v14, v10

    add-float v22, v5, v14

    iget-object v10, v0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    move-object/from16 v23, v10

    invoke-virtual/range {v18 .. v23}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_2
    :goto_3
    add-int/lit8 v9, v9, 0x2

    goto :goto_2

    :cond_3
    add-int/lit8 v8, v8, 0x2

    goto :goto_1

    :cond_4
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private drawPieces(Landroid/graphics/Canvas;)V
    .locals 10

    .line 213
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_3

    move v3, v1

    :goto_1
    const/16 v4, 0x9

    if-ge v3, v4, :cond_2

    .line 216
    iget-object v4, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v4, v4, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v4, v4, v2

    aget-char v4, v4, v3

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_0

    goto/16 :goto_3

    .line 220
    :cond_0
    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v5

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v6

    .line 222
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 223
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v8, -0x273d66

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    iget v7, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v8, 0x3cf5c28f    # 0.03f

    mul-float/2addr v8, v7

    add-float/2addr v8, v5

    const v9, 0x3d23d70a    # 0.04f

    mul-float/2addr v7, v9

    add-float/2addr v7, v6

    iget-object v9, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v7, v0, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 226
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v8, -0x20c24

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 227
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 228
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v0, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 230
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 231
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v9, 0x3d0f5c29    # 0.035f

    mul-float/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 232
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v8, -0x6595c6

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 233
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v0, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 235
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v9, 0x3c9374bc    # 0.018f

    mul-float/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 236
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v8, -0x365f95

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v7, 0x3f570a3d    # 0.84f

    mul-float/2addr v7, v0

    .line 237
    iget-object v8, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 239
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 240
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-static {v4}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v8

    if-eqz v8, :cond_1

    const v8, -0x4ad2e1

    goto :goto_2

    :cond_1
    const v8, -0xe4e4e5

    :goto_2
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v9, 0x3f051eb8    # 0.52f

    mul-float/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 242
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 243
    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v7

    .line 244
    iget v8, v7, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v7, v7, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v8, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v8, v7

    sub-float/2addr v6, v8

    .line 245
    invoke-static {v4}, Lcom/pikafish/xiangqi/Board;->pieceName(C)C

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private drawRiverAndLabels(Landroid/graphics/Canvas;)V
    .locals 7

    .line 193
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 194
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v1, -0x6595c6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 195
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 196
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v0, 0x4

    .line 197
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v0

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    iget-object v3, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/4 v1, 0x2

    .line 198
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v1

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const-string v3, "\u695a  \u6cb3"

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v1, 0x6

    .line 199
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v1

    iget-object v2, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const-string v3, "\u6c49  \u754c"

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 201
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v1, -0x4675a4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 202
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x9

    if-ge v1, v2, :cond_0

    const-string v2, "abcdefghi"

    .line 204
    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    .line 205
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v3

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v4

    iget v5, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    .line 204
    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_1
    const/16 v2, 0xa

    if-ge v1, v2, :cond_1

    .line 208
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v3

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v4

    iget v5, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private drawSelection(Landroid/graphics/Canvas;)V
    .locals 4

    .line 265
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->selectedR:I

    if-gez v0, :cond_0

    return-void

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 269
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 270
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    const v1, -0x1981de

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 271
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->selectedC:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v0

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->selectedR:I

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v1

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v3, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSquareHighlight(Landroid/graphics/Canvas;IIF)V
    .locals 5

    .line 139
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    invoke-direct {p0, p3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v1

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    add-float/2addr v1, p4

    invoke-direct {p0, p2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v2

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    add-float/2addr v2, p4

    .line 140
    invoke-direct {p0, p3}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result p3

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    div-float/2addr v4, v3

    add-float/2addr p3, v4

    sub-float/2addr p3, p4

    invoke-direct {p0, p2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result p2

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    div-float/2addr v4, v3

    add-float/2addr p2, v4

    sub-float/2addr p2, p4

    .line 139
    invoke-virtual {v0, v1, v2, p3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 141
    iget-object p2, p0, Lcom/pikafish/xiangqi/BoardView;->rect:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private init()V
    .locals 3

    const-string v0, "\u4e2d\u56fd\u8c61\u68cb\u68cb\u76d8"

    .line 51
    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v0, p0, Lcom/pikafish/xiangqi/BoardView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private px(I)F
    .locals 2

    .line 90
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    int-to-float p1, p1

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private py(I)F
    .locals 2

    .line 94
    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    rsub-int/lit8 p1, p1, 0x9

    int-to-float p1, p1

    iget v1, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 99
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const v0, -0xc204a

    .line 100
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 101
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawBorder(Landroid/graphics/Canvas;)V

    .line 102
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawLastMove(Landroid/graphics/Canvas;)V

    .line 103
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawGrid(Landroid/graphics/Canvas;)V

    .line 104
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawMarks(Landroid/graphics/Canvas;)V

    .line 105
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawRiverAndLabels(Landroid/graphics/Canvas;)V

    .line 106
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawPieces(Landroid/graphics/Canvas;)V

    .line 107
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawCheck(Landroid/graphics/Canvas;)V

    .line 108
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawSelection(Landroid/graphics/Canvas;)V

    .line 109
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawLegalTargets(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawHint(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 71
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 72
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    if-nez p1, :cond_0

    const/16 v0, 0x438

    :cond_0
    int-to-float p1, v0

    const v1, 0x4124cccd    # 10.3f

    mul-float/2addr p1, v1

    const v1, 0x4114cccd    # 9.3f

    div-float/2addr p1, v1

    .line 75
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 76
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v1, v2, :cond_1

    .line 77
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 79
    :cond_1
    invoke-virtual {p0, v0, p1}, Lcom/pikafish/xiangqi/BoardView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    int-to-float p1, p1

    const p3, 0x4114cccd    # 9.3f

    div-float p3, p1, p3

    int-to-float p2, p2

    const p4, 0x4124cccd    # 10.3f

    div-float p4, p2, p4

    .line 84
    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iput p3, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/high16 p4, 0x41000000    # 8.0f

    mul-float/2addr p4, p3

    sub-float/2addr p1, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p1, p4

    .line 85
    iput p1, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    const/high16 p1, 0x41100000    # 9.0f

    mul-float/2addr p3, p1

    sub-float/2addr p2, p3

    div-float/2addr p2, p4

    .line 86
    iput p2, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 295
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 296
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->left:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 297
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/pikafish/xiangqi/BoardView;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0x9

    rsub-int/lit8 v2, v2, 0x9

    if-ltz v2, :cond_1

    if-gt v2, v3, :cond_1

    if-ltz v0, :cond_1

    const/16 v3, 0x8

    if-gt v0, v3, :cond_1

    .line 299
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 300
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v3

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v3, p0, Lcom/pikafish/xiangqi/BoardView;->cell:F

    mul-float/2addr v3, v5

    cmpg-float p1, p1, v3

    if-gez p1, :cond_1

    .line 301
    iget-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->listener:Lcom/pikafish/xiangqi/BoardView$Listener;

    if-eqz p1, :cond_0

    .line 302
    invoke-interface {p1, v2, v0}, Lcom/pikafish/xiangqi/BoardView$Listener;->onSquareTap(II)V

    .line 304
    :cond_0
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 313
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public setListener(Lcom/pikafish/xiangqi/BoardView$Listener;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->listener:Lcom/pikafish/xiangqi/BoardView$Listener;

    return-void
.end method

.method public setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/pikafish/xiangqi/Board;",
            "II",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ")V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/pikafish/xiangqi/BoardView;->board:Lcom/pikafish/xiangqi/Board;

    .line 62
    iput p2, p0, Lcom/pikafish/xiangqi/BoardView;->selectedR:I

    .line 63
    iput p3, p0, Lcom/pikafish/xiangqi/BoardView;->selectedC:I

    .line 64
    iput-object p4, p0, Lcom/pikafish/xiangqi/BoardView;->legalTargets:Ljava/util/List;

    .line 65
    iput-object p5, p0, Lcom/pikafish/xiangqi/BoardView;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintValid:Z

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    return-void
.end method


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

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v9

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintR1:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

    move-result v10

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintC2:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->px(I)F

    move-result v11

    iget v0, p0, Lcom/pikafish/xiangqi/BoardView;->hintR2:I

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/BoardView;->py(I)F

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

.class public final Lcom/feisha/chesshelper/vision/Calibrator;
.super Ljava/lang/Object;
.source "Calibrator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/vision/Calibrator$Result;,
        Lcom/feisha/chesshelper/vision/Calibrator$Geo;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyGeo(Lcom/feisha/chesshelper/vision/Calibrator$Geo;)V
    .locals 2

    .line 133
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    .line 134
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    .line 135
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    .line 136
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    .line 137
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    .line 138
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minDst:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    .line 139
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param1:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    .line 140
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param2:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    .line 141
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minRadius:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    .line 142
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxRadius:I

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    .line 143
    iget-wide v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->rscale:D

    sput-wide v0, Lcom/feisha/chesshelper/vision/BoardState;->RScale:D

    .line 144
    iget-wide v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarity:D

    sput-wide v0, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    .line 145
    invoke-static {}, Lcom/feisha/chesshelper/vision/BoardState;->rebuildGrid()V

    return-void
.end method

.method public static calibrate(Landroid/graphics/Bitmap;Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 149
    invoke-static {p0, p1, v0, v1}, Lcom/feisha/chesshelper/vision/Calibrator;->run(Landroid/graphics/Bitmap;Ljava/lang/String;ZZ)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object p0

    return-object p0
.end method

.method public static currentGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;
    .locals 3

    .line 115
    new-instance v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    invoke-direct {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Geo;-><init>()V

    .line 116
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    .line 117
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    .line 118
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    .line 119
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    .line 120
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    .line 121
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minDst:I

    .line 122
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param1:I

    .line 123
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param2:I

    .line 124
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minRadius:I

    .line 125
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    iput v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxRadius:I

    .line 126
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->RScale:D

    iput-wide v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->rscale:D

    .line 127
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    iput-wide v1, v0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarity:D

    return-object v0
.end method

.method public static detectOnly(Landroid/graphics/Bitmap;)Lcom/feisha/chesshelper/vision/Calibrator$Geo;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 100
    invoke-static {p0, v2, v0, v1}, Lcom/feisha/chesshelper/vision/Calibrator;->run(Landroid/graphics/Bitmap;Ljava/lang/String;ZZ)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object p0

    .line 101
    iget-boolean p0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok:Z

    if-nez p0, :cond_0

    return-object v2

    .line 105
    :cond_0
    invoke-static {}, Lcom/feisha/chesshelper/vision/Calibrator;->currentGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object p0

    .line 106
    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    if-lez v0, :cond_2

    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    iget v1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    if-le v0, v1, :cond_2

    iget v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    iget v1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    if-gt v0, v1, :cond_1

    goto :goto_0

    :cond_1
    return-object p0

    .line 107
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u68c0\u6d4b\u5230\u65e0\u6548\u51e0\u4f55\uff0c\u5ffd\u7565: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->encode()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\n"

    const-string v3, " "

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    return-object v2
.end method

.method private static imgSave(Ljava/lang/String;Lorg/opencv/core/Mat;Ljava/util/List;)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/opencv/core/Mat;",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/vision/Cv$Circle;",
            ">;)",
            "Lcom/feisha/chesshelper/vision/Calibrator$Result;"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 356
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v1, v2

    int-to-double v1, v1

    const-wide/high16 v3, 0x4020000000000000L    # 8.0

    div-double/2addr v1, v3

    .line 357
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v3, v4

    int-to-double v3, v3

    const-wide/high16 v5, 0x4022000000000000L    # 9.0

    div-double/2addr v3, v5

    const/16 v9, 0x9

    .line 358
    new-array v10, v9, [I

    const/16 v11, 0xa

    .line 359
    new-array v12, v11, [I

    .line 361
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    add-int/2addr v5, v6

    int-to-double v5, v5

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v13, 0x4

    aput v5, v10, v13

    int-to-double v5, v5

    sub-double/2addr v5, v1

    .line 362
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v14, 0x3

    aput v5, v10, v14

    .line 363
    aget v5, v10, v13

    int-to-double v5, v5

    add-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v15, 0x5

    aput v5, v10, v15

    .line 364
    aget v5, v10, v13

    int-to-double v5, v5

    mul-double v16, v1, v7

    sub-double v5, v5, v16

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v6, 0x2

    aput v5, v10, v6

    .line 365
    aget v5, v10, v13

    move-wide/from16 v18, v7

    move v8, v6

    int-to-double v6, v5

    add-double v6, v6, v16

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v6, 0x6

    aput v5, v10, v6

    .line 366
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    move/from16 v16, v6

    int-to-double v6, v5

    add-double/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    const/4 v6, 0x1

    aput v5, v10, v6

    .line 367
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    move/from16 v17, v6

    int-to-double v6, v5

    sub-double/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x7

    aput v1, v10, v2

    .line 368
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v5, 0x0

    aput v1, v10, v5

    .line 369
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v6, 0x8

    aput v1, v10, v6

    .line 371
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aput v1, v12, v5

    .line 372
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aput v1, v12, v9

    .line 373
    aget v1, v12, v5

    move-wide/from16 v20, v3

    move v4, v2

    int-to-double v2, v1

    add-double v2, v2, v20

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v17

    .line 374
    aget v1, v12, v9

    int-to-double v1, v1

    sub-double v1, v1, v20

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v6

    .line 375
    aget v1, v12, v5

    int-to-double v1, v1

    mul-double v22, v20, v18

    add-double v1, v1, v22

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v8

    .line 376
    aget v1, v12, v9

    int-to-double v1, v1

    sub-double v1, v1, v22

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v4

    .line 377
    aget v1, v12, v5

    int-to-double v1, v1

    const-wide/high16 v22, 0x4008000000000000L    # 3.0

    mul-double v22, v22, v20

    add-double v1, v1, v22

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v14

    .line 378
    aget v1, v12, v9

    int-to-double v1, v1

    sub-double v1, v1, v22

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v16

    .line 379
    aget v1, v12, v5

    int-to-double v1, v1

    const-wide/high16 v22, 0x4010000000000000L    # 4.0

    mul-double v20, v20, v22

    add-double v1, v1, v20

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v13

    .line 380
    aget v1, v12, v9

    int-to-double v1, v1

    sub-double v1, v1, v20

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v12, v15

    move v1, v5

    :goto_0
    if-ge v1, v9, :cond_0

    .line 383
    sget-object v2, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    aget v3, v10, v1

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v3, v7

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v3, v7

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v5

    :goto_1
    if-ge v1, v11, :cond_1

    .line 386
    sget-object v2, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    aget v3, v12, v1

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v3, v7

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v3, v7

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 389
    :cond_1
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_2

    move-object/from16 v1, p2

    .line 390
    invoke-static {v10, v12, v1}, Lcom/feisha/chesshelper/vision/Calibrator;->removeCircle([I[ILjava/util/List;)V

    goto :goto_2

    :cond_2
    move-object/from16 v1, p2

    .line 393
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v7, 0x1f

    if-eq v3, v2, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v3, v7, :cond_3

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u914d\u51c6\u5931\u8d25,\u68cb\u5b50\u6570\u4e0d\u5bf9\uff01"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 399
    :cond_3
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v2, v3

    sget-wide v21, Lcom/feisha/chesshelper/vision/BoardState;->RScale:D

    mul-double v2, v2, v21

    mul-double v18, v18, v2

    move/from16 v21, v5

    .line 400
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    .line 401
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v6, v6

    .line 402
    aget v7, v10, v13

    move/from16 v18, v14

    move/from16 v19, v15

    int-to-double v14, v7

    sub-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    long-to-int v7, v14

    .line 403
    aget v14, v12, v9

    int-to-double v14, v14

    sub-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 404
    invoke-static {v0, v7, v2, v4, v6}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v2

    .line 405
    const-string v3, "#282828"

    const/16 v7, 0x28

    const/4 v14, 0x0

    invoke-static {v2, v3, v7, v14}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v3

    .line 406
    const-string v7, "#c32828"

    const/16 v15, 0x3c

    invoke-static {v2, v7, v15, v14}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v7

    if-le v3, v7, :cond_4

    move/from16 v14, v17

    goto :goto_3

    :cond_4
    move/from16 v14, v21

    .line 408
    :goto_3
    invoke-virtual {v2}, Lorg/opencv/core/Mat;->release()V

    .line 410
    new-array v15, v9, [I

    .line 411
    new-array v2, v11, [I

    move/from16 v3, v21

    :goto_4
    if-ge v3, v9, :cond_6

    if-eqz v14, :cond_5

    rsub-int/lit8 v7, v3, 0x8

    .line 413
    aget v7, v10, v7

    goto :goto_5

    :cond_5
    aget v7, v10, v3

    :goto_5
    aput v7, v15, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_6
    move/from16 v3, v21

    :goto_6
    if-ge v3, v11, :cond_8

    if-eqz v14, :cond_7

    rsub-int/lit8 v7, v3, 0x9

    .line 416
    aget v7, v12, v7

    goto :goto_7

    :cond_7
    aget v7, v12, v3

    :goto_7
    aput v7, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 420
    :cond_8
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v3, v7

    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/2addr v7, v8

    add-int/2addr v3, v7

    .line 421
    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v24, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int v7, v7, v24

    sget v24, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v24, v24, 0x2

    add-int v7, v7, v24

    .line 422
    aget v24, v10, v21

    sget v25, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int v5, v24, v25

    aget v24, v12, v21

    sget v25, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int v8, v24, v25

    invoke-static {v0, v5, v8, v3, v7}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v3

    .line 423
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v7, p0

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/board.jpg"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/feisha/chesshelper/vision/Cv;->saveJpg(Lorg/opencv/core/Mat;Ljava/lang/String;)Z

    .line 424
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    .line 427
    aget v3, v15, v21

    move/from16 v24, v13

    move/from16 v25, v14

    int-to-double v13, v3

    aget v3, v2, v21

    move/from16 v26, v9

    move-object/from16 v27, v10

    int-to-double v9, v3

    move-object v3, v2

    const-string v2, "br1"

    move v8, v6

    move-object v1, v7

    move-wide v5, v9

    move/from16 v9, v17

    const/16 v22, 0x7

    move-object v10, v3

    move v7, v4

    move-wide v3, v13

    const/4 v13, 0x2

    const/16 v14, 0x8

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 428
    aget v0, v15, v9

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "bn1"

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 429
    aget v0, v15, v13

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "bb1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 430
    aget v0, v15, v18

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "ba1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 431
    aget v0, v15, v24

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "bk"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 432
    aget v0, v15, v19

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "ba2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 433
    aget v0, v15, v16

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "bb2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 434
    aget v0, v15, v22

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "bn2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 435
    aget v0, v15, v14

    int-to-double v3, v0

    aget v0, v10, v21

    int-to-double v5, v0

    const-string v2, "br2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 437
    aget v0, v15, v9

    int-to-double v3, v0

    aget v0, v10, v13

    int-to-double v5, v0

    const-string v2, "bc1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 438
    aget v0, v15, v22

    int-to-double v3, v0

    aget v0, v10, v13

    int-to-double v5, v0

    const-string v2, "bc2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 440
    aget v0, v15, v21

    int-to-double v3, v0

    aget v0, v10, v18

    int-to-double v5, v0

    const-string v2, "bp1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 441
    aget v0, v15, v13

    int-to-double v3, v0

    aget v0, v10, v18

    int-to-double v5, v0

    const-string v2, "bp2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 442
    aget v0, v15, v24

    int-to-double v3, v0

    aget v0, v10, v18

    int-to-double v5, v0

    const-string v2, "bp3"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 443
    aget v0, v15, v16

    int-to-double v3, v0

    aget v0, v10, v18

    int-to-double v5, v0

    const-string v2, "bp4"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 444
    aget v0, v15, v14

    int-to-double v3, v0

    aget v0, v10, v18

    int-to-double v5, v0

    const-string v2, "bp5"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 446
    aget v0, v15, v21

    int-to-double v3, v0

    aget v0, v10, v16

    int-to-double v5, v0

    const-string v2, "wp1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 447
    aget v0, v15, v13

    int-to-double v3, v0

    aget v0, v10, v16

    int-to-double v5, v0

    const-string v2, "wp2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 448
    aget v0, v15, v24

    int-to-double v3, v0

    aget v0, v10, v16

    int-to-double v5, v0

    const-string v2, "wp3"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 449
    aget v0, v15, v16

    int-to-double v3, v0

    aget v0, v10, v16

    int-to-double v5, v0

    const-string v2, "wp4"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 450
    aget v0, v15, v14

    int-to-double v3, v0

    aget v0, v10, v16

    int-to-double v5, v0

    const-string v2, "wp5"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 452
    aget v0, v15, v9

    int-to-double v3, v0

    aget v0, v10, v22

    int-to-double v5, v0

    const-string v2, "wc1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 453
    aget v0, v15, v22

    int-to-double v3, v0

    aget v0, v10, v22

    int-to-double v5, v0

    const-string v2, "wc2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 455
    aget v0, v15, v21

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wr1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 456
    aget v0, v15, v9

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wn1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 457
    aget v0, v15, v13

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wb1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 458
    aget v0, v15, v18

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wa1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 459
    aget v0, v15, v24

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wk"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 460
    aget v0, v15, v19

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wa2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 461
    aget v0, v15, v16

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wb2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 462
    aget v0, v15, v22

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wn2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 463
    aget v0, v15, v14

    int-to-double v3, v0

    aget v0, v10, v26

    int-to-double v5, v0

    const-string v2, "wr2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 466
    const-string v10, ""

    if-nez v25, :cond_9

    .line 467
    invoke-static {v10}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 470
    :cond_9
    new-array v0, v13, [I

    aput v26, v0, v9

    aput v11, v0, v21

    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, [[C

    .line 471
    const-string v0, "rnbakabnr/111111111/1c11111c1/p1p1p1p1p/111111111/111111111/P1P1P1P1P/1C11111C1/111111111/RNBAKABNR"

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move/from16 v5, v21

    :goto_8
    if-ge v5, v11, :cond_b

    move/from16 v1, v21

    move/from16 v2, v26

    :goto_9
    if-ge v1, v2, :cond_a

    .line 474
    aget-object v2, v15, v5

    aget-object v3, v0, v5

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    aput-char v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x9

    goto :goto_9

    :cond_a
    add-int/lit8 v5, v5, 0x1

    const/16 v26, 0x9

    goto :goto_8

    .line 478
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 479
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x31

    if-eqz v2, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/feisha/chesshelper/vision/Cv$Circle;

    .line 480
    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    move-object/from16 v17, v15

    int-to-double v14, v6

    sub-double/2addr v4, v14

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v14, v6

    add-double/2addr v4, v14

    new-array v6, v9, [D

    aput-wide v4, v6, v21

    .line 481
    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    int-to-double v14, v2

    sub-double/2addr v4, v14

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v14, v2

    add-double/2addr v4, v14

    new-array v2, v9, [D

    aput-wide v4, v2, v21

    const/4 v4, -0x1

    .line 482
    filled-new-array {v4}, [I

    move-result-object v30

    .line 483
    filled-new-array {v4}, [I

    move-result-object v31

    .line 484
    sget-object v32, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    sget-object v33, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    sget v34, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    move-object/from16 v29, v2

    move-object/from16 v28, v6

    invoke-static/range {v28 .. v34}, Lcom/feisha/chesshelper/chess/ChessUtil;->locatePt([D[D[I[I[I[II)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_b

    .line 488
    :cond_c
    aget v2, v30, v21

    if-ltz v2, :cond_f

    aget v4, v31, v21

    if-gez v4, :cond_d

    goto :goto_b

    .line 491
    :cond_d
    aget-object v2, v17, v2

    aget-char v5, v2, v4

    if-ne v5, v3, :cond_e

    .line 492
    aget-wide v2, v28, v21

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v4, v4

    sub-double/2addr v2, v4

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    int-to-double v4, v4

    add-double/2addr v2, v4

    aget-wide v4, v29, v21

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v14, v6

    sub-double/2addr v4, v14

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    int-to-double v14, v6

    add-double/2addr v4, v14

    new-array v6, v13, [D

    aput-wide v2, v6, v21

    aput-wide v4, v6, v9

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 495
    :cond_e
    aput-char v3, v2, v4

    :cond_f
    :goto_b
    move-object/from16 v15, v17

    const/16 v14, 0x8

    goto :goto_a

    :cond_10
    move-object/from16 v17, v15

    .line 499
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_2e

    move-object v2, v10

    move/from16 v1, v21

    move v5, v1

    :goto_c
    if-ge v5, v11, :cond_2a

    move/from16 v4, v21

    :goto_d
    const/16 v6, 0x9

    if-ge v4, v6, :cond_29

    .line 504
    aget-object v6, v17, v5

    aget-char v6, v6, v4

    if-ne v6, v3, :cond_11

    :goto_e
    move/from16 v15, v16

    move/from16 v14, v18

    move/from16 v6, v24

    goto/16 :goto_13

    .line 507
    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "w"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v6, v17, v5

    aget-char v6, v6, v4

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    .line 509
    const-string v6, "wp"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v12, "2"

    const-string v14, "1"

    if-eqz v6, :cond_17

    const/16 v6, 0x8

    if-ne v4, v6, :cond_12

    .line 510
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_e

    :cond_12
    move/from16 v6, v16

    if-ne v4, v6, :cond_13

    .line 511
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move/from16 v14, v18

    move/from16 v6, v24

    goto :goto_10

    :cond_13
    move/from16 v6, v24

    if-ne v4, v6, :cond_14

    .line 512
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "3"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_14
    if-ne v4, v13, :cond_15

    .line 513
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "4"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_15
    if-nez v4, :cond_16

    .line 514
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "5"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    .line 515
    :cond_16
    const-string v0, "\u914d\u51c6\u5931\u8d25,wp\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 516
    :cond_17
    const-string v6, "wc"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move/from16 v6, v22

    if-ne v4, v6, :cond_18

    .line 517
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_f
    move/from16 v14, v18

    const/4 v6, 0x4

    :goto_10
    const/4 v15, 0x6

    goto/16 :goto_13

    :cond_18
    if-ne v4, v9, :cond_19

    .line 518
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    .line 519
    :cond_19
    const-string v0, "\u914d\u51c6\u5931\u8d25,wc\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 520
    :cond_1a
    const-string v6, "wr"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d

    const/16 v6, 0x8

    if-ne v4, v6, :cond_1b

    .line 521
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_1b
    if-nez v4, :cond_1c

    .line 522
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    .line 523
    :cond_1c
    const-string v0, "\u914d\u51c6\u5931\u8d25,wr\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_1d
    const/16 v6, 0x8

    .line 524
    const-string v15, "wn"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_20

    const/4 v15, 0x7

    if-ne v4, v15, :cond_1e

    .line 525
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_1e
    if-ne v4, v9, :cond_1f

    .line 526
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_f

    .line 527
    :cond_1f
    const-string v0, "\u914d\u51c6\u5931\u8d25,wn\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 528
    :cond_20
    const-string v15, "wb"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_23

    const/4 v15, 0x6

    if-ne v4, v15, :cond_21

    .line 529
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_11
    move/from16 v14, v18

    :goto_12
    const/4 v6, 0x4

    goto :goto_13

    :cond_21
    if-ne v4, v13, :cond_22

    .line 530
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 531
    :cond_22
    const-string v0, "\u914d\u51c6\u5931\u8d25,wb\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_23
    const/4 v15, 0x6

    .line 532
    const-string v6, "wa"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_26

    move/from16 v6, v19

    if-ne v4, v6, :cond_24

    .line 533
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    :cond_24
    move/from16 v14, v18

    if-ne v4, v14, :cond_25

    .line 534
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    .line 535
    :cond_25
    const-string v0, "\u914d\u51c6\u5931\u8d25,wa\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_26
    move/from16 v14, v18

    .line 536
    const-string v6, "wk"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28

    const/4 v6, 0x4

    if-eq v4, v6, :cond_27

    .line 538
    const-string v0, "\u914d\u51c6\u5931\u8d25,wk\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_27
    :goto_13
    add-int/lit8 v4, v4, 0x1

    move/from16 v24, v6

    move/from16 v18, v14

    move/from16 v16, v15

    const/16 v19, 0x5

    const/16 v22, 0x7

    goto/16 :goto_d

    .line 541
    :cond_28
    const-string v0, "\u914d\u51c6\u5931\u8d25,w\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_29
    move/from16 v15, v16

    move/from16 v14, v18

    move/from16 v6, v24

    add-int/lit8 v5, v5, 0x1

    const/16 v19, 0x5

    const/16 v22, 0x7

    goto/16 :goto_c

    .line 546
    :cond_2a
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2b

    if-eqz v1, :cond_34

    .line 547
    :cond_2b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v9, :cond_2d

    if-eq v1, v9, :cond_2c

    goto :goto_14

    :cond_2c
    move/from16 v13, v21

    .line 550
    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    .line 551
    aget-wide v3, v0, v13

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v1, v3

    int-to-double v3, v1

    aget-wide v5, v0, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    int-to-double v5, v0

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    goto/16 :goto_19

    .line 548
    :cond_2d
    :goto_14
    const-string v0, "\u914d\u51c6\u5931\u8d25,\u9ed1\u68cb\u4e0d\u8981\u52a8\u5b50\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_2e
    move/from16 v13, v21

    .line 553
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_35

    move v5, v13

    move v14, v5

    :goto_15
    if-ge v14, v11, :cond_33

    move v15, v13

    const/16 v0, 0x9

    :goto_16
    if-ge v15, v0, :cond_32

    .line 557
    aget-object v1, v17, v14

    aget-char v1, v1, v15

    if-ne v1, v3, :cond_2f

    move/from16 v26, v0

    move/from16 v18, v3

    const/16 v22, 0x7

    goto :goto_18

    :cond_2f
    add-int/lit8 v16, v5, 0x1

    const/4 v4, 0x7

    if-ne v15, v4, :cond_30

    .line 562
    aget v1, v27, v4

    int-to-double v1, v1

    aget v4, v12, v0

    int-to-double v5, v4

    move-wide/from16 v35, v1

    move v1, v3

    move-wide/from16 v3, v35

    const-string v2, "wc1"

    move/from16 v26, v0

    move/from16 v18, v1

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    .line 563
    aget v0, v27, v9

    int-to-double v3, v0

    aget v0, v12, v26

    int-to-double v5, v0

    const-string v2, "bn1"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    const/16 v22, 0x7

    goto :goto_17

    :cond_30
    move/from16 v26, v0

    move/from16 v18, v3

    if-ne v15, v9, :cond_31

    .line 565
    aget v0, v27, v9

    int-to-double v3, v0

    aget v0, v12, v26

    int-to-double v5, v0

    const-string v2, "wc2"

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    const/16 v22, 0x7

    .line 566
    aget v0, v27, v22

    int-to-double v3, v0

    aget v0, v12, v26

    int-to-double v5, v0

    const-string v2, "bn2"

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/feisha/chesshelper/vision/Calibrator;->saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V

    :goto_17
    move/from16 v5, v16

    :goto_18
    add-int/lit8 v15, v15, 0x1

    move/from16 v3, v18

    move/from16 v0, v26

    goto :goto_16

    .line 568
    :cond_31
    const-string v0, "\u914d\u51c6\u5931\u8d25,\u4f60\u5077\u5b50\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_32
    move/from16 v26, v0

    move/from16 v18, v3

    const/16 v22, 0x7

    add-int/lit8 v14, v14, 0x1

    goto :goto_15

    :cond_33
    if-eq v5, v9, :cond_34

    .line 573
    const-string v0, "\u914d\u51c6\u5931\u8d25,\u9ed1\u68cb\u52a8\u4e24\u5b50\uff01"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 579
    :cond_34
    :goto_19
    invoke-static {v10}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 576
    :cond_35
    const-string v0, "\u914d\u51c6\u5931\u8d25,\u51fa\u9b3c\u4e86"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0
.end method

.method private static removeCircle([I[ILjava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[I",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/vision/Cv$Circle;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 593
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 594
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/feisha/chesshelper/vision/Cv$Circle;

    .line 597
    array-length v3, p0

    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move v6, v0

    move-wide v7, v4

    :goto_1
    if-ge v6, v3, :cond_1

    aget v9, p0, v6

    int-to-double v9, v9

    .line 598
    iget-wide v11, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    sub-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpg-double v11, v9, v7

    if-gez v11, :cond_0

    move-wide v7, v9

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 601
    :cond_1
    array-length v3, p1

    move v6, v0

    :goto_2
    if-ge v6, v3, :cond_3

    aget v9, p1, v6

    int-to-double v9, v9

    .line 602
    iget-wide v11, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    sub-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpg-double v11, v9, v4

    if-gez v11, :cond_2

    move-wide v4, v9

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 605
    :cond_3
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v9, v3

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    div-double/2addr v9, v11

    cmpl-double v3, v7, v9

    const-string v6, "-"

    if-gtz v3, :cond_6

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v7, v3

    div-double/2addr v7, v11

    cmpl-double v3, v4, v7

    if-lez v3, :cond_4

    goto :goto_3

    .line 609
    :cond_4
    iget-wide v3, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    int-to-double v7, v5

    cmpg-double v3, v3, v7

    if-ltz v3, :cond_5

    iget-wide v3, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    int-to-double v7, v5

    cmpl-double v3, v3, v7

    if-lez v3, :cond_7

    .line 610
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u53bb\u9664R\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 611
    invoke-interface {p2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_4

    .line 606
    :cond_6
    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u53bb\u9664D\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v2, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 607
    invoke-interface {p2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_4
    add-int/lit8 v1, v1, -0x1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method private static run(Landroid/graphics/Bitmap;Ljava/lang/String;ZZ)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 36

    .line 153
    invoke-static/range {p0 .. p0}, Lcom/feisha/chesshelper/vision/Cv;->toMat(Landroid/graphics/Bitmap;)Lorg/opencv/core/Mat;

    move-result-object v0

    const/4 v1, 0x3

    .line 155
    invoke-static {v0, v1}, Lcom/feisha/chesshelper/vision/Cv;->medianBlur(Lorg/opencv/core/Mat;I)Lorg/opencv/core/Mat;

    move-result-object v1

    .line 156
    invoke-static {v1}, Lcom/feisha/chesshelper/vision/Cv;->grayscale(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v2

    .line 157
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    .line 159
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    .line 160
    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->HEIGHT:I

    .line 161
    sget-wide v7, Lcom/feisha/chesshelper/vision/BoardState;->dp:D

    int-to-float v1, v5

    const/high16 v3, 0x41400000    # 12.0f

    div-float v3, v1, v3

    .line 163
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-double v9, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    int-to-double v11, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    int-to-double v13, v3

    const/high16 v3, 0x41c00000    # 24.0f

    div-float v3, v1, v3

    .line 166
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v15

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v1, v3

    .line 167
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v16

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 161
    invoke-static/range {v2 .. v16}, Lcom/feisha/chesshelper/vision/Cv;->findCircles(Lorg/opencv/core/Mat;IIIIDDDDII)Ljava/util/List;

    move-result-object v1

    .line 168
    invoke-virtual {v2}, Lorg/opencv/core/Mat;->release()V

    if-eqz v1, :cond_27

    .line 170
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-gt v2, v3, :cond_0

    goto/16 :goto_15

    :cond_0
    if-eqz p3, :cond_1

    const/4 v4, 0x6

    goto :goto_0

    :cond_1
    const/16 v4, 0x1f

    .line 176
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v7, v4, :cond_2

    .line 177
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u914d\u51c6\u5931\u8d25,\u68cb\u5b50\u4e0d\u591f\uff01"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 181
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v4, v3

    .line 182
    new-array v7, v4, [D

    .line 183
    new-array v8, v4, [D

    .line 184
    new-array v9, v4, [D

    .line 185
    new-array v10, v4, [I

    .line 186
    new-array v11, v4, [I

    .line 187
    new-array v4, v4, [I

    .line 190
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v2, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-wide/16 v17, 0x0

    const/16 v19, 0x1

    if-eqz v16, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move/from16 v20, v3

    move-object/from16 v3, v16

    check-cast v3, Lcom/feisha/chesshelper/vision/Cv$Circle;

    move/from16 v21, v14

    .line 191
    iget-wide v13, v3, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    iget-wide v7, v3, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    move-object/from16 v24, v4

    iget-wide v3, v3, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    const-wide/high16 v25, 0x4008000000000000L    # 3.0

    move-wide/from16 v27, v3

    div-double v3, v27, v25

    const-wide/high16 v25, 0x4024000000000000L    # 10.0

    move-wide/from16 v29, v7

    div-double v7, v27, v25

    move/from16 v25, v21

    move-object/from16 v21, v9

    move/from16 v9, v25

    move-object/from16 v25, v1

    const/4 v1, 0x0

    :goto_2
    if-gt v1, v9, :cond_5

    move/from16 v26, v1

    .line 198
    aget v1, v10, v26

    if-eqz v1, :cond_3

    aget-wide v31, v22, v26

    move-object/from16 v33, v10

    move-object/from16 v34, v11

    int-to-double v10, v1

    div-double v31, v31, v10

    sub-double v10, v13, v31

    goto :goto_3

    :cond_3
    move-object/from16 v33, v10

    move-object/from16 v34, v11

    move-wide/from16 v10, v17

    :goto_3
    cmpg-double v31, v10, v3

    if-gez v31, :cond_4

    move-wide/from16 v31, v10

    neg-double v10, v3

    cmpl-double v10, v31, v10

    if-lez v10, :cond_4

    add-int/lit8 v1, v1, 0x1

    .line 209
    aput v1, v33, v26

    .line 210
    aget-wide v10, v22, v26

    add-double/2addr v10, v13

    aput-wide v10, v22, v26

    move v14, v9

    goto :goto_4

    :cond_4
    add-int/lit8 v1, v26, 0x1

    move-object/from16 v10, v33

    move-object/from16 v11, v34

    goto :goto_2

    :cond_5
    move-object/from16 v33, v10

    move-object/from16 v34, v11

    add-int/lit8 v1, v9, 0x1

    .line 206
    aput-wide v13, v22, v1

    .line 207
    aput v19, v33, v1

    move v14, v1

    :goto_4
    const/4 v1, 0x0

    :goto_5
    if-gt v1, v15, :cond_8

    .line 215
    aget v9, v34, v1

    if-eqz v9, :cond_6

    aget-wide v10, v23, v1

    move-wide/from16 v31, v10

    int-to-double v10, v9

    div-double v10, v31, v10

    sub-double v10, v29, v10

    goto :goto_6

    :cond_6
    move-wide/from16 v10, v17

    :goto_6
    cmpg-double v13, v10, v3

    if-gez v13, :cond_7

    move v13, v9

    move-wide/from16 v31, v10

    neg-double v9, v3

    cmpl-double v9, v31, v9

    if-lez v9, :cond_7

    add-int/lit8 v9, v13, 0x1

    .line 226
    aput v9, v34, v1

    .line 227
    aget-wide v3, v23, v1

    add-double v3, v3, v29

    aput-wide v3, v23, v1

    goto :goto_7

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_8
    add-int/lit8 v15, v15, 0x1

    .line 223
    aput-wide v29, v23, v15

    .line 224
    aput v19, v34, v15

    :goto_7
    const/4 v1, 0x0

    :goto_8
    if-gt v1, v2, :cond_b

    .line 232
    aget v3, v24, v1

    if-eqz v3, :cond_9

    aget-wide v9, v21, v1

    move-wide/from16 v29, v9

    int-to-double v9, v3

    div-double v9, v29, v9

    sub-double v9, v27, v9

    goto :goto_9

    :cond_9
    move-wide/from16 v9, v17

    :goto_9
    cmpg-double v4, v9, v7

    if-gez v4, :cond_a

    move v11, v3

    neg-double v3, v7

    cmpl-double v3, v9, v3

    if-lez v3, :cond_a

    add-int/lit8 v3, v11, 0x1

    .line 243
    aput v3, v24, v1

    .line 244
    aget-wide v3, v21, v1

    add-double v3, v3, v27

    aput-wide v3, v21, v1

    goto :goto_a

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_b
    add-int/lit8 v2, v2, 0x1

    .line 240
    aput-wide v27, v21, v2

    .line 241
    aput v19, v24, v2

    :goto_a
    move/from16 v3, v20

    move-object/from16 v9, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v4, v24

    move-object/from16 v1, v25

    move-object/from16 v10, v33

    move-object/from16 v11, v34

    goto/16 :goto_1

    :cond_c
    move-object/from16 v25, v1

    move/from16 v20, v3

    move-object/from16 v24, v4

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-object/from16 v21, v9

    move-object/from16 v33, v10

    move-object/from16 v34, v11

    move v9, v14

    int-to-double v3, v5

    int-to-double v6, v6

    move-wide v10, v3

    move-wide/from16 v12, v17

    const/4 v1, 0x0

    :goto_b
    const/4 v8, 0x4

    if-gt v1, v9, :cond_10

    .line 250
    aget v14, v33, v1

    if-lt v14, v8, :cond_e

    .line 251
    aget-wide v26, v22, v1

    move-wide/from16 v28, v3

    int-to-double v3, v14

    div-double v26, v26, v3

    cmpg-double v3, v26, v10

    if-gez v3, :cond_d

    move-wide/from16 v10, v26

    :cond_d
    cmpl-double v3, v26, v12

    if-lez v3, :cond_f

    move-wide/from16 v12, v26

    goto :goto_c

    :cond_e
    move-wide/from16 v28, v3

    :cond_f
    :goto_c
    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v3, v28

    goto :goto_b

    :cond_10
    move-wide/from16 v28, v3

    move-wide/from16 v3, v17

    const/4 v1, 0x0

    :goto_d
    const/16 v9, 0x8

    if-gt v1, v15, :cond_13

    .line 257
    aget v14, v34, v1

    if-lt v14, v9, :cond_12

    .line 258
    aget-wide v26, v23, v1

    int-to-double v8, v14

    div-double v26, v26, v8

    cmpg-double v8, v26, v6

    if-gez v8, :cond_11

    move-wide/from16 v6, v26

    :cond_11
    cmpl-double v8, v26, v3

    if-lez v8, :cond_12

    move-wide/from16 v3, v26

    :cond_12
    add-int/lit8 v1, v1, 0x1

    const/4 v8, 0x4

    goto :goto_d

    :cond_13
    const-wide v14, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move-wide/from16 v26, v17

    move-wide/from16 v30, v26

    move-wide/from16 v32, v30

    const/4 v1, 0x0

    :goto_e
    if-gt v1, v2, :cond_17

    .line 267
    aget v8, v24, v1

    const/4 v9, 0x4

    move-wide/from16 v22, v10

    if-lt v8, v9, :cond_15

    int-to-double v9, v8

    add-double v26, v26, v9

    .line 269
    aget-wide v9, v21, v1

    add-double v30, v30, v9

    move-wide/from16 v34, v12

    int-to-double v11, v8

    div-double/2addr v9, v11

    cmpg-double v8, v9, v14

    if-gez v8, :cond_14

    move-wide v14, v9

    :cond_14
    cmpl-double v8, v9, v32

    if-lez v8, :cond_16

    move-wide/from16 v32, v9

    goto :goto_f

    :cond_15
    move-wide/from16 v34, v12

    :cond_16
    :goto_f
    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v10, v22

    move-wide/from16 v12, v34

    const/16 v9, 0x8

    goto :goto_e

    :cond_17
    move-wide/from16 v22, v10

    move-wide/from16 v34, v12

    cmpl-double v1, v26, v17

    .line 275
    const-string v2, "\u914d\u51c6\u5931\u8d25,\u68cb\u5b50\u672a\u5e03\u5f00\uff01"

    if-eqz v1, :cond_26

    cmpg-double v1, v34, v17

    if-lez v1, :cond_26

    cmpg-double v1, v3, v17

    if-gtz v1, :cond_18

    goto/16 :goto_14

    :cond_18
    div-double v30, v30, v26

    .line 281
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v1, v8

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    .line 282
    invoke-static/range {v34 .. v35}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v1, v8

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    .line 283
    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v1, v6

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    .line 284
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v1, v3

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    .line 285
    invoke-static/range {v30 .. v31}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v1, v3

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    .line 289
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 290
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-wide/from16 v6, v17

    :cond_19
    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/feisha/chesshelper/vision/Cv$Circle;

    .line 291
    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v11, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v10, v11

    int-to-double v10, v10

    cmpg-double v8, v8, v10

    if-gez v8, :cond_19

    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sget v11, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v10, v11

    int-to-double v10, v10

    cmpl-double v8, v8, v10

    if-lez v8, :cond_19

    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v11, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v10, v11

    int-to-double v10, v10

    cmpg-double v8, v8, v10

    if-gez v8, :cond_19

    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sget v11, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v10, v11

    int-to-double v10, v10

    cmpl-double v8, v8, v10

    if-lez v8, :cond_19

    .line 293
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    cmpg-double v8, v17, v8

    if-gez v8, :cond_1a

    .line 295
    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    move-wide/from16 v17, v8

    .line 297
    :cond_1a
    iget-wide v8, v4, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    add-double/2addr v6, v8

    goto :goto_10

    .line 301
    :cond_1b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x20

    const-wide/high16 v8, 0x4032000000000000L    # 18.0

    if-ne v3, v4, :cond_1c

    div-double v3, v28, v8

    cmpg-double v3, v17, v3

    if-gtz v3, :cond_1c

    .line 302
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    int-to-double v3, v3

    div-double/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    sput v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    .line 305
    :cond_1c
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v3, v4

    if-le v3, v5, :cond_1d

    .line 306
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v5, v3

    sput v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    .line 308
    :cond_1d
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v3, v4

    if-gez v3, :cond_1e

    .line 309
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sput v3, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    .line 312
    :cond_1e
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v3, v4

    int-to-double v3, v3

    const-wide/high16 v5, 0x4030000000000000L    # 16.0

    div-double/2addr v3, v5

    .line 313
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v5, v6

    int-to-double v5, v5

    div-double/2addr v5, v8

    .line 314
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    double-to-int v7, v7

    add-int/lit8 v7, v7, -0x1

    int-to-double v7, v7

    .line 316
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 317
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    long-to-double v3, v3

    .line 319
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v5, v5

    cmpl-double v5, v5, v7

    if-lez v5, :cond_1f

    double-to-int v5, v7

    .line 320
    sput v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    :cond_1f
    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v14, v5

    double-to-int v5, v14

    .line 323
    sput v5, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    const-wide v5, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v3, v5

    double-to-int v3, v3

    add-int/lit8 v3, v3, 0x1

    .line 324
    sput v3, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    .line 325
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    mul-int/lit8 v3, v3, 0x2

    sput v3, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    if-eqz p3, :cond_20

    const/16 v16, 0x6

    goto :goto_11

    :cond_20
    const/16 v16, 0x8

    .line 328
    :goto_11
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int v3, v3, v16

    if-eqz p3, :cond_21

    const/4 v4, 0x7

    goto :goto_12

    :cond_21
    const/16 v4, 0x9

    .line 329
    :goto_12
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/2addr v4, v5

    .line 330
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v5, v6

    if-lt v5, v3, :cond_25

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v3, v5

    if-ge v3, v4, :cond_22

    goto :goto_13

    .line 336
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6700\u5c0fX:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u6700\u5927X:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u6700\u5c0fY:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u6700\u5927Y:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u5706\u534a\u5f84:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    if-nez p2, :cond_23

    .line 341
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 342
    const-string v0, "\u68c0\u6d4b\u6210\u529f"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    :cond_23
    move-object/from16 v2, p1

    .line 345
    invoke-static {v2, v0, v1}, Lcom/feisha/chesshelper/vision/Calibrator;->imgSave(Ljava/lang/String;Lorg/opencv/core/Mat;Ljava/util/List;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v1

    .line 346
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 347
    iget-boolean v0, v1, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok:Z

    if-nez v0, :cond_24

    return-object v1

    .line 350
    :cond_24
    const-string v0, "\u914d\u51c6\u6210\u529f"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 332
    :cond_25
    :goto_13
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 276
    :cond_26
    :goto_14
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 277
    invoke-static {v2}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0

    .line 171
    :cond_27
    :goto_15
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    .line 172
    const-string v0, "\u672a\u89c1\u68cb\u76d8 \u7ed3\u675f"

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Calibrator$Result;->toast(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0

    return-object v0
.end method

.method private static saveTpl(Lorg/opencv/core/Mat;Ljava/lang/String;Ljava/lang/String;DDII)V
    .locals 4

    .line 583
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v0, v0

    sget-wide v2, Lcom/feisha/chesshelper/vision/BoardState;->RScale:D

    mul-double/2addr v0, v2

    sub-double/2addr p3, v0

    .line 584
    invoke-static {p3, p4}, Ljava/lang/Math;->round(D)J

    move-result-wide p3

    long-to-int p3, p3

    sub-double/2addr p5, v0

    invoke-static {p5, p6}, Ljava/lang/Math;->round(D)J

    move-result-wide p4

    long-to-int p4, p4

    invoke-static {p0, p3, p4, p7, p8}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 585
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->empty()Z

    move-result p3

    if-nez p3, :cond_0

    .line 586
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "/"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".jpg"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/feisha/chesshelper/vision/Cv;->saveJpg(Lorg/opencv/core/Mat;Ljava/lang/String;)Z

    .line 588
    :cond_0
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->release()V

    return-void
.end method

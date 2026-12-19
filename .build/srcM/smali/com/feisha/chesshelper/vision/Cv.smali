.class public final Lcom/feisha/chesshelper/vision/Cv;
.super Ljava/lang/Object;
.source "Cv.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/vision/Cv$Circle;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bgrFromFile(Ljava/lang/String;)Lorg/opencv/core/Mat;
    .locals 1

    const/4 v0, 0x1

    .line 213
    invoke-static {p0, v0}, Lorg/opencv/imgcodecs/Imgcodecs;->imread(Ljava/lang/String;I)Lorg/opencv/core/Mat;

    move-result-object p0

    if-nez p0, :cond_0

    .line 214
    new-instance p0, Lorg/opencv/core/Mat;

    invoke-direct {p0}, Lorg/opencv/core/Mat;-><init>()V

    :cond_0
    return-object p0
.end method

.method public static clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;
    .locals 3

    const/4 v0, 0x0

    .line 72
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 73
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 74
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v2

    add-int/2addr p1, p3

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 75
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result p3

    add-int/2addr p2, p4

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-le p1, v1, :cond_1

    if-gt p2, v0, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    new-instance p3, Lorg/opencv/core/Mat;

    new-instance p4, Lorg/opencv/core/Rect;

    sub-int/2addr p1, v1

    sub-int/2addr p2, v0

    invoke-direct {p4, v1, v0, p1, p2}, Lorg/opencv/core/Rect;-><init>(IIII)V

    invoke-direct {p3, p0, p4}, Lorg/opencv/core/Mat;-><init>(Lorg/opencv/core/Mat;Lorg/opencv/core/Rect;)V

    invoke-virtual {p3}, Lorg/opencv/core/Mat;->clone()Lorg/opencv/core/Mat;

    move-result-object p0

    return-object p0

    .line 77
    :cond_1
    :goto_0
    new-instance p0, Lorg/opencv/core/Mat;

    invoke-direct {p0}, Lorg/opencv/core/Mat;-><init>()V

    return-object p0
.end method

.method public static countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I
    .locals 6

    .line 195
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    .line 196
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    .line 197
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    move-object v0, p0

    move v4, p2

    move-object v5, p3

    .line 196
    invoke-static/range {v0 .. v5}, Lcom/feisha/chesshelper/vision/Cv;->countColorPoints(Lorg/opencv/core/Mat;IIIILorg/opencv/core/Rect;)I

    move-result p0

    return p0
.end method

.method public static countColorPoints(Lorg/opencv/core/Mat;IIIILorg/opencv/core/Rect;)I
    .locals 13

    move/from16 v0, p4

    move-object/from16 v1, p5

    const/4 v2, 0x0

    if-eqz p0, :cond_9

    .line 162
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->empty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_6

    :cond_0
    if-nez v1, :cond_1

    move v3, v2

    goto :goto_0

    .line 165
    :cond_1
    iget v3, v1, Lorg/opencv/core/Rect;->x:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_0
    if-nez v1, :cond_2

    move v4, v2

    goto :goto_1

    .line 166
    :cond_2
    iget v4, v1, Lorg/opencv/core/Rect;->y:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_1
    if-nez v1, :cond_3

    .line 167
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v5

    goto :goto_2

    :cond_3
    iget v5, v1, Lorg/opencv/core/Rect;->width:I

    :goto_2
    if-nez v1, :cond_4

    .line 168
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v1

    goto :goto_3

    :cond_4
    iget v1, v1, Lorg/opencv/core/Rect;->height:I

    .line 169
    :goto_3
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v6

    add-int/2addr v5, v3

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 170
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v6

    add-int/2addr v1, v4

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-le v5, v3, :cond_9

    if-gt v1, v4, :cond_5

    goto :goto_6

    .line 174
    :cond_5
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->channels()I

    move-result v6

    .line 175
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v7

    mul-int/2addr v7, v6

    new-array v7, v7, [B

    move v8, v2

    :goto_4
    if-ge v4, v1, :cond_8

    .line 178
    invoke-virtual {p0, v4, v2, v7}, Lorg/opencv/core/Mat;->get(II[B)I

    move v9, v3

    :goto_5
    if-ge v9, v5, :cond_7

    mul-int v10, v9, v6

    .line 181
    aget-byte v11, v7, v10

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v10, 0x1

    .line 182
    aget-byte v12, v7, v12

    and-int/lit16 v12, v12, 0xff

    add-int/lit8 v10, v10, 0x2

    .line 183
    aget-byte v10, v7, v10

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v11, p1

    .line 184
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    if-gt v11, v0, :cond_6

    sub-int/2addr v12, p2

    .line 185
    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v11

    if-gt v11, v0, :cond_6

    sub-int v10, v10, p3

    .line 186
    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-gt v10, v0, :cond_6

    add-int/lit8 v8, v8, 0x1

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_8
    return v8

    :cond_9
    :goto_6
    return v2
.end method

.method public static findCircles(Lorg/opencv/core/Mat;IIIIDDDDII)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/opencv/core/Mat;",
            "IIIIDDDDII)",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/vision/Cv$Circle;",
            ">;"
        }
    .end annotation

    move/from16 v0, p1

    move/from16 v1, p2

    .line 98
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 99
    invoke-virtual/range {p0 .. p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 100
    invoke-virtual/range {p0 .. p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int v0, v0, p3

    .line 101
    invoke-virtual/range {p0 .. p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int v1, v1, p4

    .line 102
    invoke-virtual/range {p0 .. p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int/2addr v0, v3

    const/16 v6, 0x10

    if-lt v0, v6, :cond_4

    sub-int/2addr v1, v5

    if-ge v1, v6, :cond_0

    goto/16 :goto_2

    .line 106
    :cond_0
    new-instance v7, Lorg/opencv/core/Mat;

    new-instance v6, Lorg/opencv/core/Rect;

    invoke-direct {v6, v3, v5, v0, v1}, Lorg/opencv/core/Rect;-><init>(IIII)V

    move-object/from16 v0, p0

    invoke-direct {v7, v0, v6}, Lorg/opencv/core/Mat;-><init>(Lorg/opencv/core/Mat;Lorg/opencv/core/Rect;)V

    .line 107
    new-instance v8, Lorg/opencv/core/Mat;

    invoke-direct {v8}, Lorg/opencv/core/Mat;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v5, p7

    .line 110
    :try_start_0
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    move-wide/from16 v5, p9

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v14

    move-wide/from16 v5, p11

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v16

    move/from16 v0, p13

    .line 111
    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v18

    move/from16 v0, p14

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v19

    const/4 v9, 0x3

    move-wide/from16 v10, p5

    .line 109
    invoke-static/range {v7 .. v19}, Lorg/opencv/imgproc/Imgproc;->HoughCircles(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IDDDDII)V

    move v0, v4

    .line 112
    :goto_0
    invoke-virtual {v8}, Lorg/opencv/core/Mat;->cols()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 113
    invoke-virtual {v8, v4, v0}, Lorg/opencv/core/Mat;->get(II)[D

    move-result-object v1

    if-eqz v1, :cond_2

    .line 114
    array-length v3, v1

    const/4 v5, 0x3

    if-ge v3, v5, :cond_1

    goto :goto_1

    .line 119
    :cond_1
    new-instance v3, Lcom/feisha/chesshelper/vision/Cv$Circle;

    aget-wide v5, v1, v4

    const/4 v7, 0x1

    aget-wide v9, v1, v7

    const/4 v7, 0x2

    aget-wide v11, v1, v7

    move-object/from16 p0, v3

    move-wide/from16 p1, v5

    move-wide/from16 p3, v9

    move-wide/from16 p5, v11

    invoke-direct/range {p0 .. p6}, Lcom/feisha/chesshelper/vision/Cv$Circle;-><init>(DDD)V

    move-object/from16 v1, p0

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 124
    :cond_3
    invoke-virtual {v8}, Lorg/opencv/core/Mat;->release()V

    return-object v2

    :catchall_0
    move-exception v0

    .line 122
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HoughCircles \u5f02\u5e38: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 124
    invoke-virtual {v8}, Lorg/opencv/core/Mat;->release()V

    return-object v2

    :catchall_1
    move-exception v0

    invoke-virtual {v8}, Lorg/opencv/core/Mat;->release()V

    .line 125
    throw v0

    :cond_4
    :goto_2
    return-object v2
.end method

.method public static grayscale(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;
    .locals 2

    .line 59
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    const/16 v1, 0xb

    .line 60
    invoke-static {p0, v0, v1}, Lorg/opencv/imgproc/Imgproc;->cvtColor(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V

    return-object v0
.end method

.method public static matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D
    .locals 6

    const-string v0, "matchTemplate \u5f02\u5e38: "

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    .line 136
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->empty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p1}, Lorg/opencv/core/Mat;->empty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p1}, Lorg/opencv/core/Mat;->cols()I

    move-result v3

    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v4

    if-gt v3, v4, :cond_3

    invoke-virtual {p1}, Lorg/opencv/core/Mat;->rows()I

    move-result v3

    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v4

    if-le v3, v4, :cond_1

    goto :goto_0

    .line 142
    :cond_1
    new-instance v3, Lorg/opencv/core/Mat;

    invoke-direct {v3}, Lorg/opencv/core/Mat;-><init>()V

    const/4 v4, 0x5

    .line 144
    :try_start_0
    invoke-static {p0, p1, v3, v4}, Lorg/opencv/imgproc/Imgproc;->matchTemplate(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V

    .line 145
    invoke-static {v3}, Lorg/opencv/core/Core;->minMaxLoc(Lorg/opencv/core/Mat;)Lorg/opencv/core/Core$MinMaxLocResult;

    move-result-object p0

    .line 146
    iget-wide v4, p0, Lorg/opencv/core/Core$MinMaxLocResult;->maxVal:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpg-double p1, v4, p2

    if-gez p1, :cond_2

    .line 154
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    return-wide v1

    .line 149
    :cond_2
    :try_start_1
    iget-wide p0, p0, Lorg/opencv/core/Core$MinMaxLocResult;->maxVal:D
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    return-wide p0

    :catchall_0
    move-exception p0

    .line 151
    :try_start_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 154
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    return-wide v1

    :catchall_1
    move-exception p0

    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    .line 155
    throw p0

    :cond_3
    :goto_0
    return-wide v1
.end method

.method public static medianBlur(Lorg/opencv/core/Mat;I)Lorg/opencv/core/Mat;
    .locals 1

    .line 65
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    .line 66
    invoke-static {p0, v0, p1}, Lorg/opencv/imgproc/Imgproc;->medianBlur(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V

    return-object v0
.end method

.method public static release(Lorg/opencv/core/Mat;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 208
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->release()V

    :cond_0
    return-void
.end method

.method public static resizeKeepRatio(IID)[D
    .locals 4

    int-to-double v0, p0

    mul-double/2addr v0, p2

    .line 203
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-double v0, v0

    int-to-double p0, p1

    mul-double/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-double p0, p0

    const/4 p2, 0x2

    new-array p2, p2, [D

    const/4 p3, 0x0

    aput-wide v0, p2, p3

    const/4 p3, 0x1

    aput-wide p0, p2, p3

    return-object p2
.end method

.method public static saveJpg(Lorg/opencv/core/Mat;Ljava/lang/String;)Z
    .locals 0

    .line 83
    invoke-static {p0}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 84
    invoke-static {p1, p0}, Lorg/opencv/imgcodecs/Imgcodecs;->imwrite(Ljava/lang/String;Lorg/opencv/core/Mat;)Z

    move-result p1

    .line 85
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->release()V

    return p1
.end method

.method public static scale(Lorg/opencv/core/Mat;DD)Lorg/opencv/core/Mat;
    .locals 6

    .line 218
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    .line 219
    new-instance v1, Lorg/opencv/core/Size;

    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, p1

    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v4, p3

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    invoke-direct {v1, v2, v3, p1, p2}, Lorg/opencv/core/Size;-><init>(DD)V

    invoke-static {p0, v0, v1}, Lorg/opencv/imgproc/Imgproc;->resize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Size;)V

    return-object v0
.end method

.method public static toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;
    .locals 2

    .line 53
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    const/4 v1, 0x3

    .line 54
    invoke-static {p0, v0, v1}, Lorg/opencv/imgproc/Imgproc;->cvtColor(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V

    return-object v0
.end method

.method public static toBitmap(Lorg/opencv/core/Mat;)Landroid/graphics/Bitmap;
    .locals 3

    .line 47
    invoke-virtual {p0}, Lorg/opencv/core/Mat;->cols()I

    move-result v0

    invoke-virtual {p0}, Lorg/opencv/core/Mat;->rows()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 48
    invoke-static {p0, v0}, Lorg/opencv/android/Utils;->matToBitmap(Lorg/opencv/core/Mat;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static toMat(Landroid/graphics/Bitmap;)Lorg/opencv/core/Mat;
    .locals 1

    .line 41
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    .line 42
    invoke-static {p0, v0}, Lorg/opencv/android/Utils;->bitmapToMat(Landroid/graphics/Bitmap;Lorg/opencv/core/Mat;)V

    return-object v0
.end method

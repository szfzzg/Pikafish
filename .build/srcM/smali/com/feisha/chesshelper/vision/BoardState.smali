.class public final Lcom/feisha/chesshelper/vision/BoardState;
.super Ljava/lang/Object;
.source "BoardState.java"


# static fields
.field public static AVGR:I = 0x36

.field public static EXCHANGE:Z = false

.field public static final GRIDX:[I

.field public static final GRIDY:[I

.field public static HEIGHT:I = 0x960

.field public static MAXX:I = 0x438

.field public static MAXY:I = 0x960

.field public static MINX:I = 0x0

.field public static MINY:I = 0x0

.field public static RScale:D = 0.4

.field public static Similarity:D = 0.7

.field public static WIDTH:I = 0x438

.field public static dp:D = 1.0

.field public static maxRadius:I = 0x43

.field public static minDst:I = 0x5a

.field public static minRadius:I = 0x2d

.field public static param1:I = 0x50

.field public static param2:I = 0x1e


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    .line 19
    new-array v0, v0, [I

    sput-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    const/16 v0, 0xa

    .line 20
    new-array v0, v0, [I

    sput-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cellX(I)I
    .locals 1

    .line 122
    sget-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    aget p0, v0, p0

    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    add-int/2addr p0, v0

    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public static cellY(I)I
    .locals 1

    .line 126
    sget-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    aget p0, v0, p0

    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    add-int/2addr p0, v0

    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public static gridRoiX()[I
    .locals 4

    .line 63
    sget-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 64
    :goto_0
    sget-object v2, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 65
    aget v2, v2, v1

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    add-int/2addr v2, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v2, v3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static gridRoiY()[I
    .locals 4

    .line 71
    sget-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 72
    :goto_0
    sget-object v2, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 73
    aget v2, v2, v1

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v2, v3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static rebuildGrid()V
    .locals 20

    .line 84
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    if-le v0, v1, :cond_2

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    if-le v2, v3, :cond_2

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    if-gtz v4, :cond_0

    goto/16 :goto_2

    :cond_0
    sub-int v4, v0, v1

    int-to-double v4, v4

    const-wide/high16 v6, 0x4020000000000000L    # 8.0

    div-double/2addr v4, v6

    sub-int/2addr v2, v3

    int-to-double v2, v2

    const-wide/high16 v6, 0x4022000000000000L    # 9.0

    div-double/2addr v2, v6

    const/16 v6, 0x9

    .line 89
    new-array v7, v6, [I

    const/16 v8, 0xa

    .line 90
    new-array v9, v8, [I

    add-int/2addr v0, v1

    int-to-double v0, v0

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v10

    .line 91
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x4

    aput v0, v7, v1

    int-to-double v12, v0

    sub-double/2addr v12, v4

    .line 92
    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-int v0, v12

    const/4 v12, 0x3

    aput v0, v7, v12

    .line 93
    aget v0, v7, v1

    int-to-double v13, v0

    add-double/2addr v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v0, v13

    const/4 v13, 0x5

    aput v0, v7, v13

    .line 94
    aget v0, v7, v1

    int-to-double v14, v0

    mul-double v16, v4, v10

    sub-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    long-to-int v0, v14

    const/4 v14, 0x2

    aput v0, v7, v14

    .line 95
    aget v0, v7, v1

    move-wide/from16 v18, v2

    move v3, v1

    int-to-double v1, v0

    add-double v1, v1, v16

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x6

    aput v0, v7, v1

    .line 96
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    move v15, v1

    int-to-double v1, v0

    add-double/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    aput v0, v7, v1

    .line 97
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    move/from16 v16, v1

    int-to-double v1, v0

    sub-double/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x7

    aput v0, v7, v1

    .line 98
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x0

    aput v0, v7, v2

    .line 99
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v4, 0x8

    aput v0, v7, v4

    .line 101
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aput v0, v9, v2

    .line 102
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aput v0, v9, v6

    .line 103
    aget v0, v9, v2

    move v5, v1

    move/from16 v17, v2

    int-to-double v1, v0

    add-double v1, v1, v18

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v16

    .line 104
    aget v0, v9, v6

    int-to-double v0, v0

    sub-double v0, v0, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v4

    .line 105
    aget v0, v9, v17

    int-to-double v0, v0

    mul-double v10, v10, v18

    add-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v14

    .line 106
    aget v0, v9, v6

    int-to-double v0, v0

    sub-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v5

    .line 107
    aget v0, v9, v17

    int-to-double v0, v0

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double v4, v4, v18

    add-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v12

    .line 108
    aget v0, v9, v6

    int-to-double v0, v0

    sub-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v15

    .line 109
    aget v0, v9, v17

    int-to-double v0, v0

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    mul-double v4, v4, v18

    add-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v3

    .line 110
    aget v0, v9, v6

    int-to-double v0, v0

    sub-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v9, v13

    move/from16 v0, v17

    :goto_0
    if-ge v0, v6, :cond_1

    .line 113
    sget-object v1, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    aget v2, v7, v0

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sub-int/2addr v2, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v2, v3

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move/from16 v2, v17

    :goto_1
    if-ge v2, v8, :cond_2

    .line 116
    sget-object v0, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    aget v1, v9, v2

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v1, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    add-int/2addr v1, v3

    aput v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method

.method public static resetCircleDefaults(II)V
    .locals 2

    .line 41
    sput p0, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    .line 42
    sput p1, Lcom/feisha/chesshelper/vision/BoardState;->HEIGHT:I

    int-to-float v0, p0

    const/high16 v1, 0x41a00000    # 20.0f

    div-float v1, v0, v1

    .line 43
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    const/high16 v1, 0x41400000    # 12.0f

    div-float v1, v0, v1

    .line 44
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    const/16 v1, 0x50

    .line 45
    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    const/16 v1, 0x1e

    .line 46
    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    const/high16 v1, 0x41c00000    # 24.0f

    div-float v1, v0, v1

    .line 47
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sput v1, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    .line 48
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    const/4 v0, 0x0

    .line 49
    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    .line 50
    sput v0, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    .line 51
    sput p0, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    .line 52
    sput p1, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    return-void
.end method

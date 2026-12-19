.class public Lcom/feisha/chesshelper/vision/Recognizer;
.super Ljava/lang/Object;
.source "Recognizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;
    }
.end annotation


# static fields
.field private static final BLACK_LIST:[Ljava/lang/String;

.field private static final BLACK_STRS:[Ljava/lang/String;

.field private static final ORDER14:[Ljava/lang/String;

.field private static final RED_LIST:[Ljava/lang/String;

.field private static final RED_STRS:[Ljava/lang/String;


# instance fields
.field private final blackTpl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;"
        }
    .end annotation
.end field

.field private final cfgDir:Ljava/lang/String;

.field public volatile ii:I

.field private final redTpl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;"
        }
    .end annotation
.end field

.field private final tplCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/opencv/core/Mat;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 24

    const/4 v0, 0x7

    .line 25
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "wp3"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "wc2"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "wr2"

    aput-object v7, v1, v6

    const/4 v8, 0x3

    const-string v9, "wn2"

    aput-object v9, v1, v8

    const/4 v10, 0x4

    const-string v11, "wb2"

    aput-object v11, v1, v10

    const/4 v12, 0x5

    const-string v13, "wa2"

    aput-object v13, v1, v12

    const/4 v14, 0x6

    const-string v15, "wk"

    aput-object v15, v1, v14

    sput-object v1, Lcom/feisha/chesshelper/vision/Recognizer;->RED_STRS:[Ljava/lang/String;

    .line 26
    new-array v1, v0, [Ljava/lang/String;

    const-string v16, "bp3"

    aput-object v16, v1, v2

    const-string v17, "bc2"

    aput-object v17, v1, v4

    const-string v18, "br2"

    aput-object v18, v1, v6

    const-string v19, "bn2"

    aput-object v19, v1, v8

    const-string v20, "bb2"

    aput-object v20, v1, v10

    const-string v21, "ba2"

    aput-object v21, v1, v12

    const-string v22, "bk"

    aput-object v22, v1, v14

    sput-object v1, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_STRS:[Ljava/lang/String;

    const/16 v1, 0xe

    .line 27
    new-array v1, v1, [Ljava/lang/String;

    aput-object v16, v1, v2

    aput-object v17, v1, v4

    aput-object v18, v1, v6

    aput-object v19, v1, v8

    aput-object v20, v1, v10

    aput-object v21, v1, v12

    aput-object v22, v1, v14

    aput-object v3, v1, v0

    const/16 v23, 0x8

    aput-object v5, v1, v23

    const/16 v23, 0x9

    aput-object v7, v1, v23

    const/16 v23, 0xa

    aput-object v9, v1, v23

    const/16 v23, 0xb

    aput-object v11, v1, v23

    const/16 v23, 0xc

    aput-object v13, v1, v23

    const/16 v23, 0xd

    aput-object v15, v1, v23

    sput-object v1, Lcom/feisha/chesshelper/vision/Recognizer;->ORDER14:[Ljava/lang/String;

    const/16 v1, 0xe

    .line 31
    new-array v1, v1, [Ljava/lang/String;

    aput-object v16, v1, v2

    aput-object v17, v1, v4

    aput-object v18, v1, v6

    aput-object v19, v1, v8

    aput-object v20, v1, v10

    aput-object v21, v1, v12

    aput-object v22, v1, v14

    const-string v16, "bp1"

    aput-object v16, v1, v0

    const/16 v16, 0x8

    const-string v17, "bp5"

    aput-object v17, v1, v16

    const/16 v16, 0x9

    const-string v17, "bc1"

    aput-object v17, v1, v16

    const/16 v16, 0xa

    const-string v17, "br1"

    aput-object v17, v1, v16

    const/16 v16, 0xb

    const-string v17, "bn1"

    aput-object v17, v1, v16

    const/16 v16, 0xc

    const-string v17, "bb1"

    aput-object v17, v1, v16

    const/16 v16, 0xd

    const-string v17, "ba1"

    aput-object v17, v1, v16

    sput-object v1, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_LIST:[Ljava/lang/String;

    const/16 v1, 0xe

    .line 35
    new-array v1, v1, [Ljava/lang/String;

    aput-object v3, v1, v2

    aput-object v5, v1, v4

    aput-object v7, v1, v6

    aput-object v9, v1, v8

    aput-object v11, v1, v10

    aput-object v13, v1, v12

    aput-object v15, v1, v14

    const-string v2, "wp1"

    aput-object v2, v1, v0

    const/16 v0, 0x8

    const-string v2, "wp5"

    aput-object v2, v1, v0

    const/16 v0, 0x9

    const-string v2, "wc1"

    aput-object v2, v1, v0

    const/16 v0, 0xa

    const-string v2, "wr1"

    aput-object v2, v1, v0

    const/16 v0, 0xb

    const-string v2, "wn1"

    aput-object v2, v1, v0

    const/16 v0, 0xc

    const-string v2, "wb1"

    aput-object v2, v1, v0

    const/16 v0, 0xd

    const-string v2, "wa1"

    aput-object v2, v1, v0

    sput-object v1, Lcom/feisha/chesshelper/vision/Recognizer;->RED_LIST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->redTpl:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->blackTpl:Ljava/util/List;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->tplCache:Ljava/util/Map;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->ii:I

    .line 49
    iput-object p1, p0, Lcom/feisha/chesshelper/vision/Recognizer;->cfgDir:Ljava/lang/String;

    return-void
.end method

.method private load(Ljava/lang/String;)Lorg/opencv/core/Mat;
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->tplCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/opencv/core/Mat;

    if-eqz v0, :cond_0

    return-object v0

    .line 84
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/feisha/chesshelper/vision/Recognizer;->cfgDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/Cv;->bgrFromFile(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v0

    .line 85
    iget-object v1, p0, Lcom/feisha/chesshelper/vision/Recognizer;->tplCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static sleep(J)V
    .locals 0

    .line 534
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 536
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method


# virtual methods
.method public findGood(Lorg/opencv/core/Mat;)Ljava/lang/String;
    .locals 10

    .line 458
    invoke-static {p1}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v0

    .line 460
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v3, 0x3feb333333333333L    # 0.85

    cmpl-double v1, v1, v3

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    if-ltz v1, :cond_1

    .line 461
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->ORDER14:[Ljava/lang/String;

    array-length v1, p1

    :goto_0
    if-ge v4, v1, :cond_4

    aget-object v6, p1, v4

    .line 462
    invoke-direct {p0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v7

    sget-wide v8, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    invoke-static {v0, v7, v8, v9}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v7

    cmpl-double v7, v7, v2

    if-lez v7, :cond_0

    goto :goto_3

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 469
    :cond_1
    const-string v1, "#282828"

    const/16 v6, 0x19

    const/4 v7, 0x0

    invoke-static {p1, v1, v6, v7}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v1

    .line 470
    const-string v6, "#c32828"

    const/16 v8, 0x1e

    invoke-static {p1, v6, v8, v7}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result p1

    if-le v1, p1, :cond_2

    .line 471
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_STRS:[Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->RED_STRS:[Ljava/lang/String;

    .line 472
    :goto_1
    array-length v1, p1

    :goto_2
    if-ge v4, v1, :cond_4

    aget-object v6, p1, v4

    .line 473
    invoke-direct {p0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v7

    const-wide v8, 0x3fe4cccccccccccdL    # 0.65

    invoke-static {v0, v7, v8, v9}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v7

    cmpl-double v7, v7, v2

    if-lez v7, :cond_3

    .line 476
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u9ed1\u7ea2 "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": <0.7"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    :goto_3
    move-object v5, v6

    goto :goto_4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 481
    :cond_4
    :goto_4
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    return-object v5
.end method

.method public getCfgDir()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->cfgDir:Ljava/lang/String;

    return-object v0
.end method

.method public imgInit()V
    .locals 6

    .line 58
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->redTpl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/opencv/core/Mat;

    .line 59
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    goto :goto_0

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->blackTpl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/opencv/core/Mat;

    .line 62
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    goto :goto_1

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->tplCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/opencv/core/Mat;

    .line 65
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    goto :goto_2

    .line 67
    :cond_2
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->redTpl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 68
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->blackTpl:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 69
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->tplCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 71
    sget-object v0, Lcom/feisha/chesshelper/vision/Recognizer;->RED_STRS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_3
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 72
    iget-object v5, p0, Lcom/feisha/chesshelper/vision/Recognizer;->redTpl:Ljava/util/List;

    invoke-direct {p0, v4}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 74
    :cond_3
    sget-object v0, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_STRS:[Ljava/lang/String;

    array-length v1, v0

    :goto_4
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    .line 75
    iget-object v4, p0, Lcom/feisha/chesshelper/vision/Recognizer;->blackTpl:Ljava/util/List;

    invoke-direct {p0, v3}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4
    return-void
.end method

.method public isExchange(Landroid/graphics/Bitmap;Z)Ljava/lang/Boolean;
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return-object v1

    .line 492
    :cond_0
    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    const/4 v3, 0x3

    const/16 v4, 0x9

    .line 493
    filled-new-array {v3, v4}, [I

    move-result-object v5

    const/4 v6, 0x4

    filled-new-array {v6, v4}, [I

    move-result-object v7

    const/4 v8, 0x5

    move-object v9, v7

    filled-new-array {v8, v4}, [I

    move-result-object v7

    const/16 v10, 0x8

    filled-new-array {v3, v10}, [I

    move-result-object v11

    move-object v12, v9

    filled-new-array {v6, v10}, [I

    move-result-object v9

    filled-new-array {v8, v10}, [I

    move-result-object v10

    const/4 v13, 0x7

    filled-new-array {v3, v13}, [I

    move-result-object v3

    filled-new-array {v6, v13}, [I

    move-result-object v6

    filled-new-array {v8, v13}, [I

    move-result-object v13

    move-object v8, v12

    move-object v12, v6

    move-object v6, v8

    move-object v8, v11

    move-object v11, v3

    filled-new-array/range {v5 .. v13}, [[I

    move-result-object v3

    .line 495
    invoke-static/range {p1 .. p1}, Lcom/feisha/chesshelper/vision/Cv;->toMat(Landroid/graphics/Bitmap;)Lorg/opencv/core/Mat;

    move-result-object v5

    .line 496
    const-string v6, "wk"

    invoke-direct {v0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v6

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const-wide v9, 0x3fe6666666666666L    # 0.7

    const-wide v11, 0x3f847ae147ae147bL    # 0.01

    const/4 v13, 0x1

    if-ge v8, v4, :cond_2

    .line 497
    aget-object v14, v3, v8

    .line 498
    aget v15, v14, v7

    invoke-static {v15}, Lcom/feisha/chesshelper/vision/BoardState;->cellX(I)I

    move-result v15

    .line 499
    aget v13, v14, v13

    invoke-static {v13}, Lcom/feisha/chesshelper/vision/BoardState;->cellY(I)I

    move-result v13

    sub-int/2addr v15, v2

    sub-int/2addr v13, v2

    mul-int/lit8 v14, v2, 0x2

    .line 500
    invoke-static {v5, v15, v13, v14, v14}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v13

    .line 501
    invoke-static {v13}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v14

    .line 502
    invoke-static {v14, v6, v11, v12}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v11

    .line 503
    invoke-virtual {v14}, Lorg/opencv/core/Mat;->release()V

    .line 504
    invoke-virtual {v13}, Lorg/opencv/core/Mat;->release()V

    cmpl-double v9, v11, v9

    if-lez v9, :cond_1

    .line 506
    invoke-virtual {v5}, Lorg/opencv/core/Mat;->release()V

    .line 507
    const-string v1, "\u6211\u662f\u7ea2\u68cb"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 508
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 512
    :cond_2
    const-string v6, "bk"

    invoke-direct {v0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v6

    move v8, v7

    :goto_1
    if-ge v8, v4, :cond_4

    .line 513
    aget-object v14, v3, v8

    .line 514
    aget v15, v14, v7

    invoke-static {v15}, Lcom/feisha/chesshelper/vision/BoardState;->cellX(I)I

    move-result v15

    .line 515
    aget v14, v14, v13

    invoke-static {v14}, Lcom/feisha/chesshelper/vision/BoardState;->cellY(I)I

    move-result v14

    sub-int/2addr v15, v2

    sub-int/2addr v14, v2

    move-object/from16 v16, v1

    mul-int/lit8 v1, v2, 0x2

    .line 516
    invoke-static {v5, v15, v14, v1, v1}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v1

    .line 517
    invoke-static {v1}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v14

    .line 518
    invoke-static {v14, v6, v11, v12}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v17

    .line 519
    invoke-virtual {v14}, Lorg/opencv/core/Mat;->release()V

    .line 520
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    cmpl-double v1, v17, v9

    if-lez v1, :cond_3

    .line 522
    invoke-virtual {v5}, Lorg/opencv/core/Mat;->release()V

    .line 523
    const-string v1, "\u6211\u662f\u9ed1\u68cb"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 524
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :cond_3
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, v16

    goto :goto_1

    :cond_4
    move-object/from16 v16, v1

    .line 527
    invoke-virtual {v5}, Lorg/opencv/core/Mat;->release()V

    .line 528
    const-string v1, "\u672a\u68c0\u6d4b\u5230\u68cb\u76d8"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    return-object v16
.end method

.method public matchBestBak(Lorg/opencv/core/Mat;Z)Ljava/lang/String;
    .locals 10

    .line 411
    invoke-static {p1}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 412
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->blackTpl:Ljava/util/List;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/feisha/chesshelper/vision/Recognizer;->redTpl:Ljava/util/List;

    :goto_0
    if-eqz p2, :cond_1

    .line 413
    sget-object p2, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_STRS:[Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/feisha/chesshelper/vision/Recognizer;->RED_STRS:[Ljava/lang/String;

    :goto_1
    const-wide/16 v1, 0x0

    .line 414
    const-string v3, ""

    const/4 v4, 0x0

    move-wide v5, v1

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_3

    .line 415
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/opencv/core/Mat;

    sget-wide v8, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    invoke-static {p1, v7, v8, v9}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v7

    cmpl-double v9, v7, v1

    if-lez v9, :cond_2

    cmpl-double v9, v7, v5

    if-lez v9, :cond_2

    .line 418
    aget-object v3, p2, v4

    move-wide v5, v7

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 421
    :cond_3
    invoke-virtual {p1}, Lorg/opencv/core/Mat;->release()V

    return-object v3
.end method

.method public matchBestNew(Lorg/opencv/core/Mat;)Ljava/lang/String;
    .locals 10

    .line 426
    invoke-static {p1}, Lcom/feisha/chesshelper/vision/Cv;->toBgr(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v0

    .line 428
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v3, 0x3feb333333333333L    # 0.85

    cmpl-double v1, v1, v3

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    if-ltz v1, :cond_1

    .line 429
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->ORDER14:[Ljava/lang/String;

    array-length v1, p1

    :goto_0
    if-ge v4, v1, :cond_5

    aget-object v6, p1, v4

    .line 430
    invoke-direct {p0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v7

    .line 431
    sget-wide v8, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    invoke-static {v0, v7, v8, v9}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v7

    cmpl-double v7, v7, v2

    if-lez v7, :cond_0

    move-object v5, v6

    goto :goto_3

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 438
    :cond_1
    const-string v1, "#282828"

    const/16 v6, 0x19

    const/4 v7, 0x0

    invoke-static {p1, v1, v6, v7}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v1

    .line 439
    const-string v6, "#c32828"

    const/16 v8, 0x1e

    invoke-static {p1, v6, v8, v7}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result p1

    if-le v1, p1, :cond_2

    .line 440
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->BLACK_LIST:[Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/feisha/chesshelper/vision/Recognizer;->RED_LIST:[Ljava/lang/String;

    .line 442
    :goto_1
    array-length v1, p1

    :goto_2
    if-ge v4, v1, :cond_4

    aget-object v6, p1, v4

    .line 443
    invoke-direct {p0, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->load(Ljava/lang/String;)Lorg/opencv/core/Mat;

    move-result-object v7

    const-wide v8, 0x3fe4cccccccccccdL    # 0.65

    .line 444
    invoke-static {v0, v7, v8, v9}, Lcom/feisha/chesshelper/vision/Cv;->matchTemplateBest(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D

    move-result-wide v7

    cmpl-double v9, v7, v2

    if-lez v9, :cond_3

    move-object v5, v6

    move-wide v2, v7

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 450
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u9ed1\u7ea2 "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.3f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 452
    :cond_5
    :goto_3
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    return-object v5
.end method

.method public release()V
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/feisha/chesshelper/vision/Recognizer;->imgInit()V

    return-void
.end method

.method public screenFen(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;Z)Ljava/lang/String;
    .locals 0

    if-eqz p3, :cond_0

    .line 97
    invoke-virtual {p0, p1, p2}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFenNew(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 99
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xc

    .line 130
    invoke-virtual {p0, p1, p2, v0}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;I)Ljava/lang/String;
    .locals 40

    move-object/from16 v0, p0

    const-wide v1, 0x3fe6666666666666L    # 0.7

    .line 135
    sput-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    move-object/from16 v2, p1

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 140
    const-string v5, ""

    move/from16 v6, p3

    if-le v3, v6, :cond_0

    .line 141
    const-string v1, "\u8bc6\u522b\u91cd\u8bd5\u8d85\u9650\uff0c\u653e\u5f03\u672c\u8f6e\uff08\u5706\u6570\u2260\u5b50\u6570\uff09"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    return-object v5

    .line 144
    :cond_0
    invoke-static {v2}, Lcom/feisha/chesshelper/vision/Cv;->toMat(Landroid/graphics/Bitmap;)Lorg/opencv/core/Mat;

    move-result-object v2

    const/4 v7, 0x3

    .line 146
    invoke-static {v2, v7}, Lcom/feisha/chesshelper/vision/Cv;->medianBlur(Lorg/opencv/core/Mat;I)Lorg/opencv/core/Mat;

    move-result-object v8

    .line 147
    invoke-static {v8}, Lcom/feisha/chesshelper/vision/Cv;->grayscale(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v9

    .line 148
    invoke-virtual {v8}, Lorg/opencv/core/Mat;->release()V

    .line 151
    sget v8, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    const/4 v11, 0x2

    mul-int/2addr v10, v11

    sub-int/2addr v8, v10

    .line 152
    sget v12, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    .line 153
    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v13, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v10, v13

    sget v13, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v13, v13, 0x4

    add-int/2addr v13, v10

    .line 155
    sget-wide v14, Lcom/feisha/chesshelper/vision/BoardState;->dp:D

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    move/from16 v16, v12

    int-to-double v11, v10

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    move/from16 v17, v8

    int-to-double v7, v10

    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    move-object/from16 v25, v2

    const/16 v24, 0x0

    int-to-double v1, v10

    sget v22, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    sget v23, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    const/4 v10, 0x0

    move-wide/from16 v20, v1

    move-wide/from16 v18, v7

    const/4 v1, 0x2

    move-wide/from16 v38, v11

    move/from16 v12, v16

    move/from16 v11, v17

    move-wide/from16 v16, v38

    invoke-static/range {v9 .. v23}, Lcom/feisha/chesshelper/vision/Cv;->findCircles(Lorg/opencv/core/Mat;IIIIDDDDII)Ljava/util/List;

    move-result-object v2

    .line 158
    invoke-virtual {v9}, Lorg/opencv/core/Mat;->release()V

    if-eqz v2, :cond_15

    .line 160
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-gt v7, v1, :cond_1

    goto/16 :goto_c

    .line 165
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\u5706  \u7b2c"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v0, Lcom/feisha/chesshelper/vision/Recognizer;->ii:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\u6b21"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 167
    invoke-static {}, Lcom/feisha/chesshelper/vision/BoardState;->gridRoiX()[I

    move-result-object v16

    .line 168
    invoke-static {}, Lcom/feisha/chesshelper/vision/BoardState;->gridRoiY()[I

    move-result-object v17

    .line 169
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move/from16 v9, v24

    move v12, v9

    .line 173
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    if-ge v9, v13, :cond_d

    .line 174
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/feisha/chesshelper/vision/Cv$Circle;

    .line 175
    iget-wide v14, v13, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    move/from16 v18, v12

    new-array v12, v4, [D

    aput-wide v14, v12, v24

    .line 176
    iget-wide v13, v13, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    move-wide v14, v13

    new-array v13, v4, [D

    aput-wide v14, v13, v24

    const/4 v14, -0x1

    move v15, v14

    .line 177
    filled-new-array {v15}, [I

    move-result-object v14

    .line 178
    filled-new-array {v15}, [I

    move-result-object v15

    move/from16 v19, v18

    .line 179
    sget v18, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    move/from16 v26, v19

    invoke-static/range {v12 .. v18}, Lcom/feisha/chesshelper/chess/ChessUtil;->locatePt([D[D[I[I[I[II)Z

    move-result v18

    if-nez v18, :cond_2

    .line 180
    invoke-interface {v2, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v9, v9, -0x1

    move/from16 v36, v3

    move/from16 v19, v4

    move-object/from16 p1, v5

    move/from16 v23, v11

    move-object/from16 v10, v25

    move/from16 v12, v26

    move v3, v1

    goto/16 :goto_a

    .line 184
    :cond_2
    aget-wide v30, v12, v24

    .line 185
    aget-wide v32, v13, v24

    int-to-double v12, v10

    add-double v12, v12, v30

    .line 187
    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move/from16 v19, v4

    move-object/from16 p1, v5

    int-to-double v4, v10

    sub-double v4, v12, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    .line 188
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/2addr v5, v1

    if-gez v4, :cond_3

    .line 191
    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v5, v4, 0x2

    move/from16 v4, v24

    .line 193
    :cond_3
    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/2addr v10, v1

    add-int/2addr v10, v4

    sget v20, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    sub-int v10, v10, v20

    if-lez v10, :cond_4

    .line 194
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/2addr v5, v1

    add-int/2addr v4, v5

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    sub-int/2addr v4, v5

    .line 195
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move v10, v1

    move-object/from16 v20, v2

    int-to-double v1, v5

    sub-double v1, v12, v1

    move/from16 v22, v10

    move/from16 v21, v11

    int-to-double v10, v4

    add-double/2addr v1, v10

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 196
    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v2, v4

    mul-int/lit8 v5, v2, 0x2

    move v4, v1

    move/from16 v11, v21

    goto :goto_2

    :cond_4
    move/from16 v22, v1

    move-object/from16 v20, v2

    :goto_2
    int-to-double v1, v11

    add-double v1, v1, v32

    .line 199
    sget v10, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move-wide/from16 v27, v1

    int-to-double v1, v10

    sub-double v1, v27, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v2, v2, 0x2

    move-object/from16 v10, v25

    invoke-static {v10, v4, v1, v5, v2}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v1

    .line 201
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->empty()Z

    move-result v2

    if-eqz v2, :cond_5

    move-object/from16 v2, v20

    .line 202
    invoke-interface {v2, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v9, v9, -0x1

    move/from16 v36, v3

    move/from16 v23, v11

    :goto_3
    move/from16 v3, v22

    move/from16 v12, v26

    goto/16 :goto_a

    :cond_5
    move-object/from16 v2, v20

    .line 211
    new-instance v4, Lorg/opencv/core/Rect;

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    int-to-double v5, v5

    const-wide/high16 v20, 0x4000000000000000L    # 2.0

    div-double v5, v5, v20

    sub-double v5, v12, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move/from16 v23, v11

    move-wide/from16 v34, v12

    int-to-double v11, v6

    div-double v11, v11, v20

    sub-double v11, v27, v11

    .line 212
    invoke-static {v11, v12}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    long-to-int v6, v11

    sget v11, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sget v12, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    invoke-direct {v4, v5, v6, v11, v12}, Lorg/opencv/core/Rect;-><init>(IIII)V

    .line 214
    const-string v5, "#282828"

    const/16 v6, 0x28

    invoke-static {v10, v5, v6, v4}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v11

    .line 215
    const-string v12, "#c32828"

    const/16 v13, 0x3c

    invoke-static {v10, v12, v13, v4}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v4

    move/from16 v25, v6

    add-int v6, v11, v4

    move/from16 v29, v13

    .line 217
    const-string v13, "-"

    move/from16 v36, v3

    const/16 v3, 0x14

    if-ge v6, v3, :cond_8

    .line 218
    sget v6, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move/from16 v37, v4

    int-to-double v3, v6

    div-double v3, v3, v20

    sub-double v3, v34, v3

    .line 219
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    sget v4, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move-object v6, v14

    move-object/from16 v34, v15

    int-to-double v14, v4

    div-double v14, v14, v20

    sub-double v14, v27, v14

    .line 220
    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    long-to-int v4, v14

    sget v14, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sget v15, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    .line 218
    invoke-static {v10, v3, v4, v14, v15}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v3

    move/from16 v14, v24

    move/from16 v4, v37

    :goto_4
    add-int v15, v11, v4

    move/from16 v20, v4

    const/16 v4, 0x14

    if-ge v15, v4, :cond_7

    .line 223
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->empty()Z

    move-result v4

    if-nez v4, :cond_7

    add-int v4, v25, v14

    const/4 v11, 0x0

    .line 224
    invoke-static {v3, v5, v4, v11}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v4

    add-int v15, v29, v14

    .line 225
    invoke-static {v3, v12, v15, v11}, Lcom/feisha/chesshelper/vision/Cv;->countColorHex(Lorg/opencv/core/Mat;Ljava/lang/String;ILorg/opencv/core/Rect;)I

    move-result v11

    add-int/lit8 v14, v14, 0x1

    .line 227
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v21, v3

    const-string v3, " +<20, "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    const/16 v3, 0x9

    if-le v14, v3, :cond_6

    move/from16 v38, v11

    move v11, v4

    move/from16 v4, v38

    goto :goto_5

    :cond_6
    move v3, v11

    move v11, v4

    move v4, v3

    move-object/from16 v3, v21

    goto :goto_4

    :cond_7
    move-object/from16 v21, v3

    move/from16 v4, v20

    .line 232
    :goto_5
    invoke-virtual/range {v21 .. v21}, Lorg/opencv/core/Mat;->release()V

    goto :goto_6

    :cond_8
    move/from16 v37, v4

    move-object v6, v14

    move-object/from16 v34, v15

    :goto_6
    add-int v3, v11, v4

    const/16 v5, 0x14

    if-ge v3, v5, :cond_9

    .line 236
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u53cc\u96f6\u5254\u9664:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v4, v6, v24

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v34, v24

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 237
    invoke-interface {v2, v9}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 238
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    add-int/lit8 v9, v9, -0x1

    goto/16 :goto_3

    :cond_9
    if-le v11, v4, :cond_a

    move/from16 v3, v19

    .line 245
    invoke-virtual {v0, v1, v3}, Lcom/feisha/chesshelper/vision/Recognizer;->matchBestBak(Lorg/opencv/core/Mat;Z)Ljava/lang/String;

    move-result-object v5

    move-object v12, v5

    move/from16 v5, v24

    goto :goto_7

    :cond_a
    move/from16 v3, v19

    move/from16 v5, v24

    .line 247
    invoke-virtual {v0, v1, v5}, Lcom/feisha/chesshelper/vision/Recognizer;->matchBestBak(Lorg/opencv/core/Mat;Z)Ljava/lang/String;

    move-result-object v12

    .line 250
    :goto_7
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_b

    .line 251
    new-instance v27, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;

    invoke-virtual {v12, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v28

    move/from16 v3, v22

    invoke-virtual {v12, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v15, v34

    aget v34, v6, v5

    aget v35, v15, v5

    invoke-direct/range {v27 .. v35}, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;-><init>(Ljava/lang/String;Ljava/lang/String;DDII)V

    move-object/from16 v4, v27

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v4, v26

    const/16 v24, 0x0

    goto :goto_8

    :cond_b
    move/from16 v3, v22

    move-object/from16 v15, v34

    .line 254
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v12, "\u9ed1"

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, ",  \u7ea2"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, ", "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v24, 0x0

    aget v6, v6, v24

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v6, v15, v24

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    if-gtz v11, :cond_c

    if-gtz v4, :cond_c

    move/from16 v4, v26

    add-int/lit8 v12, v4, 0x1

    goto :goto_9

    :cond_c
    move/from16 v4, v26

    :goto_8
    move v12, v4

    .line 259
    :goto_9
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    const/16 v19, 0x1

    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v5, p1

    move/from16 v6, p3

    move v1, v3

    move-object/from16 v25, v10

    move/from16 v4, v19

    move/from16 v11, v23

    move/from16 v3, v36

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_d
    move/from16 v36, v3

    move-object/from16 p1, v5

    move v4, v12

    move-object/from16 v10, v25

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u5b50  \u7b2c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, v0, Lcom/feisha/chesshelper/vision/Recognizer;->ii:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 263
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x3

    if-ge v1, v3, :cond_e

    .line 264
    const-string v1, "\u6ca1\u68cb\u4e86"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 265
    invoke-virtual {v10}, Lorg/opencv/core/Mat;->release()V

    return-object p1

    .line 272
    :cond_e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v1, v2

    if-eqz v1, :cond_13

    if-lez v1, :cond_f

    if-ne v1, v4, :cond_f

    goto :goto_b

    .line 283
    :cond_f
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpl-double v1, v1, v3

    if-lez v1, :cond_10

    .line 284
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v3, 0x3f847ae147ae147bL    # 0.01

    sub-double/2addr v1, v3

    sput-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8bc6\u522b\u7387\u8c03\u81f3:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v2, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.2f"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 287
    :cond_10
    invoke-virtual {v10}, Lorg/opencv/core/Mat;->release()V

    if-nez p2, :cond_11

    return-object p1

    :cond_11
    const-wide/16 v1, 0x64

    .line 291
    invoke-static {v1, v2}, Lcom/feisha/chesshelper/vision/Recognizer;->sleep(J)V

    .line 292
    invoke-interface/range {p2 .. p2}, Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;->next()Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_12

    return-object p1

    :cond_12
    move/from16 v3, v36

    goto/16 :goto_0

    .line 274
    :cond_13
    :goto_b
    sget-boolean v2, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-static {v7, v2}, Lcom/feisha/chesshelper/chess/ChessUtil;->board2fenSimple(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v2

    if-lez v1, :cond_14

    .line 276
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u4e22\u5f03 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u4e2a\u65e0\u989c\u8272\u4fe1\u53f7\u7684\u5e72\u6270\u5706\uff0c\u63a5\u53d7\u5c40\u9762"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 278
    :cond_14
    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 279
    invoke-virtual {v10}, Lorg/opencv/core/Mat;->release()V

    return-object v2

    :cond_15
    :goto_c
    move-object/from16 p1, v5

    move-object/from16 v10, v25

    .line 161
    const-string v1, "\u672a\u89c1\u68cb\u76d8"

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 162
    invoke-virtual {v10}, Lorg/opencv/core/Mat;->release()V

    return-object p1
.end method

.method public screenFenNew(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;
    .locals 29

    move-object/from16 v0, p0

    const-wide v1, 0x3fee666666666666L    # 0.95

    .line 303
    sput-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    .line 304
    invoke-static/range {p1 .. p1}, Lcom/feisha/chesshelper/vision/Cv;->toMat(Landroid/graphics/Bitmap;)Lorg/opencv/core/Mat;

    move-result-object v1

    const/4 v2, 0x3

    .line 306
    invoke-static {v1, v2}, Lcom/feisha/chesshelper/vision/Cv;->medianBlur(Lorg/opencv/core/Mat;I)Lorg/opencv/core/Mat;

    move-result-object v3

    .line 307
    invoke-static {v3}, Lcom/feisha/chesshelper/vision/Cv;->grayscale(Lorg/opencv/core/Mat;)Lorg/opencv/core/Mat;

    move-result-object v4

    .line 308
    invoke-virtual {v3}, Lorg/opencv/core/Mat;->release()V

    .line 311
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    const/4 v6, 0x2

    mul-int/2addr v5, v6

    sub-int/2addr v3, v5

    .line 312
    sget v7, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    .line 313
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    sget v8, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    sub-int/2addr v5, v8

    sget v8, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v8, v8, 0x4

    add-int/2addr v8, v5

    .line 315
    sget-wide v9, Lcom/feisha/chesshelper/vision/BoardState;->dp:D

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    int-to-double v11, v5

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    int-to-double v13, v5

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    move/from16 p2, v7

    int-to-double v6, v5

    sget v17, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    sget v18, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    const/4 v5, 0x0

    move-wide v15, v6

    move/from16 v7, p2

    move v6, v3

    const/4 v3, 0x2

    invoke-static/range {v4 .. v18}, Lcom/feisha/chesshelper/vision/Cv;->findCircles(Lorg/opencv/core/Mat;IIIIDDDDII)Ljava/util/List;

    move-result-object v7

    .line 318
    invoke-virtual {v4}, Lorg/opencv/core/Mat;->release()V

    .line 320
    const-string v4, ""

    if-eqz v7, :cond_b

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    if-gt v8, v3, :cond_0

    goto/16 :goto_5

    .line 325
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u5706  \u7b2c"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v0, Lcom/feisha/chesshelper/vision/Recognizer;->ii:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u6b21"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 327
    invoke-static {}, Lcom/feisha/chesshelper/vision/BoardState;->gridRoiX()[I

    move-result-object v13

    .line 328
    invoke-static {}, Lcom/feisha/chesshelper/vision/BoardState;->gridRoiY()[I

    move-result-object v14

    .line 329
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x1

    move v10, v9

    :goto_0
    const/4 v12, 0x0

    .line 333
    :goto_1
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v15

    if-ge v12, v15, :cond_5

    .line 334
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/feisha/chesshelper/vision/Cv$Circle;

    move/from16 v16, v12

    const/16 p1, 0x0

    .line 335
    iget-wide v11, v15, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    new-array v2, v9, [D

    aput-wide v11, v2, p1

    .line 336
    iget-wide v11, v15, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    move v15, v10

    new-array v10, v9, [D

    aput-wide v11, v10, p1

    const/4 v11, -0x1

    move v12, v11

    .line 337
    filled-new-array {v12}, [I

    move-result-object v11

    .line 338
    filled-new-array {v12}, [I

    move-result-object v12

    move/from16 v17, v15

    .line 339
    sget v15, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    move-object v9, v2

    move/from16 v19, v17

    move/from16 v2, p1

    move/from16 p1, v3

    move/from16 v3, v16

    invoke-static/range {v9 .. v15}, Lcom/feisha/chesshelper/chess/ChessUtil;->locatePt([D[D[I[I[I[II)Z

    move-result v15

    if-nez v15, :cond_1

    .line 340
    invoke-interface {v7, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v12, v3, -0x1

    move/from16 v9, p1

    move v5, v2

    move-object v15, v4

    const/4 v4, 0x1

    goto/16 :goto_3

    .line 344
    :cond_1
    aget-wide v23, v9, v2

    .line 345
    aget-wide v25, v10, v2

    int-to-double v9, v5

    add-double v9, v9, v23

    .line 347
    sget v15, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move/from16 v17, v3

    int-to-double v2, v15

    sub-double v2, v9, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 348
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v3, v3, 0x2

    if-gez v2, :cond_2

    .line 351
    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v3, v2, 0x2

    const/4 v2, 0x0

    .line 353
    :cond_2
    sget v15, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v2

    sget v18, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    sub-int v15, v15, v18

    if-lez v15, :cond_3

    .line 354
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    sub-int/2addr v2, v3

    .line 355
    sget v3, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move v15, v6

    int-to-double v5, v3

    sub-double/2addr v9, v5

    int-to-double v5, v2

    add-double/2addr v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v3, v5

    .line 356
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    sub-int/2addr v5, v2

    mul-int/lit8 v2, v5, 0x2

    move v6, v3

    move v3, v2

    move v2, v6

    move v6, v15

    :cond_3
    int-to-double v9, v6

    add-double v9, v9, v25

    .line 358
    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    move-object v15, v4

    int-to-double v4, v5

    sub-double/2addr v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    sget v5, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    mul-int/lit8 v5, v5, 0x2

    invoke-static {v1, v2, v4, v3, v5}, Lcom/feisha/chesshelper/vision/Cv;->clip(Lorg/opencv/core/Mat;IIII)Lorg/opencv/core/Mat;

    move-result-object v2

    .line 360
    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/vision/Recognizer;->matchBestNew(Lorg/opencv/core/Mat;)Ljava/lang/String;

    move-result-object v3

    .line 361
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 362
    new-instance v20, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    move/from16 v9, p1

    invoke-virtual {v3, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v22

    aget v27, v11, v5

    aget v28, v12, v5

    invoke-direct/range {v20 .. v28}, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;-><init>(Ljava/lang/String;Ljava/lang/String;DDII)V

    move-object/from16 v3, v20

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v3, v17

    .line 364
    invoke-interface {v7, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v12, v3, -0x1

    goto :goto_2

    :cond_4
    move/from16 v9, p1

    move/from16 v3, v17

    const/4 v4, 0x1

    const/4 v5, 0x0

    move v12, v3

    .line 367
    :goto_2
    invoke-virtual {v2}, Lorg/opencv/core/Mat;->release()V

    :goto_3
    add-int/2addr v12, v4

    move v3, v9

    move/from16 v10, v19

    const/4 v2, 0x3

    const/4 v5, 0x0

    move v9, v4

    move-object v4, v15

    goto/16 :goto_1

    :cond_5
    move-object v15, v4

    move v4, v9

    move/from16 v19, v10

    move v9, v3

    .line 369
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7b2c"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v3, v19

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\u6b21 \u5269"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\u5706"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 371
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    const-string v5, "\u6ca1\u68cb\u4e86"

    if-lez v2, :cond_9

    .line 372
    sget-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v16, 0x3feb333333333333L    # 0.85

    cmpl-double v2, v10, v16

    if-lez v2, :cond_6

    .line 373
    sget-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v16, 0x3fa999999999999aL    # 0.05

    sub-double v10, v10, v16

    sput-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    goto :goto_4

    .line 375
    :cond_6
    sget-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v16, 0x3fb999999999999aL    # 0.1

    sub-double v10, v10, v16

    sput-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    .line 377
    :goto_4
    sget-wide v10, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    const-wide v16, 0x3fe4cccccccccccdL    # 0.65

    cmpg-double v2, v10, v16

    if-gez v2, :cond_8

    .line 394
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_7

    .line 395
    invoke-static {v5}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 396
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    return-object v15

    .line 399
    :cond_7
    sget-boolean v2, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-static {v8, v2}, Lcom/feisha/chesshelper/chess/ChessUtil;->board2fenSimple(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v2

    .line 400
    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 401
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    return-object v2

    :cond_8
    add-int/lit8 v10, v3, 0x1

    move v3, v9

    const/4 v2, 0x3

    const/4 v5, 0x0

    move v9, v4

    move-object v4, v15

    goto/16 :goto_0

    .line 381
    :cond_9
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_a

    .line 382
    invoke-static {v5}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 383
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    return-object v15

    .line 386
    :cond_a
    sget-boolean v2, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-static {v8, v2}, Lcom/feisha/chesshelper/chess/ChessUtil;->board2fenSimple(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v2

    .line 387
    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 388
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    return-object v2

    :cond_b
    :goto_5
    move-object v15, v4

    .line 321
    const-string v2, "\u672a\u89c1\u68cb\u76d8"

    invoke-static {v2}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    .line 322
    invoke-virtual {v1}, Lorg/opencv/core/Mat;->release()V

    return-object v15
.end method

.method public stillFen(Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;
    .locals 5

    .line 104
    invoke-interface {p1}, Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;->next()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 105
    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 108
    invoke-virtual {p0, v0, p1, v2}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFen(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;Z)Ljava/lang/String;

    move-result-object v3

    .line 109
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_1

    .line 110
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 113
    :cond_1
    invoke-interface {p1}, Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;->next()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 117
    :cond_2
    invoke-virtual {p0, v0, p1, v2}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFen(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;Z)Ljava/lang/String;

    move-result-object p1

    .line 118
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_3

    .line 119
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 122
    :cond_3
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    return-object v3

    :cond_4
    return-object v1
.end method

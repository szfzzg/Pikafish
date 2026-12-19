.class public final Lcom/pikafish/xiangqi/CustomSkin;
.super Ljava/lang/Object;
.source "CustomSkin.java"


# static fields
.field private static final EXTS:[Ljava/lang/String;

.field private static final NAMES:[Ljava/lang/String;

.field private static final ROOT:Ljava/lang/String; = "/sdcard/Pikafish"

.field private static final ROOTS:[Ljava/lang/String;

.field private static final SETS:Ljava/lang/String; = "/sdcard/Pikafish/skins"

.field private static final SKIN:Ljava/lang/String; = "/sdcard/Pikafish/skin"

.field private static appPath:Ljava/lang/String;

.field private static bgBmp:Landroid/graphics/Bitmap;

.field private static boardBmp:Landroid/graphics/Bitmap;

.field public static cal:Z

.field public static calCell:F

.field public static calLeft:F

.field private static calPrefs:Z

.field public static calTop:F

.field private static ctx:Landroid/content/Context;

.field private static dirPath:Ljava/lang/String;

.field private static enabled:Z

.field private static lastCheck:J

.field private static loaded:Z

.field private static final paint:Landroid/graphics/Paint;

.field private static pieces:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final rect:Landroid/graphics/RectF;

.field private static selPath:Ljava/lang/String;

.field private static sets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private static statusView:Landroid/widget/TextView;

.field public static view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 32
    const-string v0, "rk ra rb rn rr rc rp bk ba bb bn br bc bp"

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->NAMES:[Ljava/lang/String;

    .line 33
    const-string v0, ".png .webp .jpg .jpeg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->EXTS:[Ljava/lang/String;

    .line 34
    const-string v0, "/storage/emulated/0/Pikafish/skins"

    const-string v1, "/storage/emulated/0/Pikafish/skin"

    const-string v2, "/sdcard/Pikafish/skins"

    const-string v3, "/sdcard/Pikafish/skin"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->ROOTS:[Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->pieces:Ljava/util/HashMap;

    .line 44
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 46
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->rect:Landroid/graphics/RectF;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->paint:Landroid/graphics/Paint;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    return-void
.end method

.method private static addSet(Ljava/util/ArrayList;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 170
    if-nez p1, :cond_0

    return-void

    .line 171
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 173
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 172
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 175
    :cond_2
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    return-void
.end method

.method public static bindStatus(Landroid/widget/TextView;)V
    .locals 0

    .line 370
    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->statusView:Landroid/widget/TextView;

    .line 371
    return-void
.end method

.method private static canon(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 161
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 163
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 164
    :catchall_0
    move-exception v0

    .line 165
    return-object p0
.end method

.method private static clearAll()V
    .locals 1

    .line 118
    const/4 v0, 0x0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->boardBmp:Landroid/graphics/Bitmap;

    .line 119
    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->bgBmp:Landroid/graphics/Bitmap;

    .line 120
    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    .line 121
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->pieces:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 122
    return-void
.end method

.method public static clearCal(Landroid/content/Context;)V
    .locals 1

    .line 527
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 528
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->saveCal(Landroid/content/Context;)V

    .line 529
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 530
    return-void
.end method

.method public static cycleSet()Ljava/lang/String;
    .locals 2

    .line 324
    :try_start_0
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 325
    sput-boolean v1, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 326
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V

    .line 328
    :cond_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 329
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 330
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    .line 331
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 332
    const-string v0, "\u6ca1\u627e\u5230\u76ae\u80a4\u5939"

    return-object v0

    .line 334
    :cond_1
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->setIndex()I

    move-result v0

    .line 335
    add-int/2addr v0, v1

    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    rem-int/2addr v0, v1

    .line 336
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 337
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->clearAll()V

    .line 338
    const/4 v1, 0x0

    sput-boolean v1, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    .line 339
    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->loadDir(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 340
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    .line 341
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V

    .line 343
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->setName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    goto :goto_0

    .line 344
    :catchall_0
    move-exception v0

    .line 345
    const/4 v0, 0x0

    .line 347
    :goto_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    .line 348
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 349
    return-object v0
.end method

.method private static doLoad()V
    .locals 2

    .line 282
    :try_start_0
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    if-nez v0, :cond_0

    return-void

    .line 283
    :cond_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    if-eqz v0, :cond_1

    return-void

    .line 284
    :cond_1
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 285
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 286
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 287
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->loadDir(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 289
    :cond_2
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 290
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-static {v1}, Lcom/pikafish/xiangqi/CustomSkin;->loadDir(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    .line 289
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 292
    :cond_4
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    if-eqz v0, :cond_5

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->loadDir(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 294
    :cond_5
    goto :goto_1

    .line 293
    :catchall_0
    move-exception v0

    .line 295
    :goto_1
    return-void
.end method

.method public static drawBackground(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 4

    .line 444
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->sync()V

    .line 446
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->bgBmp:Landroid/graphics/Bitmap;

    .line 447
    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 448
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 449
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 450
    if-lez v1, :cond_2

    if-gtz p1, :cond_1

    goto :goto_0

    .line 451
    :cond_1
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->rect:Landroid/graphics/RectF;

    int-to-float v1, v1

    int-to-float p1, p1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v1, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 452
    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 453
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 454
    const/4 v1, 0x0

    move-object v3, v1

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 456
    goto :goto_2

    .line 450
    :cond_2
    :goto_0
    return-void

    .line 447
    :cond_3
    :goto_1
    return-void

    .line 455
    :catchall_0
    move-exception p0

    .line 457
    :goto_2
    return-void
.end method

.method public static drawBoard(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/view/View;)Z
    .locals 5

    .line 460
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->sync()V

    .line 462
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->boardBmp:Landroid/graphics/Bitmap;

    .line 463
    if-eqz v1, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 464
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 465
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    .line 466
    if-lez v2, :cond_3

    if-gtz p2, :cond_1

    goto :goto_0

    .line 467
    :cond_1
    sget-object v3, Lcom/pikafish/xiangqi/CustomSkin;->rect:Landroid/graphics/RectF;

    int-to-float v2, v2

    int-to-float p2, p2

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v2, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 468
    if-nez p1, :cond_2

    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->paint:Landroid/graphics/Paint;

    .line 469
    :cond_2
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 470
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 471
    const/4 v2, 0x0

    move-object v4, v2

    check-cast v4, Landroid/graphics/Rect;

    invoke-virtual {p0, v1, v2, v3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 472
    return p2

    .line 466
    :cond_3
    :goto_0
    return v0

    .line 463
    :cond_4
    :goto_1
    return v0

    .line 473
    :catchall_0
    move-exception p0

    .line 474
    return v0
.end method

.method public static ensureCal(Landroid/content/Context;)V
    .locals 3

    .line 479
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->calPrefs:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_1

    .line 480
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->calPrefs:Z

    .line 482
    :try_start_0
    const-string v1, "pikafish_engine_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 483
    const-string v1, "cal_on"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 484
    const-string v1, "cal_cell"

    const v2, 0x3de147ae    # 0.11f

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    .line 485
    const-string v1, "cal_left"

    const/high16 v2, 0x3d800000    # 0.0625f

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    .line 486
    const-string v1, "cal_top"

    const v2, 0x3e6147ae    # 0.22f

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    .line 487
    const-string v1, "skin_on"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 488
    const-string v0, "skin_set"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    goto :goto_0

    .line 489
    :catchall_0
    move-exception p0

    .line 491
    :goto_0
    return-void

    .line 479
    :cond_1
    :goto_1
    return-void
.end method

.method private static find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 7

    .line 125
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 126
    :cond_0
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->EXTS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 127
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 128
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v5

    .line 126
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 130
    :cond_2
    return-object v0

    .line 125
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static hasPerm(Landroid/content/Context;)Z
    .locals 2

    .line 100
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 102
    :cond_0
    nop

    .line 103
    :try_start_0
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 104
    :catchall_0
    move-exception p0

    .line 105
    return v0
.end method

.method private static hitsIn(Ljava/io/File;)I
    .locals 5

    .line 381
    nop

    .line 382
    const-string v0, "board"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 383
    :goto_0
    const-string v2, "back"

    invoke-static {p0, v2}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 384
    :cond_1
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->NAMES:[Ljava/lang/String;

    array-length v3, v2

    :goto_1
    if-ge v1, v3, :cond_3

    aget-object v4, v2, v1

    invoke-static {p0, v4}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    add-int/lit8 v0, v0, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 385
    :cond_3
    return v0
.end method

.method public static importFrom(Landroid/content/Context;Landroid/content/Intent;)I
    .locals 6

    .line 577
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 578
    :cond_0
    nop

    .line 580
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 581
    if-nez v2, :cond_1

    return v0

    .line 582
    :cond_1
    new-instance v3, Ljava/io/File;

    const-string v4, "skin"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 583
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 584
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    .line 585
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 586
    const/4 v4, 0x1

    if-eqz v2, :cond_5

    .line 587
    move p1, v0

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v0, v5, :cond_4

    .line 588
    invoke-virtual {v2, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    .line 589
    if-nez v5, :cond_2

    move-object v5, v1

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 590
    :goto_1
    if-eqz v5, :cond_3

    invoke-static {p0, v5, v3}, Lcom/pikafish/xiangqi/CustomSkin;->importOne(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_3

    add-int/lit8 p1, p1, 0x1

    .line 587
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    move v0, p1

    goto :goto_2

    .line 601
    :catchall_0
    move-exception p0

    move v0, p1

    goto :goto_3

    .line 593
    :cond_5
    :try_start_2
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 594
    if-eqz p1, :cond_6

    invoke-static {p0, p1, v3}, Lcom/pikafish/xiangqi/CustomSkin;->importOne(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_6

    move v0, v4

    .line 596
    :cond_6
    :goto_2
    if-lez v0, :cond_7

    .line 597
    sput-boolean v4, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 598
    sget-object p0, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    .line 599
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 602
    :cond_7
    goto :goto_3

    .line 601
    :catchall_1
    move-exception p0

    .line 603
    :goto_3
    return v0

    .line 577
    :cond_8
    :goto_4
    return v0
.end method

.method private static importOne(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Z
    .locals 7

    .line 541
    nop

    .line 542
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 543
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 545
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 546
    const-string v3, "_display_name"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 547
    if-ltz v3, :cond_0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 550
    :cond_0
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 551
    goto :goto_0

    .line 550
    :catchall_0
    move-exception p0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 551
    throw p0

    .line 553
    :cond_1
    :goto_0
    if-nez v2, :cond_2

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    .line 554
    :cond_2
    if-nez v2, :cond_3

    return v0

    .line 555
    :cond_3
    const/16 v1, 0x2f

    invoke-virtual {v2, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 556
    const/4 v3, 0x1

    if-ltz v1, :cond_4

    add-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 557
    :cond_4
    const/16 v1, 0x2e

    invoke-virtual {v2, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 558
    if-lez v1, :cond_5

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 559
    :cond_5
    invoke-static {v2}, Lcom/pikafish/xiangqi/CustomSkin;->normName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 560
    if-nez v1, :cond_6

    return v0

    .line 561
    :cond_6
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 562
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 563
    if-nez p0, :cond_7

    return v0

    .line 564
    :cond_7
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 565
    const/16 p2, 0x2000

    new-array p2, p2, [B

    .line 567
    :goto_1
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_8

    invoke-virtual {p1, p2, v0, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 568
    :cond_8
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 569
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 570
    return v3

    .line 571
    :catchall_1
    move-exception p0

    .line 572
    return v0
.end method

.method public static isEnabled()Z
    .locals 1

    .line 114
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    return v0
.end method

.method public static isLoaded()Z
    .locals 1

    .line 110
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    return v0
.end method

.method public static key(Ljava/lang/String;)C
    .locals 2

    .line 422
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 423
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x62

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    :goto_0
    return v0
.end method

.method public static listSets()[Ljava/lang/String;
    .locals 6

    .line 229
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 230
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 231
    add-int/lit8 v1, v0, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 232
    const-string v2, "\u4f7f\u7528\u5185\u7f6e\uff08\u539f\u7248\u68cb\u5b50 / \u68cb\u76d8 / \u80cc\u666f\uff09"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 233
    :goto_0
    if-ge v3, v0, :cond_0

    .line 234
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 235
    add-int/lit8 v3, v3, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/pikafish/xiangqi/CustomSkin;->setName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u3000\u547d\u4e2d "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2}, Lcom/pikafish/xiangqi/CustomSkin;->hitsIn(Ljava/io/File;)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/16"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    goto :goto_0

    .line 237
    :cond_0
    return-object v1
.end method

.method private static loadDir(Ljava/io/File;)Z
    .locals 8

    .line 135
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 136
    :cond_0
    :try_start_0
    const-string v1, "board"

    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 137
    if-nez v1, :cond_1

    return v0

    .line 138
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 139
    if-nez v1, :cond_2

    return v0

    .line 140
    :cond_2
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->pieces:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 141
    sput-object v1, Lcom/pikafish/xiangqi/CustomSkin;->boardBmp:Landroid/graphics/Bitmap;

    .line 142
    const/4 v1, 0x0

    sput-object v1, Lcom/pikafish/xiangqi/CustomSkin;->bgBmp:Landroid/graphics/Bitmap;

    .line 143
    const/4 v1, 0x1

    sput-boolean v1, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    .line 144
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    .line 145
    const-string v2, "back"

    invoke-static {p0, v2}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 146
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/CustomSkin;->bgBmp:Landroid/graphics/Bitmap;

    .line 147
    :cond_3
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->NAMES:[Ljava/lang/String;

    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_6

    aget-object v5, v2, v4

    .line 148
    invoke-static {p0, v5}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    .line 149
    if-nez v6, :cond_4

    goto :goto_1

    .line 150
    :cond_4
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 151
    if-nez v6, :cond_5

    goto :goto_1

    .line 152
    :cond_5
    sget-object v7, Lcom/pikafish/xiangqi/CustomSkin;->pieces:Ljava/util/HashMap;

    invoke-static {v5}, Lcom/pikafish/xiangqi/CustomSkin;->key(Ljava/lang/String;)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-virtual {v7, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 154
    :cond_6
    return v1

    .line 155
    :catchall_0
    move-exception p0

    .line 156
    return v0
.end method

.method public static mkAppDir()V
    .locals 3

    .line 79
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 80
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 81
    if-eqz v0, :cond_0

    .line 82
    new-instance v1, Ljava/io/File;

    const-string v2, "skin"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 84
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    .line 87
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pikafish/skin"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 88
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pikafish/skins"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 89
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pikafish/\u76ae\u80a4\u8bf4\u660e.txt"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 91
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 92
    const-string v0, "\u76ae\u80a4\u56fe\u653e\u6cd5\uff1a\n1. \u6bcf\u4e00\u5957\u653e\u4e00\u4e2a\u6587\u4ef6\u5939\uff0c\u4f8b\u5982 \u5185\u90e8\u5b58\u50a8/Pikafish/skin/\u6728\u7eb9/ \u6216 Pikafish/skins/\u6728\u7eb9/ \u3002\n2. \u6bcf\u5957 16 \u5f20\uff1aboard\u3001back \u52a0 rk ra rb rn rr rc rp bk ba bb bn br bc bp\u3002\n3. \u540e\u7f00 .png / .webp / .jpg \u5747\u53ef\uff0c\u540d\u5b57\u4e0d\u533a\u5206\u5927\u5c0f\u5199\u3002\n4. app \u91cc\u70b9\u300c\u9009\u62e9\u81ea\u5b9a\u4e49\u76ae\u80a4\u300d\u4f1a\u5217\u51fa\u6240\u6709\u5b50\u6587\u4ef6\u5939\uff0c\u76f4\u63a5\u9009\u3002\n5. \u4e00\u5b9a\u8981\u5148\u7ed9\u300c\u5b58\u50a8\u300d\u6743\u9650\u3002\n"

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 93
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :cond_1
    goto :goto_0

    .line 95
    :catchall_0
    move-exception v0

    .line 97
    :goto_0
    return-void
.end method

.method public static normName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 427
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 428
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 429
    const-string v1, "board"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ".png"

    if-nez v1, :cond_3

    const-string v1, "back"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 430
    :cond_1
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->NAMES:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 431
    :cond_2
    return-object v0

    .line 429
    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static piece(C)Landroid/graphics/Bitmap;
    .locals 2

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->sync()V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->pieces:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static primeCal()V
    .locals 3

    .line 510
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-nez v0, :cond_0

    return-void

    .line 511
    :cond_0
    invoke-virtual {v0}, Lcom/pikafish/xiangqi/BoardView;->calSnapshot()[F

    move-result-object v0

    .line 512
    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    goto :goto_0

    .line 513
    :cond_1
    const/4 v1, 0x0

    aget v1, v0, v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    .line 514
    const/4 v1, 0x1

    aget v1, v0, v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    .line 515
    const/4 v1, 0x2

    aget v0, v0, v1

    sput v0, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    goto :goto_1

    .line 512
    :cond_2
    :goto_0
    return-void

    .line 516
    :catchall_0
    move-exception v0

    .line 518
    :goto_1
    return-void
.end method

.method public static probeDir()Ljava/lang/String;
    .locals 3

    .line 390
    const-string v0, "/sdcard/Pikafish/skin"

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 391
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "/sdcard/Pikafish/skin\uff08\u6253\u4e0d\u5f00\uff1a\u6ca1\u5b58\u50a8\u6743\u9650\uff0c\u6216\u76ee\u5f55\u6ca1\u5efa\u6210\uff09"

    return-object v0

    .line 392
    :cond_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 393
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "/sdcard/Pikafish/skin\uff08\u80fd\u6253\u5f00\uff0c\u4f46\u6ca1\u627e\u5230\u5e26 board \u56fe\u7684\u6587\u4ef6\u5939\uff09"

    return-object v0

    .line 394
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u627e\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5957\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 395
    :catchall_0
    move-exception v0

    .line 396
    const-string v0, "/sdcard/Pikafish/skin\uff08\u8bfb\u53d6\u5931\u8d25\uff09"

    return-object v0
.end method

.method public static refresh()V
    .locals 1

    .line 364
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/BoardView;->relayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    :cond_0
    goto :goto_0

    .line 365
    :catchall_0
    move-exception v0

    .line 367
    :goto_0
    return-void
.end method

.method private static refreshSets()V
    .locals 11

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    :try_start_0
    sget-object v3, Lcom/pikafish/xiangqi/CustomSkin;->ROOTS:[Ljava/lang/String;

    array-length v4, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "board"

    if-ge v2, v4, :cond_6

    .line 182
    :try_start_1
    new-instance v4, Ljava/io/File;

    aget-object v3, v3, v2

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 183
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_3

    .line 184
    :cond_0
    invoke-static {v4, v5}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {v0, v4}, Lcom/pikafish/xiangqi/CustomSkin;->addSet(Ljava/util/ArrayList;Ljava/io/File;)V

    .line 185
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 186
    if-nez v3, :cond_2

    goto :goto_3

    .line 187
    :cond_2
    array-length v6, v3

    new-array v6, v6, [Ljava/lang/String;

    .line 188
    nop

    .line 189
    move v7, v1

    move v8, v7

    :goto_1
    array-length v9, v3

    if-ge v7, v9, :cond_4

    .line 190
    aget-object v9, v3, v7

    .line 191
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-static {v9, v5}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 192
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v8

    .line 193
    add-int/lit8 v8, v8, 0x1

    .line 189
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 196
    :cond_4
    invoke-static {v6, v1, v8}, Ljava/util/Arrays;->sort([Ljava/lang/Object;II)V

    .line 197
    move v3, v1

    :goto_2
    if-ge v3, v8, :cond_5

    .line 198
    new-instance v5, Ljava/io/File;

    aget-object v7, v6, v3

    invoke-direct {v5, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lcom/pikafish/xiangqi/CustomSkin;->addSet(Ljava/util/ArrayList;Ljava/io/File;)V

    .line 197
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 181
    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 201
    :cond_6
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 202
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 203
    invoke-static {v1, v5}, Lcom/pikafish/xiangqi/CustomSkin;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/CustomSkin;->addSet(Ljava/util/ArrayList;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 206
    :cond_7
    goto :goto_4

    .line 205
    :catchall_0
    move-exception v1

    .line 207
    :goto_4
    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    .line 208
    return-void
.end method

.method public static reload()V
    .locals 2

    .line 309
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->mkAppDir()V

    .line 310
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->clearAll()V

    .line 311
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    .line 312
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/pikafish/xiangqi/CustomSkin;->lastCheck:J

    .line 314
    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->doLoad()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 316
    goto :goto_0

    .line 315
    :catchall_0
    move-exception v0

    .line 317
    :goto_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    .line 318
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 319
    return-void
.end method

.method public static saveCal(Landroid/content/Context;)V
    .locals 0

    .line 521
    if-nez p0, :cond_0

    return-void

    .line 522
    :cond_0
    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    .line 523
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V

    .line 524
    return-void
.end method

.method private static savePrefs()V
    .locals 3

    .line 495
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 496
    :cond_0
    const-string v1, "pikafish_engine_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 497
    const-string v1, "skin_on"

    sget-boolean v2, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 498
    const-string v1, "skin_set"

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 499
    const-string v1, "cal_on"

    sget-boolean v2, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 500
    const-string v1, "cal_cell"

    sget v2, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 501
    const-string v1, "cal_left"

    sget v2, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 502
    const-string v1, "cal_top"

    sget v2, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 505
    goto :goto_0

    .line 504
    :catchall_0
    move-exception v0

    .line 506
    :goto_0
    return-void
.end method

.method public static selectSetIndex(I)V
    .locals 2

    .line 242
    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 243
    if-gtz p0, :cond_0

    .line 244
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->useBuiltin()V

    .line 245
    return-void

    .line 247
    :cond_0
    const/4 v0, 0x1

    sub-int/2addr p0, v0

    .line 248
    if-ltz p0, :cond_3

    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p0, v1, :cond_1

    goto :goto_0

    .line 249
    :cond_1
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    .line 250
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->clearAll()V

    .line 251
    const/4 v1, 0x0

    sput-boolean v1, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    .line 252
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->loadDir(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 253
    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 254
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->selPath:Ljava/lang/String;

    .line 255
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    :cond_2
    goto :goto_1

    .line 248
    :cond_3
    :goto_0
    return-void

    .line 257
    :catchall_0
    move-exception p0

    .line 259
    :goto_1
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    .line 260
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 261
    return-void
.end method

.method public static setCalPart(IF)V
    .locals 1

    .line 533
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 534
    if-nez p0, :cond_0

    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    goto :goto_0

    .line 535
    :cond_0
    if-ne p0, v0, :cond_1

    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    goto :goto_0

    .line 536
    :cond_1
    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    .line 537
    :goto_0
    return-void
.end method

.method public static setCtx(Landroid/content/Context;)V
    .locals 3

    .line 63
    sput-object p0, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    .line 65
    if-nez p0, :cond_0

    return-void

    .line 66
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 67
    if-eqz v0, :cond_1

    .line 68
    new-instance v1, Ljava/io/File;

    const-string v2, "skin"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 70
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    .line 72
    :cond_1
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->ensureCal(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    goto :goto_0

    .line 73
    :catchall_0
    move-exception p0

    .line 75
    :goto_0
    return-void
.end method

.method private static setIndex()I
    .locals 4

    .line 211
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 212
    :cond_0
    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 213
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 214
    sget-object v3, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 213
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 216
    :cond_2
    return v1
.end method

.method private static setName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 220
    if-nez p0, :cond_0

    const-string p0, "?"

    return-object p0

    .line 221
    :cond_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/sdcard/Pikafish/skin"

    invoke-static {v1}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u76ae\u80a4\u5939\u6839\u76ee\u5f55 (Pikafish/skin)"

    return-object p0

    .line 222
    :cond_1
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/sdcard/Pikafish/skins"

    invoke-static {v1}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "\u591a\u5957\u76ee\u5f55\u6839 (Pikafish/skins)"

    return-object p0

    .line 223
    :cond_2
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->appPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/pikafish/xiangqi/CustomSkin;->canon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "\u5df2\u5bfc\u5165"

    return-object p0

    .line 224
    :cond_3
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 225
    if-ltz v0, :cond_4

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method public static showPicker(Landroid/content/Context;)V
    .locals 3

    .line 264
    if-nez p0, :cond_0

    return-void

    .line 266
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->listSets()[Ljava/lang/String;

    move-result-object v0

    .line 267
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 268
    const-string v0, "\u6ca1\u627e\u5230\u76ae\u80a4\u6587\u4ef6\u5939\u3002\u5f80\u8fd9\u91cc\u653e\uff1a\n\u5185\u90e8\u5b58\u50a8/Pikafish/skin/\u5957\u540d/\n\uff08\u6bcf\u5957 16 \u5f20\u56fe\uff09"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 269
    return-void

    .line 271
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u62e9\u76ae\u80a4\uff08\u5171 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " \u5957\uff09"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v1, Lcom/pikafish/xiangqi/CustomSkin$1;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/CustomSkin$1;-><init>()V

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/DialogInterface$OnClickListener;

    .line 275
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    goto :goto_0

    .line 276
    :catchall_0
    move-exception p0

    .line 278
    :goto_0
    return-void
.end method

.method public static status()Ljava/lang/String;
    .locals 5

    .line 401
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    if-nez v0, :cond_0

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f53\u524d\uff1a\u4f7f\u7528\u5185\u7f6e\u68cb\u5b50 / \u68cb\u76d8 / \u80cc\u666f\uff08\u70b9\u300c\u9009\u62e9\u81ea\u5b9a\u4e49\u76ae\u80a4\u300d\u53ef\u518d\u5f00\u542f\uff09\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->probeDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 404
    :cond_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 405
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refreshSets()V

    .line 406
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->setIndex()I

    move-result v0

    .line 407
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 408
    const-string v2, "\u5f53\u524d\u5957\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    invoke-static {v3}, Lcom/pikafish/xiangqi/CustomSkin;->setName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 409
    const-string v2, "\u3000\u547d\u4e2d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/pikafish/xiangqi/CustomSkin;->dirPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/pikafish/xiangqi/CustomSkin;->hitsIn(Ljava/io/File;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/16 \u5f20"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v3, " \u5957"

    const/4 v4, 0x1

    if-le v2, v4, :cond_1

    if-ltz v0, :cond_1

    const-string v2, "\u3000\u7b2c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/2addr v0, v4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 411
    :cond_1
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v4, :cond_2

    const-string v0, "\u3000\u5171 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->sets:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    :cond_2
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 414
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 415
    const-string v1, "\u5b58\u50a8\u6743\u9650\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/pikafish/xiangqi/CustomSkin;->hasPerm(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "\u5df2\u7ed9\u4e88"

    goto :goto_1

    :cond_4
    const-string v2, "\u672a\u7ed9\u4e88\uff0c\u70b9\u4e0b\u9762\u300c\u5b58\u50a8\u6743\u9650\u8bbe\u7f6e\u300d\u624b\u52a8\u5f00\u542f"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    const-string v1, "\n\u76ee\u5f55\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->probeDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    const-string v1, "\n\u6bcf\u4e00\u5957\u653e\u4e00\u4e2a\u6587\u4ef6\u5939\uff0c\u5982 Pikafish/skin/\u6728\u7eb9/\u3002\u653e\u597d\u540e\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u9009\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static sync()V
    .locals 6

    .line 298
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 300
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 301
    sget-wide v2, Lcom/pikafish/xiangqi/CustomSkin;->lastCheck:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 302
    :cond_1
    sput-wide v0, Lcom/pikafish/xiangqi/CustomSkin;->lastCheck:J

    .line 303
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->doLoad()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    goto :goto_0

    .line 304
    :catchall_0
    move-exception v0

    .line 306
    :goto_0
    return-void

    .line 298
    :cond_2
    :goto_1
    return-void
.end method

.method public static updateStatus()V
    .locals 2

    .line 375
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->statusView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->status()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 377
    :cond_0
    goto :goto_0

    .line 376
    :catchall_0
    move-exception v0

    .line 378
    :goto_0
    return-void
.end method

.method public static useBuiltin()V
    .locals 3

    .line 353
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->enabled:Z

    .line 354
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->clearAll()V

    .line 355
    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->loaded:Z

    .line 356
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/pikafish/xiangqi/CustomSkin;->lastCheck:J

    .line 357
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->savePrefs()V

    .line 358
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    .line 359
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 360
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->ctx:Landroid/content/Context;

    if-nez v0, :cond_0

    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :cond_0
    const-string v1, "\u5df2\u5207\u56de\u5185\u7f6e\u5916\u89c2"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

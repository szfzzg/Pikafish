.class public final Lcom/pikafish/xiangqi/Cal;
.super Ljava/lang/Object;
.source "Cal.java"


# static fields
.field public static final CELL:I = 0x2

.field public static final LEFT:I = 0x0

.field public static final PREFS:Ljava/lang/String; = "pikafish_engine_settings"

.field public static final TOP:I = 0x1

.field private static appCtx:Landroid/content/Context;

.field private static final bars:[Landroid/widget/SeekBar;

.field public static grid:Z

.field private static gridButton:Landroid/widget/Button;

.field private static final labels:[Landroid/widget/TextView;

.field public static on:Z

.field private static panel:Landroid/widget/LinearLayout;

.field private static prefsLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->on:Z

    .line 25
    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->grid:Z

    .line 27
    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->prefsLoaded:Z

    .line 28
    const/4 v0, 0x0

    sput-object v0, Lcom/pikafish/xiangqi/Cal;->appCtx:Landroid/content/Context;

    .line 29
    sput-object v0, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    .line 30
    const/4 v1, 0x3

    new-array v2, v1, [Landroid/widget/SeekBar;

    sput-object v2, Lcom/pikafish/xiangqi/Cal;->bars:[Landroid/widget/SeekBar;

    .line 31
    new-array v1, v1, [Landroid/widget/TextView;

    sput-object v1, Lcom/pikafish/xiangqi/Cal;->labels:[Landroid/widget/TextView;

    .line 32
    sput-object v0, Lcom/pikafish/xiangqi/Cal;->gridButton:Landroid/widget/Button;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;I)I
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100()V
    .locals 0

    .line 18
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->syncGrid()V

    return-void
.end method

.method public static addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 4

    .line 231
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 235
    :cond_0
    sput-object p0, Lcom/pikafish/xiangqi/Cal;->appCtx:Landroid/content/Context;

    .line 237
    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->load(Landroid/content/Context;)V

    .line 238
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 239
    const-string v1, "\u68cb\u5b50\u68cb\u76d8\u6821\u51c6"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 240
    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTextSize(IF)V

    const v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 241
    new-instance v1, Lcom/pikafish/xiangqi/Cal$1;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/Cal$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 246
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    goto :goto_0

    .line 247
    :catchall_0
    move-exception p1

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6821\u51c6\u5165\u53e3\u521b\u5efa\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 250
    :goto_0
    return-void

    .line 232
    :cond_1
    :goto_1
    const-string p1, "\u6821\u51c6\u5165\u53e3\u521b\u5efa\u5931\u8d25"

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 233
    return-void
.end method

.method private static build(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 16

    .line 345
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 346
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    const v2, -0x11ebeef3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 348
    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 349
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 351
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 352
    const-string v3, "\u68cb\u5b50 / \u68cb\u76d8\u6821\u51c6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    const/high16 v3, 0x41700000    # 15.0f

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 354
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 355
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 356
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 359
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 360
    const v6, -0x29364a

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 361
    const-string v6, "\u300c\u2212\u300d\u300c+\u300d\u6bcf\u6b21\u79fb\u52a8 1 \u50cf\u7d20\uff1b\u5f00\u53c2\u8003\u7f51\u683c\u7ebf\u53ef\u76f4\u63a5\u5bf9\u7740\u7f51\u683c\u8c03\uff0c\u5bf9\u9f50\u540e\u518d\u5173\u6389\u3002"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    const/16 v10, 0x28

    if-ge v6, v7, :cond_0

    .line 365
    nop

    .line 366
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 367
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 368
    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 370
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 371
    invoke-virtual {v12, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 372
    const v13, -0xf1928

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 373
    invoke-static {v6}, Lcom/pikafish/xiangqi/Cal;->get(I)F

    move-result v13

    invoke-static {v6, v13}, Lcom/pikafish/xiangqi/Cal;->label(IF)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    sget-object v13, Lcom/pikafish/xiangqi/Cal;->labels:[Landroid/widget/TextView;

    aput-object v12, v13, v6

    .line 375
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x60

    invoke-static {v0, v14}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v13, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    const-string v12, "\u2212"

    invoke-static {v0, v12, v11}, Lcom/pikafish/xiangqi/Cal;->makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v12

    .line 378
    new-instance v13, Lcom/pikafish/xiangqi/Cal$3;

    invoke-direct {v13, v6, v0}, Lcom/pikafish/xiangqi/Cal$3;-><init>(ILandroid/content/Context;)V

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2c

    invoke-static {v0, v14}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v10}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v13, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    new-instance v5, Landroid/widget/SeekBar;

    invoke-direct {v5, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 386
    const/16 v12, 0x3e8

    invoke-virtual {v5, v12}, Landroid/widget/SeekBar;->setMax(I)V

    .line 387
    invoke-static {v6}, Lcom/pikafish/xiangqi/Cal;->progressOf(I)I

    move-result v12

    invoke-virtual {v5, v12}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 388
    sget-object v12, Lcom/pikafish/xiangqi/Cal;->bars:[Landroid/widget/SeekBar;

    aput-object v5, v12, v6

    .line 389
    new-instance v12, Lcom/pikafish/xiangqi/Cal$4;

    invoke-direct {v12, v6, v0}, Lcom/pikafish/xiangqi/Cal$4;-><init>(ILandroid/content/Context;)V

    invoke-virtual {v5, v12}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 401
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v2, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    const-string v5, "+"

    invoke-static {v0, v5, v11}, Lcom/pikafish/xiangqi/Cal;->makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 404
    new-instance v8, Lcom/pikafish/xiangqi/Cal$5;

    invoke-direct {v8, v6, v0}, Lcom/pikafish/xiangqi/Cal$5;-><init>(ILandroid/content/Context;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 409
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v14}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v10}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-direct {v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 412
    invoke-static {v0, v4}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 413
    invoke-virtual {v1, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    add-int/lit8 v6, v6, 0x1

    const/high16 v5, 0x41300000    # 11.0f

    goto/16 :goto_0

    .line 416
    :cond_0
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 417
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 419
    sget-boolean v5, Lcom/pikafish/xiangqi/Cal;->grid:Z

    if-eqz v5, :cond_1

    const-string v5, "\u53c2\u8003\u7f51\u683c\u7ebf\uff1a\u5f00"

    goto :goto_1

    :cond_1
    const-string v5, "\u53c2\u8003\u7f51\u683c\u7ebf\uff1a\u5173"

    :goto_1
    const/16 v6, 0xb

    invoke-static {v0, v5, v6}, Lcom/pikafish/xiangqi/Cal;->makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    sput-object v5, Lcom/pikafish/xiangqi/Cal;->gridButton:Landroid/widget/Button;

    .line 420
    new-instance v7, Lcom/pikafish/xiangqi/Cal$6;

    invoke-direct {v7, v0}, Lcom/pikafish/xiangqi/Cal$6;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 432
    sget-object v5, Lcom/pikafish/xiangqi/Cal;->gridButton:Landroid/widget/Button;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v10}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-direct {v7, v2, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    const-string v5, "\u6062\u590d\u81ea\u52a8\u5bf9\u9f50"

    invoke-static {v0, v5, v6}, Lcom/pikafish/xiangqi/Cal;->makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 435
    new-instance v7, Lcom/pikafish/xiangqi/Cal$7;

    invoke-direct {v7, v0}, Lcom/pikafish/xiangqi/Cal$7;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 441
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v10}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-direct {v7, v2, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 442
    const/4 v11, 0x6

    invoke-static {v0, v11}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 443
    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    const-string v5, "\u6536\u8d77\u9762\u677f"

    invoke-static {v0, v5, v6}, Lcom/pikafish/xiangqi/Cal;->makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 446
    new-instance v6, Lcom/pikafish/xiangqi/Cal$8;

    invoke-direct {v6}, Lcom/pikafish/xiangqi/Cal$8;-><init>()V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v10}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 452
    invoke-static {v0, v11}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 453
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 456
    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/pikafish/xiangqi/Cal;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 457
    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    return-object v1
.end method

.method private static bv()Landroid/view/View;
    .locals 1

    .line 74
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    return-object v0
.end method

.method public static closePanel()V
    .locals 2

    .line 300
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 301
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 302
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    .line 303
    check-cast v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 305
    :cond_1
    const/4 v0, 0x0

    sput-object v0, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 307
    goto :goto_0

    .line 306
    :catchall_0
    move-exception v0

    .line 308
    :goto_0
    return-void
.end method

.method private static dismissSettings(Landroid/content/Context;)V
    .locals 2

    .line 256
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "settingsDialog"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 257
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 258
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 259
    instance-of v0, p0, Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 260
    check-cast p0, Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    :cond_0
    goto :goto_0

    .line 262
    :catchall_0
    move-exception p0

    .line 264
    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 99
    nop

    .line 101
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    goto :goto_0

    .line 102
    :catchall_0
    move-exception p0

    const/high16 p0, 0x40400000    # 3.0f

    .line 104
    :goto_0
    int-to-float p1, p1

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static drawGrid(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 15

    .line 464
    move-object/from16 v7, p1

    if-eqz p0, :cond_3

    if-eqz v7, :cond_3

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto/16 :goto_3

    .line 465
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Paint;->getColor()I

    move-result v8

    .line 466
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v9

    .line 467
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v10

    .line 469
    :try_start_0
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    const v0, 0x3ca3d70a    # 0.02f

    mul-float v0, v0, p2

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 471
    const v0, -0x33ff1a01    # -3.3789948E7f

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 472
    const/4 v0, 0x0

    const/4 v11, 0x0

    :goto_0
    const/16 v1, 0x8

    const/high16 v12, 0x41100000    # 9.0f

    if-gt v11, v1, :cond_1

    .line 473
    int-to-float v1, v11

    mul-float v1, v1, p2

    add-float v4, p3, v1

    .line 474
    mul-float v1, p2, v12

    add-float v5, p4, v1

    move-object v1, p0

    move v2, v4

    move/from16 v3, p4

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 472
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 476
    :cond_1
    nop

    :goto_1
    const/16 v1, 0x9

    if-gt v0, v1, :cond_2

    .line 477
    int-to-float v1, v0

    mul-float v1, v1, p2

    add-float v5, p4, v1

    .line 478
    const/high16 v1, 0x41000000    # 8.0f

    mul-float v1, v1, p2

    add-float v4, p3, v1

    move-object v1, p0

    move/from16 v2, p3

    move v3, v5

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 476
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 480
    :cond_2
    const/high16 v0, 0x40400000    # 3.0f

    mul-float v0, v0, p2

    add-float v0, p3, v0

    .line 481
    const/high16 v1, 0x40a00000    # 5.0f

    mul-float v1, v1, p2

    add-float v11, p3, v1

    .line 482
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v1, v1, p2

    add-float v13, p4, v1

    .line 483
    const/high16 v1, 0x40e00000    # 7.0f

    mul-float v1, v1, p2

    add-float v14, p4, v1

    .line 484
    mul-float v1, p2, v12

    add-float v12, p4, v1

    .line 485
    move-object v1, p0

    move v2, v0

    move/from16 v3, p4

    move v4, v11

    move v5, v13

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 486
    move-object v1, p0

    move v2, v11

    move/from16 v3, p4

    move v4, v0

    move v5, v13

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 487
    move-object v1, p0

    move v2, v0

    move v3, v14

    move v4, v11

    move v5, v12

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 488
    move-object v1, p0

    move v2, v11

    move v3, v14

    move v4, v0

    move v5, v12

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 489
    :catchall_0
    move-exception v0

    .line 491
    :goto_2
    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 492
    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 493
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 494
    nop

    .line 495
    return-void

    .line 464
    :cond_3
    :goto_3
    return-void
.end method

.method public static get(I)F
    .locals 1

    .line 52
    if-nez p0, :cond_0

    sget p0, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    return p0

    .line 53
    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    sget p0, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    return p0

    .line 54
    :cond_1
    sget p0, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    return p0
.end method

.method public static label(IF)Ljava/lang/String;
    .locals 2

    .line 94
    if-nez p0, :cond_0

    const-string v0, "\u5de6\u8fb9\u8ddd"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string v0, "\u4e0a\u8fb9\u8ddd"

    goto :goto_0

    :cond_1
    const-string v0, "\u683c\u5b50\u5927\u5c0f"

    .line 95
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Cal;->pixelsOf(IF)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "px"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static load(Landroid/content/Context;)V
    .locals 3

    .line 118
    if-eqz p0, :cond_0

    sput-object p0, Lcom/pikafish/xiangqi/Cal;->appCtx:Landroid/content/Context;

    .line 119
    :cond_0
    sget-boolean v0, Lcom/pikafish/xiangqi/Cal;->prefsLoaded:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    .line 120
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->prefsLoaded:Z

    .line 122
    :try_start_0
    const-string v0, "pikafish_engine_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 123
    const-string v0, "cal_on"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 124
    const-string v2, "cal_grid"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/pikafish/xiangqi/Cal;->grid:Z

    .line 125
    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 126
    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->on:Z

    .line 127
    const-string v0, "cal_left"

    const/high16 v1, 0x3d800000    # 0.0625f

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    .line 128
    const-string v0, "cal_top"

    const v1, 0x3e6147ae    # 0.22f

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    .line 129
    const-string v0, "cal_cell"

    const v1, 0x3de147ae    # 0.11f

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    sput p0, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    goto :goto_0

    .line 130
    :catchall_0
    move-exception p0

    .line 132
    :goto_0
    return-void

    .line 119
    :cond_2
    :goto_1
    return-void
.end method

.method private static makeBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;
    .locals 1

    .line 336
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 337
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 338
    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 339
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 340
    const p0, -0x1000000

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setTextColor(I)V

    .line 341
    return-object v0
.end method

.method public static max(I)F
    .locals 1

    .line 46
    if-nez p0, :cond_0

    const p0, 0x3ecccccd    # 0.4f

    return p0

    .line 47
    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const p0, 0x3f19999a    # 0.6f

    return p0

    .line 48
    :cond_1
    const p0, 0x3e4ccccd    # 0.2f

    return p0
.end method

.method public static min(I)F
    .locals 2

    .line 40
    const v0, -0x41b33333    # -0.2f

    if-nez p0, :cond_0

    return v0

    .line 41
    :cond_0
    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v0

    .line 42
    :cond_1
    const p0, 0x3d4ccccd    # 0.05f

    return p0
.end method

.method public static nudge(IILandroid/content/Context;)V
    .locals 2

    .line 175
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->get(I)F

    move-result v0

    int-to-float p1, p1

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->step(I)F

    move-result v1

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    invoke-static {p0, v0, p2}, Lcom/pikafish/xiangqi/Cal;->set(IFLandroid/content/Context;)V

    .line 176
    return-void
.end method

.method public static openPanel(Landroid/content/Context;)V
    .locals 7

    .line 268
    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->load(Landroid/content/Context;)V

    .line 269
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    .line 270
    if-nez v0, :cond_0

    .line 271
    const-string v0, "\u68cb\u76d8\u89c6\u56fe\u8fd8\u6ca1\u51c6\u5907\u597d"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 272
    return-void

    .line 274
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 275
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-nez v2, :cond_1

    .line 276
    const-string v0, "\u627e\u4e0d\u5230\u68cb\u76d8\u5bb9\u5668"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 277
    return-void

    .line 279
    :cond_1
    check-cast v1, Landroid/widget/LinearLayout;

    .line 280
    sget-object v2, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, v1, :cond_2

    .line 281
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->dismissSettings(Landroid/content/Context;)V

    .line 282
    invoke-static {v1, v0}, Lcom/pikafish/xiangqi/Cal;->scrollToBoard(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 283
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->syncAll()V

    .line 284
    return-void

    .line 286
    :cond_2
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->dismissSettings(Landroid/content/Context;)V

    .line 287
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->build(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    .line 288
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 289
    sget-object v3, Lcom/pikafish/xiangqi/Cal;->panel:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 290
    sget-boolean v2, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    if-nez v2, :cond_3

    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->primeFromBoard()V

    .line 291
    :cond_3
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->syncAll()V

    .line 292
    invoke-static {v1, v0}, Lcom/pikafish/xiangqi/Cal;->scrollToBoard(Landroid/widget/LinearLayout;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    goto :goto_0

    .line 293
    :catchall_0
    move-exception v0

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6821\u51c6\u9762\u677f\u6253\u5f00\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 296
    :goto_0
    return-void
.end method

.method public static pixelsOf(IF)I
    .locals 2

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->pxBase(I)I

    move-result p0

    int-to-float p0, p0

    mul-float p1, p1, p0

    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->scaleOf()F

    move-result v0

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static primeFromBoard()V
    .locals 3

    .line 202
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-nez v0, :cond_0

    return-void

    .line 203
    :cond_0
    sget-object v0, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/BoardView;->calSnapshot()[F

    move-result-object v0

    .line 204
    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    goto :goto_0

    .line 205
    :cond_1
    const/4 v1, 0x0

    aget v1, v0, v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F

    .line 206
    const/4 v1, 0x1

    aget v1, v0, v1

    sput v1, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    .line 207
    const/4 v1, 0x2

    aget v0, v0, v1

    sput v0, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    goto :goto_1

    .line 204
    :cond_2
    :goto_0
    return-void

    .line 208
    :catchall_0
    move-exception v0

    .line 210
    :goto_1
    return-void
.end method

.method public static progressOf(I)I
    .locals 3

    .line 58
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->max(I)F

    move-result v0

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result v1

    sub-float/2addr v0, v1

    .line 59
    const/4 v1, 0x0

    const/4 v2, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    return v2

    .line 60
    :cond_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->get(I)F

    move-result v1

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result p0

    sub-float/2addr v1, p0

    div-float/2addr v1, v0

    .line 61
    const/high16 p0, 0x447a0000    # 1000.0f

    mul-float v1, v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 62
    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, p0

    .line 63
    :goto_0
    const/16 p0, 0x3e8

    if-le v2, p0, :cond_2

    const/16 v2, 0x3e8

    .line 64
    :cond_2
    return v2
.end method

.method private static pxBase(I)I
    .locals 3

    .line 78
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->bv()Landroid/view/View;

    move-result-object v0

    .line 79
    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 80
    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 81
    :goto_1
    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    move v2, v1

    .line 82
    :cond_2
    if-lez v2, :cond_3

    goto :goto_2

    :cond_3
    const/16 v2, 0x438

    :goto_2
    return v2
.end method

.method public static reset(Landroid/content/Context;)V
    .locals 3

    .line 214
    if-nez p0, :cond_0

    :try_start_0
    sget-object p0, Lcom/pikafish/xiangqi/Cal;->appCtx:Landroid/content/Context;

    .line 215
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->grid:Z

    .line 216
    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 217
    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->on:Z

    .line 218
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->save(Landroid/content/Context;)V

    .line 219
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V

    .line 220
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->primeFromBoard()V

    .line 221
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->syncAll()V

    .line 222
    const-string v0, "\u5df2\u6062\u590d\u81ea\u52a8\u5bf9\u9f50"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    goto :goto_0

    .line 223
    :catchall_0
    move-exception v0

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6062\u590d\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 226
    :goto_0
    return-void
.end method

.method public static save(Landroid/content/Context;)V
    .locals 3

    .line 135
    if-nez p0, :cond_0

    sget-object p0, Lcom/pikafish/xiangqi/Cal;->appCtx:Landroid/content/Context;

    .line 136
    :cond_0
    sget-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->on:Z

    .line 137
    if-nez p0, :cond_1

    return-void

    .line 139
    :cond_1
    :try_start_0
    const-string v0, "pikafish_engine_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cal_grid"

    sget-boolean v2, Lcom/pikafish/xiangqi/Cal;->grid:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    goto :goto_0

    .line 140
    :catchall_0
    move-exception v0

    .line 143
    :goto_0
    :try_start_1
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->saveCal(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 145
    goto :goto_1

    .line 144
    :catchall_1
    move-exception p0

    .line 146
    :goto_1
    return-void
.end method

.method private static scaleOf()F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_0
    sget-object v1, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/pikafish/xiangqi/BoardView;->getBoardScale()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private static scrollToBoard(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3

    .line 312
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 313
    :goto_0
    if-eqz p0, :cond_0

    instance-of v0, p0, Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    .line 314
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    .line 316
    :cond_0
    instance-of v0, p0, Landroid/widget/ScrollView;

    if-nez v0, :cond_1

    return-void

    .line 317
    :cond_1
    check-cast p0, Landroid/widget/ScrollView;

    .line 318
    new-instance v0, Lcom/pikafish/xiangqi/Cal$2;

    invoke-direct {v0, p1, p0}, Lcom/pikafish/xiangqi/Cal$2;-><init>(Landroid/view/View;Landroid/widget/ScrollView;)V

    const-wide/16 v1, 0x104

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    goto :goto_1

    .line 331
    :catchall_0
    move-exception p0

    .line 333
    :goto_1
    return-void
.end method

.method public static set(IFLandroid/content/Context;)V
    .locals 1

    .line 152
    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result p1

    .line 153
    :cond_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->max(I)F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->max(I)F

    move-result p1

    .line 154
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/CustomSkin;->cal:Z

    .line 155
    sput-boolean v0, Lcom/pikafish/xiangqi/Cal;->on:Z

    .line 156
    if-nez p0, :cond_2

    .line 157
    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calLeft:F

    goto :goto_0

    .line 158
    :cond_2
    if-ne p0, v0, :cond_3

    .line 159
    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calTop:F

    goto :goto_0

    .line 161
    :cond_3
    sput p1, Lcom/pikafish/xiangqi/CustomSkin;->calCell:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 164
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    goto :goto_1

    .line 165
    :catchall_0
    move-exception p1

    .line 167
    :goto_1
    :try_start_2
    invoke-static {p2}, Lcom/pikafish/xiangqi/Cal;->save(Landroid/content/Context;)V

    .line 168
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->syncRow(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 171
    goto :goto_2

    .line 169
    :catchall_1
    move-exception p0

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6821\u51c6\u5199\u5165\u5931\u8d25\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/pikafish/xiangqi/Cal;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 172
    :goto_2
    return-void
.end method

.method public static step(I)F
    .locals 2

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->pxBase(I)I

    move-result p0

    int-to-float p0, p0

    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->scaleOf()F

    move-result v1

    mul-float p0, p0, v1

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p0

    return v0
.end method

.method private static syncAll()V
    .locals 2

    .line 187
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    invoke-static {v0}, Lcom/pikafish/xiangqi/Cal;->syncRow(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 188
    :cond_0
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->syncGrid()V

    .line 189
    return-void
.end method

.method private static syncGrid()V
    .locals 2

    .line 193
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/Cal;->gridButton:Landroid/widget/Button;

    if-eqz v0, :cond_1

    .line 194
    sget-boolean v1, Lcom/pikafish/xiangqi/Cal;->grid:Z

    if-eqz v1, :cond_0

    const-string v1, "\u53c2\u8003\u7f51\u683c\u7ebf\uff1a\u5f00"

    goto :goto_0

    :cond_0
    const-string v1, "\u53c2\u8003\u7f51\u683c\u7ebf\uff1a\u5173"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    :cond_1
    goto :goto_1

    .line 196
    :catchall_0
    move-exception v0

    .line 198
    :goto_1
    return-void
.end method

.method private static syncRow(I)V
    .locals 2

    .line 180
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/Cal;->bars:[Landroid/widget/SeekBar;

    aget-object v0, v0, p0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->progressOf(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 181
    :cond_0
    sget-object v0, Lcom/pikafish/xiangqi/Cal;->labels:[Landroid/widget/TextView;

    aget-object v0, v0, p0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->get(I)F

    move-result v1

    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/Cal;->label(IF)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    :cond_1
    goto :goto_0

    .line 182
    :catchall_0
    move-exception p0

    .line 184
    :goto_0
    return-void
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 108
    if-nez p0, :cond_0

    return-void

    .line 110
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    goto :goto_0

    .line 111
    :catchall_0
    move-exception p0

    .line 113
    :goto_0
    return-void
.end method

.method public static valueOf(II)F
    .locals 2

    .line 68
    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 69
    :cond_0
    const/16 v0, 0x3e8

    if-le p1, v0, :cond_1

    const/16 p1, 0x3e8

    .line 70
    :cond_1
    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result v0

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->max(I)F

    move-result v1

    invoke-static {p0}, Lcom/pikafish/xiangqi/Cal;->min(I)F

    move-result p0

    sub-float/2addr v1, p0

    int-to-float p0, p1

    const/high16 p1, 0x447a0000    # 1000.0f

    div-float/2addr p0, p1

    mul-float v1, v1, p0

    add-float/2addr v0, v1

    return v0
.end method

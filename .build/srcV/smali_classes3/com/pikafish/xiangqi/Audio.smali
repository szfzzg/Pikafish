.class public final Lcom/pikafish/xiangqi/Audio;
.super Ljava/lang/Object;
.source "Audio.java"


# static fields
.field public static final CN:[Ljava/lang/String;

.field public static final DIR:Ljava/lang/String; = "/sdcard/Pikafish/raw"

.field public static final FILES:[Ljava/lang/String;

.field public static final KEY:Ljava/lang/String; = "audio_ext"

.field public static final PREFS:Ljava/lang/String; = "pikafish_engine_settings"

.field private static appCtx:Landroid/content/Context;

.field public static ext:Z

.field private static inBtn:Landroid/widget/Button;

.field private static loaded:Z

.field private static outBtn:Landroid/widget/Button;

.field private static final players:[Landroid/media/MediaPlayer;

.field private static slot:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 16
    const-string v0, "capture.wav"

    const-string v1, "check.wav"

    const-string v2, "sel.wav"

    const-string v3, "move.wav"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/Audio;->FILES:[Ljava/lang/String;

    .line 17
    const-string v0, "\u5403\u5b50"

    const-string v1, "\u5c06\u519b"

    const-string v2, "\u9009\u4e2d"

    const-string v3, "\u843d\u5b50"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/Audio;->CN:[Ljava/lang/String;

    .line 19
    const/4 v0, 0x0

    sput-boolean v0, Lcom/pikafish/xiangqi/Audio;->ext:Z

    .line 20
    sput-boolean v0, Lcom/pikafish/xiangqi/Audio;->loaded:Z

    .line 21
    const/4 v1, 0x4

    new-array v1, v1, [Landroid/media/MediaPlayer;

    sput-object v1, Lcom/pikafish/xiangqi/Audio;->players:[Landroid/media/MediaPlayer;

    .line 22
    sput v0, Lcom/pikafish/xiangqi/Audio;->slot:I

    .line 23
    const/4 v0, 0x0

    sput-object v0, Lcom/pikafish/xiangqi/Audio;->inBtn:Landroid/widget/Button;

    .line 24
    sput-object v0, Lcom/pikafish/xiangqi/Audio;->outBtn:Landroid/widget/Button;

    .line 25
    sput-object v0, Lcom/pikafish/xiangqi/Audio;->appCtx:Landroid/content/Context;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method public static addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 178
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 179
    :cond_0
    sput-object p0, Lcom/pikafish/xiangqi/Audio;->appCtx:Landroid/content/Context;

    .line 181
    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Audio;->load(Landroid/content/Context;)V

    .line 182
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 183
    const-string v1, "\u97f3\u9891\u6765\u6e90\uff08\u5916\u7f6e\u76ee\u5f55 /sdcard/Pikafish/raw\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 185
    const v1, -0x404c5c

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 192
    const-string v2, "\u5185\u7f6e\u97f3\u9891"

    invoke-static {p0, v2}, Lcom/pikafish/xiangqi/Audio;->makeBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/Audio;->inBtn:Landroid/widget/Button;

    .line 193
    new-instance v3, Lcom/pikafish/xiangqi/Audio$1;

    invoke-direct {v3, p0}, Lcom/pikafish/xiangqi/Audio$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    sget-object v2, Lcom/pikafish/xiangqi/Audio;->inBtn:Landroid/widget/Button;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    const-string v2, "\u5916\u7f6e\u97f3\u9891"

    invoke-static {p0, v2}, Lcom/pikafish/xiangqi/Audio;->makeBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    sput-object v2, Lcom/pikafish/xiangqi/Audio;->outBtn:Landroid/widget/Button;

    .line 201
    new-instance v3, Lcom/pikafish/xiangqi/Audio$2;

    invoke-direct {v3, p0}, Lcom/pikafish/xiangqi/Audio$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 207
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/Audio;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 208
    sget-object p0, Lcom/pikafish/xiangqi/Audio;->outBtn:Landroid/widget/Button;

    invoke-virtual {v0, p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    invoke-static {}, Lcom/pikafish/xiangqi/Audio;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    goto :goto_0

    .line 212
    :catchall_0
    move-exception p0

    .line 214
    :goto_0
    return-void

    .line 178
    :cond_1
    :goto_1
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 39
    nop

    .line 41
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    const/high16 p0, 0x40400000    # 3.0f

    .line 44
    :goto_0
    int-to-float p1, p1

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static file(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 58
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pikafish/raw"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static load(Landroid/content/Context;)V
    .locals 2

    .line 48
    if-eqz p0, :cond_0

    sput-object p0, Lcom/pikafish/xiangqi/Audio;->appCtx:Landroid/content/Context;

    .line 49
    :cond_0
    sget-boolean v0, Lcom/pikafish/xiangqi/Audio;->loaded:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    .line 50
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/Audio;->loaded:Z

    .line 52
    :try_start_0
    const-string v0, "pikafish_engine_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "audio_ext"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/pikafish/xiangqi/Audio;->ext:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    goto :goto_0

    .line 53
    :catchall_0
    move-exception p0

    .line 55
    :goto_0
    return-void

    .line 49
    :cond_2
    :goto_1
    return-void
.end method

.method private static makeBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;
    .locals 1

    .line 169
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 171
    const/4 p0, 0x2

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 172
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 173
    const p0, -0x1000000

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setTextColor(I)V

    .line 174
    return-object v0
.end method

.method public static missingText()Ljava/lang/String;
    .locals 8

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 85
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/pikafish/xiangqi/Audio;->FILES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_3

    .line 86
    aget-object v3, v2, v1

    invoke-static {v3}, Lcom/pikafish/xiangqi/Audio;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 87
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gtz v7, :cond_2

    .line 88
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 89
    :cond_1
    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 92
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static playExt(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    .line 121
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 123
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Audio;->load(Landroid/content/Context;)V

    .line 124
    sget-boolean p0, Lcom/pikafish/xiangqi/Audio;->ext:Z

    if-nez p0, :cond_1

    return v0

    .line 125
    :cond_1
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_2

    .line 126
    :cond_2
    invoke-static {p1}, Lcom/pikafish/xiangqi/Audio;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 127
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-gtz p1, :cond_3

    goto :goto_1

    .line 128
    :cond_3
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    .line 129
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 130
    const/4 p0, 0x3

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 131
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 132
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 133
    sget-object p0, Lcom/pikafish/xiangqi/Audio;->players:[Landroid/media/MediaPlayer;

    sget v1, Lcom/pikafish/xiangqi/Audio;->slot:I

    aget-object p0, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_4

    .line 135
    :try_start_1
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    goto :goto_0

    .line 136
    :catchall_0
    move-exception p0

    .line 139
    :cond_4
    :goto_0
    :try_start_2
    sget-object p0, Lcom/pikafish/xiangqi/Audio;->players:[Landroid/media/MediaPlayer;

    sget v1, Lcom/pikafish/xiangqi/Audio;->slot:I

    aput-object p1, p0, v1

    .line 140
    const/4 p0, 0x1

    add-int/2addr v1, p0

    rem-int/lit8 v1, v1, 0x4

    sput v1, Lcom/pikafish/xiangqi/Audio;->slot:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 141
    return p0

    .line 127
    :cond_5
    :goto_1
    return v0

    .line 125
    :cond_6
    :goto_2
    return v0

    .line 142
    :catchall_1
    move-exception p0

    .line 143
    return v0
.end method

.method public static readyCount()I
    .locals 7

    .line 75
    nop

    .line 76
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/pikafish/xiangqi/Audio;->FILES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 77
    aget-object v2, v2, v0

    invoke-static {v2}, Lcom/pikafish/xiangqi/Audio;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 78
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 76
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 80
    :cond_1
    return v1
.end method

.method public static release()V
    .locals 4

    .line 148
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 149
    sget-object v2, Lcom/pikafish/xiangqi/Audio;->players:[Landroid/media/MediaPlayer;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    .line 151
    :try_start_0
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    goto :goto_1

    .line 152
    :catchall_0
    move-exception v2

    .line 154
    :goto_1
    sget-object v2, Lcom/pikafish/xiangqi/Audio;->players:[Landroid/media/MediaPlayer;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    .line 148
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 157
    :cond_1
    sput v0, Lcom/pikafish/xiangqi/Audio;->slot:I

    .line 158
    return-void
.end method

.method public static resolve(Ljava/lang/String;)Ljava/io/File;
    .locals 10

    .line 62
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pikafish/raw"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_0

    return-object v0

    .line 64
    :cond_0
    const/16 v2, 0x2e

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 65
    const/4 v5, 0x0

    if-lez v2, :cond_1

    invoke-virtual {p0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 66
    :cond_1
    const-string v2, ".ogg"

    const-string v6, ".m4a"

    const-string v7, ".wav"

    const-string v8, ".mp3"

    filled-new-array {v7, v8, v2, v6}, [Ljava/lang/String;

    move-result-object v2

    .line 67
    nop

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v6, :cond_3

    .line 68
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v2, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v9, v7, v3

    if-lez v9, :cond_2

    return-object v6

    .line 67
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 71
    :cond_3
    return-object v0
.end method

.method public static setExt(Landroid/content/Context;Z)V
    .locals 2

    .line 96
    if-nez p0, :cond_0

    sget-object p0, Lcom/pikafish/xiangqi/Audio;->appCtx:Landroid/content/Context;

    .line 97
    :cond_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/Audio;->load(Landroid/content/Context;)V

    .line 98
    sput-boolean p1, Lcom/pikafish/xiangqi/Audio;->ext:Z

    .line 99
    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/Audio;->loaded:Z

    .line 100
    if-eqz p0, :cond_1

    .line 102
    :try_start_0
    const-string v0, "pikafish_engine_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "audio_ext"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    goto :goto_0

    .line 103
    :catchall_0
    move-exception v0

    .line 106
    :cond_1
    :goto_0
    invoke-static {}, Lcom/pikafish/xiangqi/Audio;->release()V

    .line 107
    invoke-static {}, Lcom/pikafish/xiangqi/Audio;->sync()V

    .line 108
    if-nez p1, :cond_2

    .line 109
    const-string p1, "\u5df2\u5207\u6362\u4e3a\u5185\u7f6e\u97f3\u9891"

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Audio;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 110
    return-void

    .line 112
    :cond_2
    invoke-static {}, Lcom/pikafish/xiangqi/Audio;->readyCount()I

    move-result p1

    .line 113
    sget-object v0, Lcom/pikafish/xiangqi/Audio;->FILES:[Ljava/lang/String;

    array-length v0, v0

    if-ne p1, v0, :cond_3

    .line 114
    const-string p1, "\u5df2\u5207\u6362\u4e3a\u5916\u7f6e\u97f3\u9891\uff084/4 \u5c31\u7eea\uff09"

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Audio;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 116
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5207\u6362\u4e3a\u5916\u7f6e\u97f3\u9891\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/4 \u5c31\u7eea\uff0c\u7f3a\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/pikafish/xiangqi/Audio;->missingText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Audio;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    :goto_1
    return-void
.end method

.method private static sync()V
    .locals 2

    .line 162
    :try_start_0
    sget-object v0, Lcom/pikafish/xiangqi/Audio;->inBtn:Landroid/widget/Button;

    if-eqz v0, :cond_1

    sget-boolean v1, Lcom/pikafish/xiangqi/Audio;->ext:Z

    if-eqz v1, :cond_0

    const-string v1, "\u5185\u7f6e\u97f3\u9891"

    goto :goto_0

    :cond_0
    const-string v1, "\u25cf \u5185\u7f6e\u97f3\u9891"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 163
    :cond_1
    sget-object v0, Lcom/pikafish/xiangqi/Audio;->outBtn:Landroid/widget/Button;

    if-eqz v0, :cond_3

    sget-boolean v1, Lcom/pikafish/xiangqi/Audio;->ext:Z

    if-eqz v1, :cond_2

    const-string v1, "\u25cf \u5916\u7f6e\u97f3\u9891"

    goto :goto_1

    :cond_2
    const-string v1, "\u5916\u7f6e\u97f3\u9891"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    :cond_3
    goto :goto_2

    .line 164
    :catchall_0
    move-exception v0

    .line 166
    :goto_2
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 31
    if-nez p0, :cond_0

    return-void

    .line 33
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    goto :goto_0

    .line 34
    :catchall_0
    move-exception p0

    .line 36
    :goto_0
    return-void
.end method

.class public final Lcom/feisha/chesshelper/App;
.super Landroid/app/Application;
.source "App.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/App$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0007H\u0002\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/feisha/chesshelper/App;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "statusBarHeight",
        "",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/feisha/chesshelper/App$Companion;

.field private static ctx:Lcom/feisha/chesshelper/App;

.field private static cvReady:Z


# direct methods
.method public static synthetic $r8$lambda$084X10kz9jmcrHCyNKMqdgwSvKc(Lcom/feisha/chesshelper/App;)V
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/App;->onCreate$lambda$1(Lcom/feisha/chesshelper/App;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FxU5QEzmO47p7whku6QWyInHSwY(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/App;->onCreate$lambda$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KlHcSRXjeXtRF9JtNXz8-RELY5s(Lcom/feisha/chesshelper/App;)V
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/App;->onCreate$lambda$2(Lcom/feisha/chesshelper/App;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/feisha/chesshelper/App$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/App$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static final synthetic access$getCtx$cp()Lcom/feisha/chesshelper/App;
    .locals 1

    .line 17
    sget-object v0, Lcom/feisha/chesshelper/App;->ctx:Lcom/feisha/chesshelper/App;

    return-object v0
.end method

.method public static final synthetic access$getCvReady$cp()Z
    .locals 1

    .line 17
    sget-boolean v0, Lcom/feisha/chesshelper/App;->cvReady:Z

    return v0
.end method

.method private static final onCreate$lambda$0(Ljava/lang/String;)V
    .locals 1

    .line 26
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/feisha/chesshelper/App;)V
    .locals 1

    .line 52
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/RemoteConfig;->INSTANCE:Lcom/feisha/chesshelper/core/RemoteConfig;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/feisha/chesshelper/core/RemoteConfig;->refresh(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/feisha/chesshelper/App;)V
    .locals 4

    .line 82
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->tryExternalEngine(Landroid/content/Context;)Z

    .line 83
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/feisha/chesshelper/core/EngineMgr;->init(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 86
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5f15\u64ce\u521d\u59cb\u5316\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method private final statusBarHeight()I
    .locals 5

    const/16 v0, 0x3c

    .line 93
    :try_start_0
    invoke-virtual {p0}, Lcom/feisha/chesshelper/App;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "getResources(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_0

    .line 95
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return v0
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .line 20
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "PKQ"

    const-string v1, "BUILD55"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    sput-object p0, Lcom/feisha/chesshelper/App;->ctx:Lcom/feisha/chesshelper/App;

    .line 24
    sget-object v0, Lcom/feisha/chesshelper/core/CrashGuard;->INSTANCE:Lcom/feisha/chesshelper/core/CrashGuard;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CrashGuard;->install()V

    .line 26
    new-instance v0, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/vision/VLog;->sink:Lcom/feisha/chesshelper/vision/VLog$Sink;

    .line 30
    :try_start_0
    invoke-static {}, Lorg/opencv/android/OpenCVLoader;->initLocal()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 34
    :goto_0
    sput-boolean v0, Lcom/feisha/chesshelper/App;->cvReady:Z

    .line 35
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    if-eqz v0, :cond_0

    sget-object v0, Lorg/opencv/core/Core;->VERSION:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "OpenCV "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5df2\u52a0\u8f7d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    const-string v0, "OpenCV \u52a0\u8f7d\u5931\u8d25\uff08\u6b64\u673a\u578b\u4e0d\u652f\u6301\u8bc6\u522b\uff09"

    :goto_1
    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/ScreenCap;->screenSize(Landroid/content/Context;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 38
    invoke-static {v1, v0}, Lcom/feisha/chesshelper/vision/BoardState;->resetCircleDefaults(II)V

    .line 39
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->setGW(I)V

    .line 40
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-direct {p0}, Lcom/feisha/chesshelper/App;->statusBarHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->setGY(I)V

    .line 41
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->setGH(I)V

    .line 45
    :try_start_1
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->load(Landroid/content/Context;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 47
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u914d\u7f6e\u8bfb\u53d6\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 50
    :goto_2
    new-instance v0, Ljava/lang/Thread;

    .line 55
    new-instance v1, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda1;-><init>(Lcom/feisha/chesshelper/App;)V

    .line 50
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 55
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 58
    :try_start_2
    sget-object v0, Lcom/feisha/chesshelper/core/OpeningBook;->INSTANCE:Lcom/feisha/chesshelper/core/OpeningBook;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/OpeningBook;->init(Landroid/content/Context;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 60
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5f00\u5c40\u5e93\u521d\u59cb\u5316\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 64
    :goto_3
    :try_start_3
    sget-object v0, Lcom/feisha/chesshelper/core/LoopRules;->INSTANCE:Lcom/feisha/chesshelper/core/LoopRules;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/LoopRules;->ensureDefault(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    .line 66
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7eed\u76d8\u65b9\u6848\u521d\u59cb\u5316\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 69
    :goto_4
    :try_start_4
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->initRecognizer()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    .line 71
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u8bc6\u522b\u5668\u521d\u59cb\u5316\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 74
    :goto_5
    :try_start_5
    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Profiles;->migrateLegacy(Landroid/content/Context;)V

    .line 75
    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Profiles;->dedupe(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    .line 77
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u68cb\u76d8\u8bb0\u5fc6\u8fc1\u79fb\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 80
    :goto_6
    return-void

    new-instance v0, Ljava/lang/Thread;

    .line 88
    new-instance v1, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/feisha/chesshelper/App$$ExternalSyntheticLambda2;-><init>(Lcom/feisha/chesshelper/App;)V

    const-string v2, "engine-init"

    .line 80
    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

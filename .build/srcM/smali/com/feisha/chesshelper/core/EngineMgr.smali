.class public final Lcom/feisha/chesshelper/core/EngineMgr;
.super Ljava/lang/Object;
.source "EngineMgr.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u000e\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"J\u000e\u0010#\u001a\u00020 2\u0006\u0010!\u001a\u00020\"J\u0010\u0010$\u001a\u00020 2\u0006\u0010!\u001a\u00020\"H\u0002J\u000e\u0010%\u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\"J\u000e\u0010&\u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\"J\u0010\u0010\'\u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\"H\u0002J\u0006\u0010(\u001a\u00020)J\u0010\u0010*\u001a\u00020)2\u0006\u0010+\u001a\u00020\u000cH\u0002J\u000e\u0010+\u001a\u00020\u000e2\u0006\u0010+\u001a\u00020\u000cJ\u0012\u0010,\u001a\u0004\u0018\u00010\u000c2\u0006\u0010-\u001a\u00020.H\u0002J\u0006\u0010/\u001a\u00020\u000eJ\u0006\u00100\u001a\u00020\u000eJ\u0010\u00101\u001a\u00020)2\u0008\u0008\u0002\u00102\u001a\u00020.J\u0010\u00103\u001a\u00020)2\u0008\u0008\u0002\u00102\u001a\u00020.J\u0012\u00104\u001a\u0004\u0018\u00010\u000c2\u0008\u0008\u0002\u00105\u001a\u00020.J\u0006\u00106\u001a\u00020\u000cJ\u0010\u00107\u001a\u00020\u000e2\u0008\u0010!\u001a\u0004\u0018\u00010\"J\u0006\u00108\u001a\u00020)J\u0006\u00109\u001a\u00020)J\u0006\u0010:\u001a\u00020\u000cJ\u0006\u0010;\u001a\u00020\u000cR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u001a\u0010\u0012\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0014\"\u0004\u0008\u0019\u0010\u0016R\u001a\u0010\u001a\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u0014\"\u0004\u0008\u001c\u0010\u0016R\u000e\u0010\u001d\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006<"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/EngineMgr;",
        "",
        "<init>",
        "()V",
        "process",
        "Ljava/lang/Process;",
        "writer",
        "Ljava/io/OutputStreamWriter;",
        "reader",
        "Ljava/lang/Thread;",
        "queue",
        "Ljava/util/concurrent/LinkedBlockingQueue;",
        "",
        "value",
        "",
        "alive",
        "getAlive",
        "()Z",
        "engineName",
        "getEngineName",
        "()Ljava/lang/String;",
        "setEngineName",
        "(Ljava/lang/String;)V",
        "engineVersion",
        "getEngineVersion",
        "setEngineVersion",
        "lastInfo",
        "getLastInfo",
        "setLastInfo",
        "ENGINE_LIB",
        "NNUE_ASSET",
        "binaryFile",
        "Ljava/io/File;",
        "ctx",
        "Landroid/content/Context;",
        "nnueFile",
        "ensureNnue",
        "tryExternalEngine",
        "init",
        "initInner",
        "quit",
        "",
        "write",
        "cmd",
        "poll",
        "ms",
        "",
        "ready",
        "isAlive",
        "stopAndSettle",
        "maxMs",
        "drain",
        "best",
        "timeoutMs",
        "uciTest",
        "restart",
        "clearHash",
        "applyOptions",
        "welcomeText",
        "boardHint",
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
.field private static final ENGINE_LIB:Ljava/lang/String; = "libpikafish.so"

.field public static final INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

.field private static final NNUE_ASSET:Ljava/lang/String; = "pikafish.nnue"

.field private static volatile alive:Z

.field private static engineName:Ljava/lang/String;

.field private static engineVersion:Ljava/lang/String;

.field private static volatile lastInfo:Ljava/lang/String;

.field private static process:Ljava/lang/Process;

.field private static final queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static reader:Ljava/lang/Thread;

.field private static writer:Ljava/io/OutputStreamWriter;


# direct methods
.method public static synthetic $r8$lambda$WkBRAyU1Z_Scp-pQuIHXW0zr78w(Ljava/lang/Process;)V
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/EngineMgr;->initInner$lambda$0(Ljava/lang/Process;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/EngineMgr;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    .line 25
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 31
    const-string v0, "Pikafish"

    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->engineName:Ljava/lang/String;

    .line 32
    const-string v0, "2024-03-14"

    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    .line 36
    const-string v0, ""

    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->lastInfo:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic best$default(Lcom/feisha/chesshelper/core/EngineMgr;JILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x61a8

    .line 308
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/feisha/chesshelper/core/EngineMgr;->best(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic drain$default(Lcom/feisha/chesshelper/core/EngineMgr;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x12c

    .line 301
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/feisha/chesshelper/core/EngineMgr;->drain(J)V

    return-void
.end method

.method private final ensureNnue(Landroid/content/Context;)Ljava/io/File;
    .locals 6

    const-string v0, "NNUE \u5c31\u7eea: "

    .line 48
    invoke-virtual {p0, p1}, Lcom/feisha/chesshelper/core/EngineMgr;->nnueFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 49
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide v4, 0x2000000

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    return-object v1

    .line 53
    :cond_0
    :try_start_0
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v3, "\u6b63\u5728\u91ca\u653e NNUE \u6743\u91cd\uff08\u9996\u6b21\u7ea6 50MB\uff09\u2026"

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v2, "pikafish.nnue"

    invoke-virtual {p1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v2, p1

    check-cast v2, Ljava/io/InputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    .line 55
    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v4, v3

    check-cast v4, Ljava/io/FileOutputStream;

    .line 56
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/io/OutputStream;

    const/high16 v5, 0x10000

    invoke-static {v2, v4, v5}, Lkotlin/io/ByteStreamsKt;->copyTo(Ljava/io/InputStream;Ljava/io/OutputStream;I)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x0

    .line 55
    :try_start_3
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 54
    :try_start_4
    invoke-static {p1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 59
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const/16 v4, 0x400

    int-to-long v4, v4

    div-long/2addr v2, v4

    div-long/2addr v2, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "MB"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-object v1

    :catchall_0
    move-exception v0

    .line 55
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    .line 54
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v2

    :try_start_8
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p1

    .line 61
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u91ca\u653e NNUE \u5931\u8d25: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-object v1
.end method

.method private final initInner(Landroid/content/Context;)Z
    .locals 24

    move-object/from16 v1, p0

    .line 97
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/EngineMgr;->quit()V

    .line 98
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 100
    invoke-virtual/range {p0 .. p1}, Lcom/feisha/chesshelper/core/EngineMgr;->binaryFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 101
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u5f15\u64ce\u542f\u52a8: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " exists="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " canExec="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 103
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5f15\u64ce\u6587\u4ef6\u7f3a\u5931: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return v3

    .line 106
    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/feisha/chesshelper/core/EngineMgr;->ensureNnue(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 108
    new-instance v4, Ljava/lang/ProcessBuilder;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v3

    invoke-direct {v4, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 109
    invoke-virtual {v4, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 111
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 116
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    .line 117
    new-instance v4, Ljava/io/OutputStreamWriter;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    sput-object v4, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    .line 118
    new-instance v4, Ljava/lang/Thread;

    .line 128
    new-instance v6, Lcom/feisha/chesshelper/core/EngineMgr$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0}, Lcom/feisha/chesshelper/core/EngineMgr$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;)V

    .line 118
    invoke-direct {v4, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 129
    invoke-virtual {v4, v5}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 130
    const-string v6, "engine-reader"

    invoke-virtual {v4, v6}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 118
    sput-object v4, Lcom/feisha/chesshelper/core/EngineMgr;->reader:Ljava/lang/Thread;

    .line 135
    const-string v4, "uci\n"

    invoke-direct {v1, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->write(Ljava/lang/String;)V

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 138
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v6

    const-wide/16 v10, 0x4e20

    cmp-long v4, v8, v10

    if-gez v4, :cond_f

    const-wide/16 v8, 0x1f4

    .line 139
    invoke-direct {v1, v8, v9}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 140
    :cond_1
    const-string v12, "id name "

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v4, v12, v3, v13, v14}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v15

    move-wide/from16 v16, v10

    const-string v10, " "

    if-eqz v15, :cond_4

    .line 141
    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v4, v12}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v18, v11

    check-cast v18, Ljava/lang/CharSequence;

    new-array v11, v5, [Ljava/lang/String;

    aput-object v10, v11, v3

    const/16 v22, 0x6

    const/16 v23, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v11

    invoke-static/range {v18 .. v23}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .line 142
    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2

    invoke-interface {v11, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    sput-object v12, Lcom/feisha/chesshelper/core/EngineMgr;->engineName:Ljava/lang/String;

    .line 143
    :cond_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-le v12, v5, :cond_3

    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    sput-object v11, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    .line 144
    :cond_3
    sget-object v11, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/EngineMgr;->welcomeText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 146
    :cond_4
    const-string v11, "info string"

    invoke-static {v4, v11, v3, v13, v14}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    const-string v15, "\u5f15\u64ce: "

    if-eqz v12, :cond_5

    .line 147
    sget-object v12, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    move/from16 p1, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move/from16 p1, v5

    .line 149
    :goto_1
    const-string v5, "uciok"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 159
    const-string v4, "isready\n"

    invoke-direct {v1, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->write(Ljava/lang/String;)V

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 162
    :cond_6
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v18, v18, v5

    cmp-long v7, v18, v16

    if-gez v7, :cond_d

    .line 163
    invoke-direct {v1, v8, v9}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_7

    goto :goto_2

    .line 164
    :cond_7
    const-string v12, "readyok"

    invoke-static {v7, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 174
    sput-boolean p1, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z

    .line 177
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getThreads()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "setoption name Threads value "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 178
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getHash()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Hash value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 179
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getSkillLevel()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Skill Level value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 180
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getMoveOverhead()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Move Overhead value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 181
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getNodesTime()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name nodestime value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 182
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getMultiPV()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name MultiPV value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 183
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getMateTD()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Mate Threat Depth value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 184
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getSixty()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Rule60MaxPly value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 185
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getRules()[Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/Cfg;->getRepetitionRule()I

    move-result v7

    sget-object v13, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/Cfg;->getRules()[Ljava/lang/String;

    move-result-object v13

    array-length v13, v13

    add-int/lit8 v13, v13, -0x1

    invoke-static {v7, v3, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    aget-object v5, v5, v7

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name Repetition Rule value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 186
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "setoption name EvalFile value "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 187
    const-string v5, "setoption name UCI_ShowWDL value true\n"

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 188
    const-string v5, "setoption name Ponder value true\n"

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 189
    const-string v5, "setoption name Clear Hash\n"

    invoke-virtual {v1, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 192
    invoke-virtual {v1, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 194
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 195
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/16 v16, 0x7530

    cmp-long v6, v6, v16

    if-gez v6, :cond_c

    .line 196
    invoke-direct {v1, v8, v9}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_8

    .line 198
    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_3

    :cond_8
    const/4 v7, 0x2

    .line 201
    invoke-static {v6, v11, v3, v7, v14}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    sget-object v13, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    move/from16 v18, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    move/from16 v18, v3

    .line 202
    :goto_4
    invoke-static {v6, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 204
    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_5

    .line 213
    :cond_a
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->engineName:Ljava/lang/String;

    sget-object v3, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5f15\u64ce\u5df2\u5c31\u7eea: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return p1

    :cond_b
    move/from16 v3, v18

    goto :goto_3

    :cond_c
    move/from16 v18, v3

    .line 205
    :goto_5
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "\u5f15\u64ce\u5728\u8bbe\u7f6e\u6743\u91cd\u540e\u9000\u51fa\u4e86\uff08NNUE \u8def\u5f84\u6216\u7248\u672c\u4e0d\u5339\u914d\uff09: "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "B"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 206
    sput-boolean v18, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z

    .line 207
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 208
    :catch_0
    sput-object v14, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    .line 209
    sput-object v14, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    return v18

    :cond_d
    move/from16 v18, v3

    .line 170
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "isready \u8d85\u65f6"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v18

    :cond_e
    move/from16 v5, p1

    goto/16 :goto_0

    :cond_f
    move/from16 v18, v3

    .line 155
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "uci \u65e0\u54cd\u5e94\uff0c\u5f15\u64ce\u53ef\u80fd\u4e0d\u517c\u5bb9\u672c\u673a"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v18

    :catch_1
    move-exception v0

    move/from16 v18, v3

    .line 113
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5f15\u64ce\u542f\u52a8\u5931\u8d25: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return v18
.end method

.method private static final initInner$lambda$0(Ljava/lang/Process;)V
    .locals 3

    .line 120
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v1, Ljava/io/Reader;

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v0, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object p0, v0

    check-cast p0, Ljava/io/BufferedReader;

    .line 122
    :goto_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 125
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p0, 0x0

    .line 120
    :try_start_2
    invoke-static {v0, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    .line 123
    :cond_0
    :try_start_3
    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 120
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-static {v0, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    return-void
.end method

.method private final poll(J)Ljava/lang/String;
    .locals 2

    .line 254
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic stopAndSettle$default(Lcom/feisha/chesshelper/core/EngineMgr;JILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x320

    .line 289
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/feisha/chesshelper/core/EngineMgr;->stopAndSettle(J)V

    return-void
.end method

.method private final write(Ljava/lang/String;)V
    .locals 3

    .line 238
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 239
    :cond_0
    sget-object p1, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 241
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5199\u5f15\u64ce\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final applyOptions()V
    .locals 5

    .line 370
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getThreads()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setoption name Threads value "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 371
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getHash()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Hash value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 372
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getSkillLevel()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Skill Level value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 373
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getMoveOverhead()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Move Overhead value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 374
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getNodesTime()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name nodestime value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 375
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getMultiPV()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name MultiPV value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 376
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getMateTD()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Mate Threat Depth value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 377
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getSixty()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Rule60MaxPly value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 378
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getRules()[Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/Cfg;->getRepetitionRule()I

    move-result v2

    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getRules()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    aget-object v0, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setoption name Repetition Rule value "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    return-void
.end method

.method public final best(J)Ljava/lang/String;
    .locals 8

    .line 309
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    .line 312
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_0
    const-wide/16 v5, 0xc8

    .line 314
    invoke-direct {p0, v5, v6}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    cmp-long v0, v5, p1

    if-lez v0, :cond_0

    .line 317
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string p2, "\u5f15\u64ce\u601d\u8003\u8d85\u65f6"

    invoke-virtual {p1, p2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-object v1

    .line 320
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    const/4 v5, 0x0

    const/4 v6, 0x2

    .line 325
    const-string v7, "bestmove"

    invoke-static {v0, v7, v5, v6, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    return-object v0

    .line 328
    :cond_3
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->lastInfo:Ljava/lang/String;

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method public final binaryFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v1, "libpikafish.so"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public final boardHint()Ljava/lang/String;
    .locals 4

    .line 392
    sget v0, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MINX="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " AVGR="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final clearHash()V
    .locals 1

    .line 366
    const-string v0, "setoption name Clear Hash\n"

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    return-void
.end method

.method public final cmd(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "cmd"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    if-nez v0, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/EngineMgr;->write(Ljava/lang/String;)V

    return v1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final drain(J)V
    .locals 4

    .line 302
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 303
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    cmp-long v2, v2, p1

    if-gez v2, :cond_1

    const-wide/16 v2, 0x32

    .line 304
    invoke-direct {p0, v2, v3}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    :cond_1
    return-void
.end method

.method public final getAlive()Z
    .locals 1

    .line 28
    sget-boolean v0, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z

    return v0
.end method

.method public final getEngineName()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->engineName:Ljava/lang/String;

    return-object v0
.end method

.method public final getEngineVersion()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastInfo()Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->lastInfo:Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized init(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "\u5f15\u64ce\u521d\u59cb\u5316\u5f02\u5e38: "

    monitor-enter p0

    :try_start_0
    const-string v1, "ctx"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 88
    :try_start_1
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/EngineMgr;->initInner(Landroid/content/Context;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x0

    .line 91
    :try_start_2
    sput-boolean v1, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z

    .line 92
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move p1, v1

    .line 94
    :goto_0
    monitor-exit p0

    return p1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public final isAlive()Z
    .locals 3

    .line 281
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    return v1
.end method

.method public final nnueFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "pikafish.nnue"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final declared-synchronized quit()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 219
    :try_start_0
    sput-boolean v0, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    :try_start_1
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_0

    const-string v1, "quit\n"

    invoke-virtual {v0, v1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 222
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    :catch_0
    :cond_1
    :try_start_2
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_1
    :cond_2
    const/4 v0, 0x0

    .line 229
    :try_start_3
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    .line 230
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    .line 231
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->reader:Ljava/lang/Thread;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 232
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public final ready()Z
    .locals 8

    .line 260
    const-string v0, "isready\n"

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 263
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 264
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/16 v6, 0x4e20

    cmp-long v0, v4, v6

    if-gez v0, :cond_3

    const-wide/16 v4, 0x12c

    .line 265
    invoke-direct {p0, v4, v5}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 266
    :cond_2
    const-string v4, "readyok"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_3
    return v1
.end method

.method public final restart(Landroid/content/Context;)Z
    .locals 2

    .line 353
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-boolean v0, Lcom/feisha/chesshelper/core/EngineMgr;->alive:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    if-nez p1, :cond_1

    .line 356
    sget-object p1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    :cond_1
    const/4 v0, 0x0

    .line 357
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    .line 358
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->writer:Ljava/io/OutputStreamWriter;

    .line 359
    sput-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->reader:Ljava/lang/Thread;

    .line 360
    invoke-virtual {p0, p1}, Lcom/feisha/chesshelper/core/EngineMgr;->init(Landroid/content/Context;)Z

    move-result p1

    .line 361
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    if-eqz p1, :cond_2

    const-string v1, "\u5f15\u64ce\u91cd\u542f\u6210\u529f"

    goto :goto_0

    :cond_2
    const-string v1, "\u5f15\u64ce\u672a\u80fd\u6b63\u5e38\u542f\u52a8"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return p1
.end method

.method public final setEngineName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    sput-object p1, Lcom/feisha/chesshelper/core/EngineMgr;->engineName:Ljava/lang/String;

    return-void
.end method

.method public final setEngineVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sput-object p1, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    return-void
.end method

.method public final setLastInfo(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    sput-object p1, Lcom/feisha/chesshelper/core/EngineMgr;->lastInfo:Ljava/lang/String;

    return-void
.end method

.method public final stopAndSettle(J)V
    .locals 7

    .line 291
    :try_start_0
    const-string v0, "stop\n"

    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    :catchall_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 295
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    cmp-long v2, v2, p1

    if-gez v2, :cond_2

    const-wide/16 v2, 0x64

    .line 296
    invoke-direct {p0, v2, v3}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 297
    const-string v5, "bestmove"

    const/4 v6, 0x0

    invoke-static {v2, v5, v6, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_2
    :goto_0
    return-void
.end method

.method public final tryExternalEngine(Landroid/content/Context;)Z
    .locals 9

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 69
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v2, "/sdcard/ChessHelper/uci/pikafish"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 70
    new-instance v3, Ljava/io/File;

    const-string v2, "/sdcard/ChessHelper/uci/pikafish.nnue"

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0, p1}, Lcom/feisha/chesshelper/core/EngineMgr;->nnueFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 75
    invoke-static/range {v3 .. v8}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    .line 76
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v0, "\u5916\u7f6e\u5f15\u64ce\u6743\u91cd\u5df2\u8f7d\u5165"

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 79
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5916\u7f6e\u5f15\u64ce\u4e0d\u53ef\u7528: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return v1
.end method

.method public final uciTest()Ljava/lang/String;
    .locals 7

    .line 333
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->process:Ljava/lang/Process;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 334
    invoke-virtual {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 335
    const-string v0, "\u5f15\u64ce\u672a\u80fd\u6b63\u5e38\u52a0\u8f7d"

    return-object v0

    .line 338
    :cond_1
    :goto_0
    const-string v0, "uci\n"

    invoke-direct {p0, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->write(Ljava/lang/String;)V

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 340
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 341
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/16 v5, 0x2710

    cmp-long v3, v3, v5

    if-gez v3, :cond_4

    const-wide/16 v3, 0x12c

    .line 342
    invoke-direct {p0, v3, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->poll(J)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 343
    :cond_2
    const-string v4, "uciok"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    .line 346
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 348
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final welcomeText()Ljava/lang/String;
    .locals 5

    .line 384
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(\\d{4})-(\\d{2})-(\\d{2})"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v1, v3, v4, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 385
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 386
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 387
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 388
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->engineVersion:Ljava/lang/String;

    .line 389
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b22\u8fce\u4f7f\u7528\u5c0f\u98de\u9ca8\u8fde\u7ebf\n\u76ae\u5361\u9c7c\u7248\u672c "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lcom/pikafish/xiangqi/UciEngine;
.super Ljava/lang/Object;
.source "UciEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pikafish/xiangqi/UciEngine$Listener;,
        Lcom/pikafish/xiangqi/UciEngine$MoveListener;,
        Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;,
        Lcom/pikafish/xiangqi/UciEngine$Info;
    }
.end annotation


# static fields
.field private static final EOF:Ljava/lang/Object;


# instance fields
.field private final closed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final jobs:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final lines:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lcom/pikafish/xiangqi/UciEngine$Listener;

.field private final main:Landroid/os/Handler;

.field private process:Ljava/lang/Process;

.field private final recent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final writeLock:Ljava/lang/Object;

.field private writer:Ljava/io/BufferedWriter;


# direct methods
.method public static synthetic $r8$lambda$86lSDsPqNqRCnaEMzswXeogA5qQ(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/pikafish/xiangqi/UciEngine;->lambda$start$0(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ew4EpA25fHRR-NtN5m2TUOVnGmY(Lcom/pikafish/xiangqi/UciEngine;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->readLoop()V

    return-void
.end method

.method public static synthetic $r8$lambda$dfAVoXfgJHVUTv_HLhsNj7bTtIY(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->lambda$runEngine$12(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$edQmkpOgaFH1_D55Xy3rqVNlWA4(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/UciEngine;->lambda$search$4(Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nE7_y5lirWBE3sWJJvPHhVEUSXI(Lcom/pikafish/xiangqi/UciEngine;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->lambda$newGame$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$pfgGXn9a19azVS_o6svkrjnpKxE(Lcom/pikafish/xiangqi/UciEngine;ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/pikafish/xiangqi/UciEngine;->lambda$analyze$8(ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wPcsy6IOdE_K5FJ_2nJpfwXpQTU(Lcom/pikafish/xiangqi/UciEngine;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->lambda$runEngine$11()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/pikafish/xiangqi/UciEngine;->EOF:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    .line 57
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->jobs:Ljava/util/concurrent/BlockingQueue;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->writeLock:Ljava/lang/Object;

    return-void
.end method

.method private destroyProcess()V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 337
    iput-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    .line 339
    :cond_0
    iput-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    return-void
.end method

.method private enqueue(Ljava/lang/Runnable;)V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->jobs:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$analyze$5(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 0

    .line 149
    invoke-interface {p0, p1}, Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;->onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V

    return-void
.end method

.method static synthetic lambda$analyze$6(Lcom/pikafish/xiangqi/UciEngine$Info;)I
    .locals 0

    .line 153
    iget p0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    return p0
.end method

.method static synthetic lambda$analyze$7(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Ljava/util/List;)V
    .locals 0

    .line 154
    invoke-interface {p0, p1}, Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;->onDone(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$analyze$8(ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V
    .locals 4

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setoption name MultiPV value "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 132
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "position fen "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 133
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "go movetime "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 135
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    int-to-long p2, p3

    const-wide/16 v0, 0x3e8

    .line 136
    div-long/2addr p2, v0

    const-wide/16 v0, 0x14

    add-long/2addr p2, v0

    const/4 v0, -0x1

    .line 139
    :cond_0
    :goto_0
    invoke-direct {p0, p2, p3}, Lcom/pikafish/xiangqi/UciEngine;->nextLine(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info "

    .line 140
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 141
    invoke-static {v1}, Lcom/pikafish/xiangqi/UciEngine;->parseInfo(Ljava/lang/String;)Lcom/pikafish/xiangqi/UciEngine$Info;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 145
    :cond_1
    iget v2, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget v2, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    if-eq v2, v0, :cond_0

    .line 147
    iget v0, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    .line 149
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance v3, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;

    invoke-direct {v3, p4, v1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;-><init>(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_2
    const-string v2, "bestmove"

    .line 151
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 152
    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 153
    new-instance p1, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda11;

    invoke-direct {p1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 154
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance p3, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda12;

    invoke-direct {p3, p4, p2}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda12;-><init>(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Ljava/util/List;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$close$10(Ljava/lang/Process;)V
    .locals 3

    .line 181
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {p0, v1, v2, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 183
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 185
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$close$9()V
    .locals 0

    return-void
.end method

.method private synthetic lambda$newGame$1()V
    .locals 2

    const-string v0, "ucinewgame"

    .line 94
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    const-string v0, "isready"

    .line 95
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    :goto_0
    const-wide/16 v0, 0xa

    .line 96
    invoke-direct {p0, v0, v1}, Lcom/pikafish/xiangqi/UciEngine;->nextLine(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "readyok"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private synthetic lambda$runEngine$11()V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->listener:Lcom/pikafish/xiangqi/UciEngine$Listener;

    invoke-interface {v0}, Lcom/pikafish/xiangqi/UciEngine$Listener;->onReady()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$runEngine$12(Ljava/lang/String;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->listener:Lcom/pikafish/xiangqi/UciEngine$Listener;

    invoke-interface {v0, p1}, Lcom/pikafish/xiangqi/UciEngine$Listener;->onError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$search$2(Lcom/pikafish/xiangqi/UciEngine$MoveListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 0

    .line 117
    invoke-interface {p0, p1}, Lcom/pikafish/xiangqi/UciEngine$MoveListener;->onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V

    return-void
.end method

.method static synthetic lambda$search$3(Lcom/pikafish/xiangqi/UciEngine$MoveListener;Ljava/lang/String;)V
    .locals 0

    .line 122
    invoke-interface {p0, p1}, Lcom/pikafish/xiangqi/UciEngine$MoveListener;->onBest(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$search$4(Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V
    .locals 4

    const-string v0, "setoption name MultiPV value 1"

    .line 104
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "position fen "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 106
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "go movetime "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    int-to-long p1, p2

    const-wide/16 v0, 0x3e8

    .line 108
    div-long/2addr p1, v0

    const-wide/16 v0, 0x14

    add-long/2addr p1, v0

    const/4 v0, -0x1

    .line 111
    :cond_0
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/UciEngine;->nextLine(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "info "

    .line 112
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 113
    invoke-static {v1}, Lcom/pikafish/xiangqi/UciEngine;->parseInfo(Ljava/lang/String;)Lcom/pikafish/xiangqi/UciEngine$Info;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 114
    iget v2, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    if-eq v2, v0, :cond_0

    .line 115
    iget v0, v1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    .line 117
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance v3, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda1;

    invoke-direct {v3, p3, v1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda1;-><init>(Lcom/pikafish/xiangqi/UciEngine$MoveListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    const-string v2, "bestmove"

    .line 119
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string p1, "\\s+"

    .line 120
    invoke-virtual {v1, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 121
    array-length p2, p1

    const/4 v0, 0x1

    if-le p2, v0, :cond_2

    aget-object p1, p1, v0

    goto :goto_1

    :cond_2
    const-string p1, "(none)"

    .line 122
    :goto_1
    iget-object p2, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance v0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda2;

    invoke-direct {v0, p3, p1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda2;-><init>(Lcom/pikafish/xiangqi/UciEngine$MoveListener;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$start$0(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1

    const/4 v0, 0x1

    .line 70
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/pikafish/xiangqi/UciEngine;->runEngine(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method private nextLine(J)Ljava/lang/String;
    .locals 3

    .line 311
    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, p1, p2, v1}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    .line 319
    sget-object p2, Lcom/pikafish/xiangqi/UciEngine;->EOF:Ljava/lang/Object;

    if-ne p1, p2, :cond_1

    .line 320
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5f15\u64ce\u8fdb\u7a0b\u5df2\u9000\u51fa"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 321
    iget-object p2, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    monitor-enter p2

    .line 322
    :try_start_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0xa

    .line 323
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 325
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 328
    :cond_0
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 329
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p1

    .line 328
    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 331
    :cond_1
    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 317
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u7b49\u5f85\u5f15\u64ce\u54cd\u5e94\u8d85\u65f6"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 313
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 314
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "\u5f15\u64ce\u7ebf\u7a0b\u88ab\u4e2d\u65ad"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private static parseInfo(Ljava/lang/String;)Lcom/pikafish/xiangqi/UciEngine$Info;
    .locals 9

    const-string v0, "\\s+"

    .line 343
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 344
    new-instance v0, Lcom/pikafish/xiangqi/UciEngine$Info;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/UciEngine$Info;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    .line 348
    :goto_0
    array-length v5, p0

    if-ge v2, v5, :cond_a

    .line 349
    aget-object v5, p0, v2

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x1

    sparse-switch v6, :sswitch_data_0

    :goto_1
    move v5, v7

    goto :goto_2

    :sswitch_0
    const-string v6, "multipv"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v5, 0x3

    goto :goto_2

    :sswitch_1
    const-string v6, "score"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x2

    goto :goto_2

    :sswitch_2
    const-string v6, "depth"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    move v5, v8

    goto :goto_2

    :sswitch_3
    const-string v6, "pv"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    move v5, v1

    :goto_2
    packed-switch v5, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    add-int/lit8 v5, v2, 0x1

    .line 357
    array-length v6, p0

    if-ge v5, v6, :cond_9

    .line 358
    aget-object v5, p0, v5

    invoke-static {v5, v8}, Lcom/pikafish/xiangqi/UciEngine;->parseInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    goto/16 :goto_5

    :pswitch_1
    add-int/lit8 v5, v2, 0x2

    .line 362
    array-length v6, p0

    if-ge v5, v6, :cond_9

    add-int/lit8 v4, v2, 0x1

    .line 363
    aget-object v4, p0, v4

    iput-object v4, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreType:Ljava/lang/String;

    .line 364
    aget-object v4, p0, v5

    invoke-static {v4, v1}, Lcom/pikafish/xiangqi/UciEngine;->parseInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreValue:I

    const-string v4, "cp"

    .line 365
    iget-object v5, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "mate"

    iget-object v5, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    move v4, v1

    goto :goto_5

    :cond_5
    :goto_3
    move v4, v8

    goto :goto_5

    :pswitch_2
    add-int/lit8 v5, v2, 0x1

    .line 351
    array-length v6, p0

    if-ge v5, v6, :cond_9

    .line 352
    aget-object v3, p0, v5

    invoke-static {v3, v7}, Lcom/pikafish/xiangqi/UciEngine;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    .line 353
    iget v3, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    if-ltz v3, :cond_6

    move v3, v8

    goto :goto_5

    :cond_6
    move v3, v1

    goto :goto_5

    .line 369
    :pswitch_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4
    add-int/lit8 v2, v2, 0x1

    .line 370
    array-length v6, p0

    if-ge v2, v6, :cond_8

    .line 371
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_7

    const/16 v6, 0x20

    .line 372
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 374
    :cond_7
    aget-object v6, p0, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 376
    :cond_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    .line 377
    array-length v2, p0

    :cond_9
    :goto_5
    add-int/2addr v2, v8

    goto/16 :goto_0

    :cond_a
    if-eqz v3, :cond_c

    if-nez v4, :cond_b

    goto :goto_6

    :cond_b
    return-object v0

    :cond_c
    :goto_6
    const/4 p0, 0x0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0xe06 -> :sswitch_3
        0x5b0cac3 -> :sswitch_2
        0x6833e92 -> :sswitch_1
        0x53d678ff -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 391
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private readLoop()V
    .locals 4

    .line 270
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    .line 271
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 273
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "info string"

    .line 274
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 275
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    if-le v2, v3, :cond_0

    .line 277
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->recent:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 280
    :cond_0
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 282
    :cond_1
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 286
    :try_start_3
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Lcom/pikafish/xiangqi/UciEngine;->EOF:Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catchall_0
    move-exception v1

    .line 270
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    .line 286
    :try_start_6
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    sget-object v2, Lcom/pikafish/xiangqi/UciEngine;->EOF:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_2

    .line 288
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 290
    :goto_2
    throw v0

    .line 286
    :catch_1
    :try_start_7
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->lines:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Lcom/pikafish/xiangqi/UciEngine;->EOF:Ljava/lang/Object;

    :goto_3
    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_4

    .line 288
    :catch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :goto_4
    return-void
.end method

.method private runEngine(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 4

    .line 204
    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 265
    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->destroyProcess()V

    return-void

    .line 207
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/ProcessBuilder;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 208
    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    if-eqz p2, :cond_1

    .line 209
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 210
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    goto :goto_0

    .line 211
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    .line 213
    invoke-virtual {v0, p1}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 215
    :cond_2
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    iput-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    .line 216
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v0, Ljava/io/OutputStreamWriter;

    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    .line 217
    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    .line 219
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda5;-><init>(Lcom/pikafish/xiangqi/UciEngine;)V

    const-string v2, "pikafish-reader"

    invoke-direct {p1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 220
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 221
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    const-string p1, "uci"

    .line 223
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    :cond_3
    const-string p1, "uciok"

    const-wide/16 v0, 0x14

    .line 225
    invoke-direct {p0, v0, v1}, Lcom/pikafish/xiangqi/UciEngine;->nextLine(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz p2, :cond_4

    .line 229
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 230
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setoption name EvalFile value "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 232
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setoption name Threads value "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    .line 233
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setoption name Hash value "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    const-string p1, "isready"

    .line 234
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/UciEngine;->send(Ljava/lang/String;)V

    :cond_5
    const-string p1, "readyok"

    const-wide/16 p2, 0x1e

    .line 236
    invoke-direct {p0, p2, p3}, Lcom/pikafish/xiangqi/UciEngine;->nextLine(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 241
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_6

    .line 265
    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->destroyProcess()V

    return-void

    .line 244
    :cond_6
    :try_start_2
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance p2, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda6;-><init>(Lcom/pikafish/xiangqi/UciEngine;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 250
    :goto_1
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_9

    .line 251
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->jobs:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p1}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    .line 252
    iget-object p2, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_3

    .line 255
    :cond_7
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 260
    :try_start_3
    iget-object p2, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-nez p2, :cond_9

    .line 261
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_8

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_8
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 262
    :goto_2
    iget-object p2, p0, Lcom/pikafish/xiangqi/UciEngine;->main:Landroid/os/Handler;

    new-instance p3, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda7;

    invoke-direct {p3, p0, p1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda7;-><init>(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 258
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 265
    :cond_9
    :goto_3
    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->destroyProcess()V

    return-void

    :goto_4
    invoke-direct {p0}, Lcom/pikafish/xiangqi/UciEngine;->destroyProcess()V

    .line 266
    throw p1
.end method

.method private send(Ljava/lang/String;)V
    .locals 5

    const-string v0, "\u65e0\u6cd5\u5411\u5f15\u64ce\u5199\u5165\u547d\u4ee4\uff1a"

    .line 294
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 295
    :try_start_0
    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 299
    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 300
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->newLine()V

    .line 301
    iget-object p1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 305
    :try_start_2
    monitor-exit v1

    return-void

    :catch_0
    move-exception p1

    .line 303
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 296
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u5f15\u64ce\u672a\u542f\u52a8"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 305
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method


# virtual methods
.method public analyze(Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V
    .locals 7

    .line 130
    new-instance v6, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;

    move-object v0, v6

    move-object v1, p0

    move v2, p3

    move-object v3, p1

    move v4, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;-><init>(Lcom/pikafish/xiangqi/UciEngine;ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    invoke-direct {p0, v6}, Lcom/pikafish/xiangqi/UciEngine;->enqueue(Ljava/lang/Runnable;)V

    return-void
.end method

.method public close()V
    .locals 3

    .line 162
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->jobs:Ljava/util/concurrent/BlockingQueue;

    new-instance v1, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    .line 167
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 169
    :try_start_0
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    if-eqz v1, :cond_1

    const-string v2, "quit\n"

    .line 170
    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 171
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    .line 176
    :catch_0
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 177
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->process:Ljava/lang/Process;

    if-eqz v0, :cond_2

    .line 179
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Process;)V

    const-string v0, "pikafish-reaper"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    return-void

    .line 176
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public newGame()V
    .locals 1

    .line 93
    new-instance v0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda13;-><init>(Lcom/pikafish/xiangqi/UciEngine;)V

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/UciEngine;->enqueue(Ljava/lang/Runnable;)V

    return-void
.end method

.method public search(Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V
    .locals 1

    .line 103
    new-instance v0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;-><init>(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/UciEngine;->enqueue(Ljava/lang/Runnable;)V

    return-void
.end method

.method public start(Ljava/lang/String;Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$Listener;)V
    .locals 7

    .line 68
    iput-object p5, p0, Lcom/pikafish/xiangqi/UciEngine;->listener:Lcom/pikafish/xiangqi/UciEngine$Listener;

    .line 69
    new-instance p5, Ljava/lang/Thread;

    new-instance v6, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda8;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda8;-><init>(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;Ljava/lang/String;II)V

    const-string p1, "pikafish-engine"

    invoke-direct {p5, v6, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 72
    invoke-virtual {p5}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public stopSearch()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine;->writeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_0
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    if-eqz v1, :cond_0

    const-string v2, "stop"

    .line 82
    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 83
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v1}, Ljava/io/BufferedWriter;->newLine()V

    .line 84
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    .line 89
    :catch_0
    :cond_0
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

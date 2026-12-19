.class final Lcom/feisha/chesshelper/core/CloudEngine$Session;
.super Ljava/lang/Object;
.source "CloudEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/CloudEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\nJ\u0006\u0010\u0019\u001a\u00020\u0017R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0017\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/CloudEngine$Session;",
        "",
        "ws",
        "Lokhttp3/WebSocket;",
        "<init>",
        "(Lokhttp3/WebSocket;)V",
        "getWs",
        "()Lokhttp3/WebSocket;",
        "queue",
        "Ljava/util/concurrent/LinkedBlockingQueue;",
        "",
        "getQueue",
        "()Ljava/util/concurrent/LinkedBlockingQueue;",
        "lock",
        "getLock",
        "()Ljava/lang/Object;",
        "alive",
        "",
        "getAlive",
        "()Z",
        "setAlive",
        "(Z)V",
        "send",
        "",
        "text",
        "close",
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


# instance fields
.field private volatile alive:Z

.field private final lock:Ljava/lang/Object;

.field private final queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ws:Lokhttp3/WebSocket;


# direct methods
.method public constructor <init>(Lokhttp3/WebSocket;)V
    .locals 1

    const-string v0, "ws"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->ws:Lokhttp3/WebSocket;

    .line 91
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 92
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->lock:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 3

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    .line 105
    :try_start_0
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->ws:Lokhttp3/WebSocket;

    const-string v1, "bye"

    const/16 v2, 0x3e8

    invoke-interface {v0, v2, v1}, Lokhttp3/WebSocket;->close(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final getAlive()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    return v0
.end method

.method public final getLock()Ljava/lang/Object;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method public final getQueue()Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object v0
.end method

.method public final getWs()Lokhttp3/WebSocket;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->ws:Lokhttp3/WebSocket;

    return-object v0
.end method

.method public final send(Ljava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    iget-boolean v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    if-nez v0, :cond_0

    return-void

    .line 97
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->ws:Lokhttp3/WebSocket;

    invoke-interface {v0, p1}, Lokhttp3/WebSocket;->send(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const/4 p1, 0x0

    .line 99
    iput-boolean p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    return-void
.end method

.method public final setAlive(Z)V
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$Session;->alive:Z

    return-void
.end method

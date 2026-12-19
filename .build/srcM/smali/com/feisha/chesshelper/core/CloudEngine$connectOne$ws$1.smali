.class public final Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;
.super Lokhttp3/WebSocketListener;
.source "CloudEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/feisha/chesshelper/core/CloudEngine;->connectOne(I)Lcom/feisha/chesshelper/core/CloudEngine$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\"\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0016J \u0010\r\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0007H\u0016\u00a8\u0006\u0011"
    }
    d2 = {
        "com/feisha/chesshelper/core/CloudEngine$connectOne$ws$1",
        "Lokhttp3/WebSocketListener;",
        "onMessage",
        "",
        "webSocket",
        "Lokhttp3/WebSocket;",
        "text",
        "",
        "onFailure",
        "t",
        "",
        "response",
        "Lokhttp3/Response;",
        "onClosed",
        "code",
        "",
        "reason",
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
.field final synthetic $holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;


# direct methods
.method constructor <init>([Lcom/feisha/chesshelper/core/CloudEngine$Session;)V
    .locals 0

    iput-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;->$holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;

    .line 138
    invoke-direct {p0}, Lokhttp3/WebSocketListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Lokhttp3/WebSocket;ILjava/lang/String;)V
    .locals 0

    const-string p2, "webSocket"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "reason"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    iget-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;->$holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->setAlive(Z)V

    :cond_0
    return-void
.end method

.method public onFailure(Lokhttp3/WebSocket;Ljava/lang/Throwable;Lokhttp3/Response;)V
    .locals 0

    const-string p3, "webSocket"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "t"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    iget-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;->$holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->setAlive(Z)V

    .line 145
    :cond_0
    iget-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;->$holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;

    aget-object p1, p1, p2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p2, "__fail__"

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public onMessage(Lokhttp3/WebSocket;Ljava/lang/String;)V
    .locals 1

    const-string v0, "webSocket"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "text"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;->$holder:[Lcom/feisha/chesshelper/core/CloudEngine$Session;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

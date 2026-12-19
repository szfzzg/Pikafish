.class public final Lcom/feisha/chesshelper/core/MiniBoard$tick$1;
.super Ljava/lang/Object;
.source "MiniBoard.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/MiniBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/feisha/chesshelper/core/MiniBoard$tick$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 205
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getOn$p()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 206
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCurrentFen()Ljava/lang/String;

    move-result-object v0

    .line 207
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCureentBest()Ljava/lang/String;

    move-result-object v1

    .line 208
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCureentPonder()Ljava/lang/String;

    move-result-object v2

    .line 209
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getLastFen$p()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getLastBest$p()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getLastPonder$p()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 210
    :cond_1
    sget-object v3, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-static {v0}, Lcom/feisha/chesshelper/core/MiniBoard;->access$setLastFen$p(Ljava/lang/String;)V

    .line 211
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-static {v1}, Lcom/feisha/chesshelper/core/MiniBoard;->access$setLastBest$p(Ljava/lang/String;)V

    .line 212
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-static {v2}, Lcom/feisha/chesshelper/core/MiniBoard;->access$setLastPonder$p(Ljava/lang/String;)V

    .line 213
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getBoardView$p()Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->invalidate()V

    .line 215
    :cond_2
    invoke-static {}, Lcom/feisha/chesshelper/core/MiniBoard;->access$getMain$p()Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

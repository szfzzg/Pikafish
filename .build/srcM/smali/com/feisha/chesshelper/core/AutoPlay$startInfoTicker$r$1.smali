.class public final Lcom/feisha/chesshelper/core/AutoPlay$startInfoTicker$r$1;
.super Ljava/lang/Object;
.source "AutoPlay.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/feisha/chesshelper/core/AutoPlay;->startInfoTicker()V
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
        "com/feisha/chesshelper/core/AutoPlay$startInfoTicker$r$1",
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

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 336
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-static {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->access$refreshInfo(Lcom/feisha/chesshelper/core/AutoPlay;)V

    .line 337
    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getMain$p()Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

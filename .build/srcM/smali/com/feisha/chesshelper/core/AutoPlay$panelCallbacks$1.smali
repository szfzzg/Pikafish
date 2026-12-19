.class public final Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;
.super Ljava/lang/Object;
.source "AutoPlay.kt"

# interfaces
.implements Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/AutoPlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0008\u0010\u0005\u001a\u00020\u0003H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016J\u0008\u0010\u0007\u001a\u00020\u0003H\u0016J\u0008\u0010\u0008\u001a\u00020\u0003H\u0016J\u0008\u0010\t\u001a\u00020\u0003H\u0016J\u0008\u0010\n\u001a\u00020\u0003H\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/feisha/chesshelper/core/AutoPlay$panelCallbacks$1",
        "Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;",
        "onPlayToggle",
        "",
        "onManualToggle",
        "onBoardToggle",
        "onChange",
        "onFlash",
        "onSave",
        "onCopyFen",
        "onClose",
        "onTimeStep",
        "delta",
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
.method public static synthetic $r8$lambda$PiLkJw6Xd46vJDE8kKpQmYBdPbw()V
    .locals 0

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;->onSave$lambda$0()V

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onSave$lambda$0()V
    .locals 1

    .line 298
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->savePgn()V

    return-void
.end method


# virtual methods
.method public onBoardToggle()V
    .locals 2

    .line 278
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/MiniBoard;->toggle()V

    .line 279
    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getPanel$p()Lcom/feisha/chesshelper/core/FloatPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/MiniBoard;->isOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setBoard(Z)V

    :cond_0
    return-void
.end method

.method public onChange()V
    .locals 2

    .line 284
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    const-string v1, "stop\n"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 285
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setGChange(Z)V

    .line 286
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setGFresh(Z)V

    .line 287
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u53d8\u62db"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void
.end method

.method public onClose()V
    .locals 2

    .line 306
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u5df2\u5173\u95ed\u6d6e\u7a97"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 307
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->stop()V

    return-void
.end method

.method public onCopyFen()V
    .locals 1

    .line 302
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->copyFen()V

    return-void
.end method

.method public onFlash()V
    .locals 2

    .line 291
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    const-string v1, "stop\n"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 292
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setGFresh(Z)V

    .line 293
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u7acb\u5373\u51fa\u62db"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void
.end method

.method public onManualToggle()V
    .locals 4

    .line 260
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->getGManual()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setGManual(Z)V

    .line 261
    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getPanel$p()Lcom/feisha/chesshelper/core/FloatPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->getGManual()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    .line 262
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->getGManual()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u5f00\uff08\u53ea\u601d\u8003\uff0c\u4e0d\u8d70\u5b50\uff09"

    goto :goto_0

    :cond_1
    const-string v1, "\u5173"

    :goto_0
    const-string v3, "\u601d\u8003\u6a21\u5f0f\uff1a"

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 264
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/AutoPlay;->setGStopReq(Z)V

    .line 265
    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getPlayThread$p()Ljava/lang/Thread;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 266
    :cond_2
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->getGManual()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 267
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setIi(I)V

    .line 268
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setStrCurrentMoves(Ljava/lang/String;)V

    .line 269
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->setStrCureentTips(Ljava/lang/String;)V

    .line 270
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u5206\u6790\u5f00\u59cb\uff08\u53ea\u601d\u8003\uff0c\u8bf7\u81ea\u5df1\u8d70\u68cb\uff09"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void

    .line 272
    :cond_3
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u5206\u6790\u7ed3\u675f\uff0c\u6062\u590d\u81ea\u52a8\u8d70\u68cb"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 273
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/AutoPlay;->setGFresh(Z)V

    return-void
.end method

.method public onPlayToggle()V
    .locals 1

    .line 257
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->togglePlay()V

    return-void
.end method

.method public onSave()V
    .locals 2

    .line 297
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u4fdd\u5b58\u68cb\u8c31"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 298
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onTimeStep(I)V
    .locals 6

    .line 311
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-static {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->access$timeIndex(Lcom/feisha/chesshelper/core/AutoPlay;)I

    move-result v0

    add-int/2addr v0, p1

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object p1

    array-length p1, p1

    rem-int/2addr v0, p1

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object p1

    array-length p1, p1

    add-int/2addr v0, p1

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object p1

    array-length p1, p1

    rem-int/2addr v0, p1

    .line 312
    sget-object p1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object v1

    aget-wide v2, v1, v0

    const/16 v1, 0x3e8

    int-to-double v4, v1

    mul-double/2addr v2, v4

    double-to-int v1, v2

    invoke-virtual {p1, v1}, Lcom/feisha/chesshelper/core/Cfg;->setGoTime(I)V

    .line 313
    sget-object p1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/Cfg;->rebuildGoCmd()V

    .line 314
    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getPanel$p()Lcom/feisha/chesshelper/core/FloatPanel;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object v2

    aget-wide v3, v2, v0

    invoke-static {v1, v3, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->access$fmtTime(Lcom/feisha/chesshelper/core/AutoPlay;D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setTimeText(Ljava/lang/String;)V

    .line 315
    :cond_0
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->access$getGt$p()[D

    move-result-object v1

    aget-wide v0, v1, v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u601d\u8003\u65f6\u95f4\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u79d2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

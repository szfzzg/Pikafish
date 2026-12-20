.class public interface abstract Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;
.super Ljava/lang/Object;
.source "FloatPanel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/FloatPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callbacks"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0008\u0010\u0004\u001a\u00020\u0003H&J\u0008\u0010\u0005\u001a\u00020\u0003H&J\u0008\u0010\u0006\u001a\u00020\u0003H&J\u0008\u0010\u0007\u001a\u00020\u0003H&J\u0008\u0010\u0008\u001a\u00020\u0003H&J\u0008\u0010\t\u001a\u00020\u0003H&J\u0008\u0010\n\u001a\u00020\u0003H&J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\rH&\u00a8\u0006\u000e\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;",
        "",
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


# virtual methods
.method public abstract onBoardToggle()V
.end method

.method public abstract onChange()V
.end method

.method public abstract onClose()V
.end method

.method public abstract onCopyFen()V
.end method

.method public abstract onFlash()V
.end method

.method public abstract onManualToggle()V
.end method

.method public abstract onPlayToggle()V
.end method

.method public abstract onSave()V
.end method

.method public abstract onTimeStep(I)V
.end method

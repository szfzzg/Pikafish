.class public final Lcom/feisha/chesshelper/core/ScreenCap$initInner$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenCap.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/feisha/chesshelper/core/ScreenCap;->initInner(Landroid/content/Context;ILandroid/content/Intent;)Z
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
        "com/feisha/chesshelper/core/ScreenCap$initInner$1",
        "Landroid/media/projection/MediaProjection$Callback;",
        "onStop",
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

    .line 92
    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 2

    .line 94
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u622a\u5c4f\u6388\u6743\u5df2\u505c\u6b62"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 95
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/ScreenCap;->release()V

    return-void
.end method

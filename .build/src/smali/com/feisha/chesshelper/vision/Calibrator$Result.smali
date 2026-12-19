.class public final Lcom/feisha/chesshelper/vision/Calibrator$Result;
.super Ljava/lang/Object;
.source "Calibrator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/vision/Calibrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final alert:Z

.field public final message:Ljava/lang/String;

.field public final ok:Z


# direct methods
.method constructor <init>(ZLjava/lang/String;Z)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-boolean p1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok:Z

    .line 26
    iput-object p2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->message:Ljava/lang/String;

    .line 27
    iput-boolean p3, p0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->alert:Z

    return-void
.end method

.method static fail(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 3

    .line 31
    new-instance v0, Lcom/feisha/chesshelper/vision/Calibrator$Result;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, p0, v2}, Lcom/feisha/chesshelper/vision/Calibrator$Result;-><init>(ZLjava/lang/String;Z)V

    return-object v0
.end method

.method static ok(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 3

    .line 39
    new-instance v0, Lcom/feisha/chesshelper/vision/Calibrator$Result;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/feisha/chesshelper/vision/Calibrator$Result;-><init>(ZLjava/lang/String;Z)V

    return-object v0
.end method

.method static toast(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;
    .locals 2

    .line 35
    new-instance v0, Lcom/feisha/chesshelper/vision/Calibrator$Result;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, v1}, Lcom/feisha/chesshelper/vision/Calibrator$Result;-><init>(ZLjava/lang/String;Z)V

    return-object v0
.end method

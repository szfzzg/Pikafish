.class public final Lcom/feisha/chesshelper/vision/Cv$Circle;
.super Ljava/lang/Object;
.source "Cv.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/vision/Cv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Circle"
.end annotation


# instance fields
.field public final radius:D

.field public final x:D

.field public final y:D


# direct methods
.method public constructor <init>(DDD)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-wide p1, p0, Lcom/feisha/chesshelper/vision/Cv$Circle;->x:D

    .line 33
    iput-wide p3, p0, Lcom/feisha/chesshelper/vision/Cv$Circle;->y:D

    .line 34
    iput-wide p5, p0, Lcom/feisha/chesshelper/vision/Cv$Circle;->radius:D

    return-void
.end method

.class public final Lcom/feisha/chesshelper/vision/VLog;
.super Ljava/lang/Object;
.source "VLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/vision/VLog$Sink;
    }
.end annotation


# static fields
.field public static volatile sink:Lcom/feisha/chesshelper/vision/VLog$Sink;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 1

    .line 16
    sget-object v0, Lcom/feisha/chesshelper/vision/VLog;->sink:Lcom/feisha/chesshelper/vision/VLog$Sink;

    if-eqz v0, :cond_0

    .line 19
    :try_start_0
    invoke-interface {v0, p0}, Lcom/feisha/chesshelper/vision/VLog$Sink;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

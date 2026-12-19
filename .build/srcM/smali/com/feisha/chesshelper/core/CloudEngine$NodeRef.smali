.class final Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;
.super Ljava/lang/Object;
.source "CloudEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/CloudEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NodeRef"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;",
        "",
        "nodeId",
        "",
        "channel",
        "token",
        "relay",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getNodeId",
        "()Ljava/lang/String;",
        "getChannel",
        "getToken",
        "getRelay",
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
.field private final channel:Ljava/lang/String;

.field private final nodeId:Ljava/lang/String;

.field private final relay:Ljava/lang/String;

.field private final token:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "nodeId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "token"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "relay"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->nodeId:Ljava/lang/String;

    iput-object p2, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->channel:Ljava/lang/String;

    iput-object p3, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->token:Ljava/lang/String;

    iput-object p4, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->relay:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getChannel()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->channel:Ljava/lang/String;

    return-object v0
.end method

.method public final getNodeId()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->nodeId:Ljava/lang/String;

    return-object v0
.end method

.method public final getRelay()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->relay:Ljava/lang/String;

    return-object v0
.end method

.method public final getToken()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->token:Ljava/lang/String;

    return-object v0
.end method

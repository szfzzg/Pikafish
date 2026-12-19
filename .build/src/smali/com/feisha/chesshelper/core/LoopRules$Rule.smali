.class public final Lcom/feisha/chesshelper/core/LoopRules$Rule;
.super Ljava/lang/Object;
.source "LoopRules.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/LoopRules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rule"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\t\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/LoopRules$Rule;",
        "",
        "kw",
        "",
        "back",
        "",
        "delayMs",
        "",
        "<init>",
        "(Ljava/lang/String;ZJ)V",
        "getKw",
        "()Ljava/lang/String;",
        "getBack",
        "()Z",
        "getDelayMs",
        "()J",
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
.field private final back:Z

.field private final delayMs:J

.field private final kw:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZJ)V
    .locals 1

    const-string v0, "kw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->kw:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->back:Z

    iput-wide p3, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->delayMs:J

    return-void
.end method


# virtual methods
.method public final getBack()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->back:Z

    return v0
.end method

.method public final getDelayMs()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->delayMs:J

    return-wide v0
.end method

.method public final getKw()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/feisha/chesshelper/core/LoopRules$Rule;->kw:Ljava/lang/String;

    return-object v0
.end method

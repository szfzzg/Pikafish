.class final Lcom/feisha/chesshelper/core/MiniBoard$BoardState;
.super Ljava/lang/Object;
.source "MiniBoard.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/MiniBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BoardState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/MiniBoard$BoardState;",
        "",
        "fen",
        "",
        "best",
        "ponder",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getFen",
        "()Ljava/lang/String;",
        "getBest",
        "getPonder",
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
.field private final best:Ljava/lang/String;

.field private final fen:Ljava/lang/String;

.field private final ponder:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "fen"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "best"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ponder"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->fen:Ljava/lang/String;

    iput-object p2, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->best:Ljava/lang/String;

    iput-object p3, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->ponder:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getBest()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->best:Ljava/lang/String;

    return-object v0
.end method

.method public final getFen()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->fen:Ljava/lang/String;

    return-object v0
.end method

.method public final getPonder()Ljava/lang/String;
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;->ponder:Ljava/lang/String;

    return-object v0
.end method

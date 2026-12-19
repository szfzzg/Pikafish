.class public final Lcom/feisha/chesshelper/core/OpeningBook$Item;
.super Ljava/lang/Object;
.source "OpeningBook.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/OpeningBook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003JE\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\r\u00a8\u0006 "
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/OpeningBook$Item;",
        "",
        "move",
        "",
        "score",
        "",
        "win",
        "draw",
        "lost",
        "memo",
        "<init>",
        "(Ljava/lang/String;IIIILjava/lang/String;)V",
        "getMove",
        "()Ljava/lang/String;",
        "getScore",
        "()I",
        "getWin",
        "getDraw",
        "getLost",
        "getMemo",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final draw:I

.field private final lost:I

.field private final memo:Ljava/lang/String;

.field private final move:Ljava/lang/String;

.field private final score:I

.field private final win:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIILjava/lang/String;)V
    .locals 1

    const-string v0, "move"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "memo"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    .line 66
    iput p2, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    .line 67
    iput p3, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    .line 68
    iput p4, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    .line 69
    iput p5, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    .line 70
    iput-object p6, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/feisha/chesshelper/core/OpeningBook$Item;Ljava/lang/String;IIIILjava/lang/String;ILjava/lang/Object;)Lcom/feisha/chesshelper/core/OpeningBook$Item;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget p3, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget p4, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    :cond_3
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_4

    iget p5, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    :cond_4
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_5

    iget-object p6, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    :cond_5
    move p7, p5

    move-object p8, p6

    move p5, p3

    move p6, p4

    move-object p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/feisha/chesshelper/core/OpeningBook$Item;->copy(Ljava/lang/String;IIIILjava/lang/String;)Lcom/feisha/chesshelper/core/OpeningBook$Item;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    return v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;IIIILjava/lang/String;)Lcom/feisha/chesshelper/core/OpeningBook$Item;
    .locals 8

    const-string v0, "move"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "memo"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/feisha/chesshelper/core/OpeningBook$Item;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/feisha/chesshelper/core/OpeningBook$Item;-><init>(Ljava/lang/String;IIIILjava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;

    iget-object v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    iget-object v3, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    iget v3, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    iget v3, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    iget v3, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    iget v3, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    iget-object p1, p1, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getDraw()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    return v0
.end method

.method public final getLost()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    return v0
.end method

.method public final getMemo()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    return-object v0
.end method

.method public final getMove()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    return-object v0
.end method

.method public final getScore()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    return v0
.end method

.method public final getWin()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->move:Ljava/lang/String;

    iget v1, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->score:I

    iget v2, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->win:I

    iget v3, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->draw:I

    iget v4, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->lost:I

    iget-object v5, p0, Lcom/feisha/chesshelper/core/OpeningBook$Item;->memo:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Item(move="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", score="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", win="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", draw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", memo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

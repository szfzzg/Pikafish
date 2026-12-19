.class public final Lcom/pikafish/xiangqi/Board$Move;
.super Ljava/lang/Object;
.source "Board.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pikafish/xiangqi/Board;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Move"
.end annotation


# instance fields
.field public final fc:I

.field public final fr:I

.field public final tc:I

.field public final tr:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 385
    iput p1, p0, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    .line 386
    iput p2, p0, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    .line 387
    iput p3, p0, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    .line 388
    iput p4, p0, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lcom/pikafish/xiangqi/Board$Move;
    .locals 5

    const-string v0, "\u975e\u6cd5\u7740\u6cd5"

    if-eqz p0, :cond_1

    .line 396
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    .line 399
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const-string v2, "abcdefghi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v3, 0x1

    .line 400
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    const/4 v4, 0x2

    .line 401
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v4, 0x3

    .line 402
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    if-ltz v1, :cond_0

    if-ltz v2, :cond_0

    if-ltz v3, :cond_0

    const/16 v4, 0x9

    if-gt v3, v4, :cond_0

    if-ltz p0, :cond_0

    if-gt p0, v4, :cond_0

    .line 406
    new-instance v0, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {v0, v3, v1, p0, v2}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    return-object v0

    .line 404
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 397
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 411
    instance-of v0, p1, Lcom/pikafish/xiangqi/Board$Move;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 414
    :cond_0
    check-cast p1, Lcom/pikafish/xiangqi/Board$Move;

    .line 415
    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    iget v2, p1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    iget v2, p1, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    iget v2, p1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    iget p1, p1, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    if-ne v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 420
    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    mul-int/lit8 v0, v0, 0x9

    iget v1, p0, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0xa

    iget v1, p0, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x9

    iget v1, p0, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 425
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/Board$Move;->uci()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uci()Ljava/lang/String;
    .locals 5

    .line 392
    iget v0, p0, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    const-string v1, "abcdefghi"

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iget v2, p0, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    iget v3, p0, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget v3, p0, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

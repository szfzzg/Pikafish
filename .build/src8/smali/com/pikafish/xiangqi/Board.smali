.class public final Lcom/pikafish/xiangqi/Board;
.super Ljava/lang/Object;
.source "Board.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pikafish/xiangqi/Board$Move;
    }
.end annotation


# static fields
.field public static final BLACK:C = 'b'

.field private static final DIAG:[[I

.field private static final FILES:Ljava/lang/String; = "abcdefghi"

.field private static final HORSE:[[I

.field private static final ORTHO:[[I

.field public static final RED:C = 'r'

.field public static final START_FEN:Ljava/lang/String; = "rnbakabnr/9/1c5c1/p1p1p1p1p/9/9/P1P1P1P1P/1C5C1/9/RNBAKABNR w - - 0 1"


# instance fields
.field public fullmove:I

.field public grid:[[C

.field public halfmove:I

.field public side:C


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 18
    filled-new-array {v0, v1}, [I

    move-result-object v2

    const/4 v3, -0x1

    filled-new-array {v3, v1}, [I

    move-result-object v4

    filled-new-array {v1, v0}, [I

    move-result-object v5

    filled-new-array {v1, v3}, [I

    move-result-object v1

    filled-new-array {v2, v4, v5, v1}, [[I

    move-result-object v1

    sput-object v1, Lcom/pikafish/xiangqi/Board;->ORTHO:[[I

    .line 19
    filled-new-array {v0, v0}, [I

    move-result-object v1

    filled-new-array {v0, v3}, [I

    move-result-object v2

    filled-new-array {v3, v0}, [I

    move-result-object v4

    filled-new-array {v3, v3}, [I

    move-result-object v5

    filled-new-array {v1, v2, v4, v5}, [[I

    move-result-object v1

    sput-object v1, Lcom/pikafish/xiangqi/Board;->DIAG:[[I

    const/4 v1, 0x2

    .line 20
    filled-new-array {v1, v0}, [I

    move-result-object v4

    filled-new-array {v1, v3}, [I

    move-result-object v5

    const/4 v2, -0x2

    filled-new-array {v2, v0}, [I

    move-result-object v6

    filled-new-array {v2, v3}, [I

    move-result-object v7

    filled-new-array {v0, v1}, [I

    move-result-object v8

    filled-new-array {v0, v2}, [I

    move-result-object v9

    filled-new-array {v3, v1}, [I

    move-result-object v10

    filled-new-array {v3, v2}, [I

    move-result-object v11

    filled-new-array/range {v4 .. v11}, [[I

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/Board;->HORSE:[[I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    const/16 v1, 0x9

    .line 25
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[C

    iput-object v0, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    const/16 v0, 0x72

    .line 26
    iput-char v0, p0, Lcom/pikafish/xiangqi/Board;->side:C

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    const/4 v0, 0x1

    .line 28
    iput v0, p0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    const-string v0, "rnbakabnr/9/1c5c1/p1p1p1p1p/9/9/P1P1P1P1P/1C5C1/9/RNBAKABNR w - - 0 1"

    .line 31
    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/Board;->loadFen(Ljava/lang/String;)V

    return-void
.end method

.method private addIfPossible(Ljava/util/List;IIIIC)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;IIIIC)V"
        }
    .end annotation

    if-ltz p4, :cond_2

    const/16 v0, 0x9

    if-gt p4, v0, :cond_2

    if-ltz p5, :cond_2

    const/16 v0, 0x8

    if-le p5, v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v0, p4

    aget-char v0, v0, p5

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_1

    .line 168
    invoke-static {v0}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v0

    if-eq v0, p6, :cond_2

    .line 169
    :cond_1
    new-instance p6, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {p6, p2, p3, p4, p5}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-interface {p1, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public static colorOf(C)C
    .locals 0

    .line 35
    invoke-static {p0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x72

    goto :goto_0

    :cond_0
    const/16 p0, 0x62

    :goto_0
    return p0
.end method

.method private inPalace(CII)Z
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-lt p3, v0, :cond_2

    const/4 v0, 0x5

    if-le p3, v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 p3, 0x72

    const/4 v0, 0x1

    if-ne p1, p3, :cond_1

    if-ltz p2, :cond_2

    const/4 p1, 0x2

    if-gt p2, p1, :cond_2

    goto :goto_0

    :cond_1
    const/4 p1, 0x7

    if-lt p2, p1, :cond_2

    const/16 p1, 0x9

    if-gt p2, p1, :cond_2

    :goto_0
    move v1, v0

    :cond_2
    :goto_1
    return v1
.end method

.method public static pieceName(C)C
    .locals 3

    const/16 v0, 0x4b

    if-eq p0, v0, :cond_7

    const/16 v0, 0x4e

    const v1, 0x9a6c

    if-eq p0, v0, :cond_6

    const/16 v0, 0x50

    if-eq p0, v0, :cond_5

    const/16 v0, 0x52

    const v2, 0x8f66

    if-eq p0, v0, :cond_4

    const/16 v0, 0x6b

    if-eq p0, v0, :cond_3

    const/16 v0, 0x6e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x70

    if-eq p0, v0, :cond_1

    const/16 v0, 0x72

    if-eq p0, v0, :cond_0

    const/16 v0, 0x70ae

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    return p0

    :pswitch_0
    return v0

    :pswitch_1
    const p0, 0x8c61

    return p0

    :pswitch_2
    const/16 p0, 0x58eb

    return p0

    :pswitch_3
    return v0

    :pswitch_4
    const/16 p0, 0x76f8

    return p0

    :pswitch_5
    const/16 p0, 0x4ed5

    return p0

    :cond_0
    return v2

    :cond_1
    const/16 p0, 0x5352

    return p0

    :cond_2
    return v1

    :cond_3
    const/16 p0, 0x5c06

    return p0

    :cond_4
    return v2

    :cond_5
    const/16 p0, 0x5175

    return p0

    :cond_6
    return v1

    :cond_7
    const/16 p0, 0x5e05

    return p0

    :pswitch_data_0
    .packed-switch 0x41
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x61
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public applyMove(Lcom/pikafish/xiangqi/Board$Move;)C
    .locals 5

    .line 133
    iget-object v0, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v1, p1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    aget-object v0, v0, v1

    iget v1, p1, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    aget-char v0, v0, v1

    .line 134
    iget-object v1, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v2, p1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    aget-object v1, v1, v2

    iget v2, p1, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    aget-char v1, v1, v2

    const/16 v2, 0x2e

    if-eq v0, v2, :cond_4

    .line 138
    iget-object v3, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v4, p1, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    aget-object v3, v3, v4

    iget v4, p1, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    aput-char v0, v3, v4

    .line 139
    iget-object v3, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v4, p1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    aget-object v3, v3, v4

    iget p1, p1, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    aput-char v2, v3, p1

    .line 140
    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    const/16 v0, 0x50

    if-eq p1, v0, :cond_1

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    iget p1, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 141
    iput p1, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    .line 145
    :goto_1
    iget-char p1, p0, Lcom/pikafish/xiangqi/Board;->side:C

    const/16 v0, 0x62

    if-ne p1, v0, :cond_2

    .line 146
    iget v2, p0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    :cond_2
    const/16 v2, 0x72

    if-ne p1, v2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v2

    .line 148
    :goto_2
    iput-char v0, p0, Lcom/pikafish/xiangqi/Board;->side:C

    return v1

    .line 136
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u8d77\u70b9\u6ca1\u6709\u68cb\u5b50"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public copy()Lcom/pikafish/xiangqi/Board;
    .locals 6

    .line 122
    new-instance v0, Lcom/pikafish/xiangqi/Board;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/Board;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 124
    iget-object v3, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v3, v3, v2

    iget-object v4, v0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v4, v4, v2

    const/16 v5, 0x9

    invoke-static {v3, v1, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 126
    :cond_0
    iget-char v1, p0, Lcom/pikafish/xiangqi/Board;->side:C

    iput-char v1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 127
    iget v1, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    iput v1, v0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    .line 128
    iget v1, p0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    iput v1, v0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    return-object v0
.end method

.method public fen()Ljava/lang/String;
    .locals 8

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x9

    move v2, v1

    :goto_0
    if-ltz v2, :cond_5

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1
    if-ge v4, v1, :cond_2

    .line 98
    iget-object v6, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v6, v6, v2

    aget-char v6, v6, v4

    const/16 v7, 0x2e

    if-ne v6, v7, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_0
    if-lez v5, :cond_1

    .line 103
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v5, v3

    .line 106
    :cond_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    if-lez v5, :cond_3

    .line 110
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_3
    if-lez v2, :cond_4

    const/16 v3, 0x2f

    .line 113
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 116
    :cond_5
    iget-char v1, p0, Lcom/pikafish/xiangqi/Board;->side:C

    const/16 v2, 0x72

    if-ne v1, v2, :cond_6

    const-string v1, " w - - "

    goto :goto_3

    :cond_6
    const-string v1, " b - - "

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    iget v1, p0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public findKing(C)[I
    .locals 4

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    const/16 p1, 0x4b

    goto :goto_0

    :cond_0
    const/16 p1, 0x6b

    :goto_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    const/16 v2, 0xa

    if-ge v1, v2, :cond_3

    move v2, v0

    :goto_2
    const/16 v3, 0x9

    if-ge v2, v3, :cond_2

    .line 306
    iget-object v3, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v3, v3, v1

    aget-char v3, v3, v2

    if-ne v3, p1, :cond_1

    .line 307
    filled-new-array {v1, v2}, [I

    move-result-object p1

    return-object p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public isInCheck()Z
    .locals 1

    .line 332
    iget-char v0, p0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/Board;->isInCheck(C)Z

    move-result v0

    return v0
.end method

.method public isInCheck(C)Z
    .locals 9

    .line 336
    invoke-virtual {p0, p1}, Lcom/pikafish/xiangqi/Board;->findKing(C)[I

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v2, 0x72

    if-ne p1, v2, :cond_1

    const/16 v2, 0x62

    :cond_1
    const/4 p1, 0x0

    move v3, p1

    :goto_0
    const/16 v4, 0xa

    if-ge v3, v4, :cond_6

    move v4, p1

    :goto_1
    const/16 v5, 0x9

    if-ge v4, v5, :cond_5

    .line 343
    iget-object v5, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v5, v5, v3

    aget-char v5, v5, v4

    const/16 v6, 0x2e

    if-eq v5, v6, :cond_4

    .line 344
    invoke-static {v5}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v5

    if-eq v5, v2, :cond_2

    goto :goto_2

    .line 347
    :cond_2
    invoke-virtual {p0, v3, v4}, Lcom/pikafish/xiangqi/Board;->pseudoMovesFrom(II)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/pikafish/xiangqi/Board$Move;

    .line 348
    iget v7, v6, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    aget v8, v0, p1

    if-ne v7, v8, :cond_3

    iget v6, v6, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    aget v7, v0, v1

    if-ne v6, v7, :cond_3

    return v1

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 354
    :cond_6
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/Board;->kingsFace()Z

    move-result p1

    return p1
.end method

.method public kingsFace()Z
    .locals 7

    const/16 v0, 0x72

    .line 315
    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/Board;->findKing(C)[I

    move-result-object v0

    const/16 v1, 0x62

    .line 316
    invoke-virtual {p0, v1}, Lcom/pikafish/xiangqi/Board;->findKing(C)[I

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    const/4 v3, 0x1

    .line 317
    aget v4, v0, v3

    aget v5, v1, v3

    if-eq v4, v5, :cond_0

    goto :goto_1

    .line 321
    :cond_0
    aget v5, v0, v2

    aget v6, v1, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 322
    aget v0, v0, v2

    aget v1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v5, v3

    :goto_0
    if-ge v5, v0, :cond_2

    .line 324
    iget-object v1, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v1, v1, v5

    aget-char v1, v1, v4

    const/16 v6, 0x2e

    if-eq v1, v6, :cond_1

    return v2

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return v3

    :cond_3
    :goto_1
    return v2
.end method

.method public legalMoves()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;"
        }
    .end annotation

    .line 358
    iget-char v0, p0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/Board;->legalMoves(C)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public legalMoves(C)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C)",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;"
        }
    .end annotation

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_4

    move v3, v1

    :goto_1
    const/16 v4, 0x9

    if-ge v3, v4, :cond_3

    .line 365
    iget-object v4, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v4, v4, v2

    aget-char v4, v4, v3

    const/16 v5, 0x2e

    if-eq v4, v5, :cond_2

    .line 366
    invoke-static {v4}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v4

    if-eq v4, p1, :cond_0

    goto :goto_3

    .line 369
    :cond_0
    invoke-virtual {p0, v2, v3}, Lcom/pikafish/xiangqi/Board;->pseudoMovesFrom(II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/pikafish/xiangqi/Board$Move;

    .line 370
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/Board;->copy()Lcom/pikafish/xiangqi/Board;

    move-result-object v6

    .line 371
    invoke-virtual {v6, v5}, Lcom/pikafish/xiangqi/Board;->applyMove(Lcom/pikafish/xiangqi/Board$Move;)C

    .line 372
    invoke-virtual {v6, p1}, Lcom/pikafish/xiangqi/Board;->isInCheck(C)Z

    move-result v6

    if-nez v6, :cond_1

    .line 373
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public loadFen(Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    .line 59
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 60
    aget-object v3, v1, v2

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 61
    array-length v4, v3

    const/16 v5, 0xa

    if-ne v4, v5, :cond_7

    const/16 v4, 0x9

    .line 64
    filled-new-array {v5, v4}, [I

    move-result-object v6

    sget-object v7, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[C

    move v7, v2

    :goto_0
    if-ge v7, v5, :cond_4

    rsub-int/lit8 v8, v7, 0x9

    .line 68
    aget-object v9, v3, v7

    invoke-virtual {v9}, Ljava/lang/String;->toCharArray()[C

    move-result-object v9

    array-length v10, v9

    move v11, v2

    move v12, v11

    :goto_1
    if-ge v11, v10, :cond_2

    aget-char v13, v9, v11

    .line 69
    invoke-static {v13}, Ljava/lang/Character;->isDigit(C)Z

    move-result v14

    if-eqz v14, :cond_0

    add-int/lit8 v13, v13, -0x30

    move v14, v2

    :goto_2
    if-ge v14, v13, :cond_1

    .line 72
    aget-object v15, v6, v8

    add-int/lit8 v16, v12, 0x1

    const/16 v17, 0x2e

    aput-char v17, v15, v12

    add-int/lit8 v14, v14, 0x1

    move/from16 v12, v16

    goto :goto_2

    .line 75
    :cond_0
    aget-object v14, v6, v8

    add-int/lit8 v15, v12, 0x1

    aput-char v13, v14, v12

    move v12, v15

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_2
    if-ne v12, v4, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 79
    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "FEN \u5217\u6570\u9519\u8bef"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 82
    :cond_4
    iput-object v6, v0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    const-string v3, "w"

    const/4 v4, 0x1

    .line 83
    aget-object v5, v1, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x72

    goto :goto_3

    :cond_5
    const/16 v3, 0x62

    :goto_3
    iput-char v3, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 84
    array-length v3, v1

    const/4 v5, 0x6

    if-lt v3, v5, :cond_6

    const/4 v2, 0x4

    .line 85
    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    const/4 v2, 0x5

    .line 86
    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    goto :goto_4

    .line 88
    :cond_6
    iput v2, v0, Lcom/pikafish/xiangqi/Board;->halfmove:I

    .line 89
    iput v4, v0, Lcom/pikafish/xiangqi/Board;->fullmove:I

    :goto_4
    return-void

    .line 62
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "FEN \u884c\u6570\u9519\u8bef"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public pseudoMovesFrom(II)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;"
        }
    .end annotation

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    .line 174
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 175
    iget-object v0, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v0, v8

    aget-char v0, v0, v9

    const/16 v11, 0x2e

    if-ne v0, v11, :cond_0

    return-object v10

    .line 179
    :cond_0
    invoke-static {v0}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v12

    .line 180
    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    const/16 v1, 0x4b

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eq v0, v1, :cond_17

    const/16 v1, 0x4e

    const/16 v15, 0x8

    const/16 v6, 0x9

    if-eq v0, v1, :cond_12

    const/16 v1, 0x50

    const/4 v5, 0x4

    const/4 v4, 0x5

    const/16 v3, 0x62

    const/16 v2, 0x72

    if-eq v0, v1, :cond_e

    const/16 v1, 0x52

    if-eq v0, v1, :cond_b

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_10

    .line 261
    :pswitch_0
    sget-object v0, Lcom/pikafish/xiangqi/Board;->ORTHO:[[I

    array-length v1, v0

    move v2, v13

    :goto_0
    if-ge v2, v1, :cond_19

    aget-object v3, v0, v2

    .line 262
    aget v4, v3, v13

    add-int/2addr v4, v8

    aget v5, v3, v14

    add-int/2addr v5, v9

    :goto_1
    if-ltz v4, :cond_1

    if-gt v4, v6, :cond_1

    if-ltz v5, :cond_1

    if-gt v5, v15, :cond_1

    .line 263
    iget-object v15, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v15, v15, v4

    aget-char v15, v15, v5

    if-ne v15, v11, :cond_1

    .line 264
    new-instance v15, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {v15, v8, v9, v4, v5}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-interface {v10, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    aget v15, v3, v13

    add-int/2addr v4, v15

    .line 266
    aget v15, v3, v14

    add-int/2addr v5, v15

    const/16 v15, 0x8

    goto :goto_1

    :cond_1
    if-ltz v4, :cond_4

    if-gt v4, v6, :cond_4

    if-ltz v5, :cond_4

    const/16 v15, 0x8

    if-le v5, v15, :cond_2

    goto :goto_3

    .line 271
    :cond_2
    aget v16, v3, v13

    add-int v4, v4, v16

    .line 272
    aget v16, v3, v14

    add-int v5, v5, v16

    :goto_2
    if-ltz v4, :cond_4

    if-gt v4, v6, :cond_4

    if-ltz v5, :cond_4

    if-gt v5, v15, :cond_4

    .line 274
    iget-object v15, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v15, v15, v4

    aget-char v15, v15, v5

    if-eq v15, v11, :cond_3

    .line 276
    invoke-static {v15}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v3

    if-eq v3, v12, :cond_4

    .line 277
    new-instance v3, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {v3, v8, v9, v4, v5}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 281
    :cond_3
    aget v15, v3, v13

    add-int/2addr v4, v15

    .line 282
    aget v15, v3, v14

    add-int/2addr v5, v15

    const/16 v15, 0x8

    goto :goto_2

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    const/16 v15, 0x8

    goto :goto_0

    .line 202
    :pswitch_1
    sget-object v15, Lcom/pikafish/xiangqi/Board;->DIAG:[[I

    array-length v1, v15

    move v0, v13

    :goto_4
    if-ge v0, v1, :cond_19

    aget-object v17, v15, v0

    .line 203
    aget v18, v17, v13

    mul-int/lit8 v19, v18, 0x2

    add-int v13, v8, v19

    aget v17, v17, v14

    mul-int/lit8 v19, v17, 0x2

    add-int v14, v9, v19

    if-ltz v13, :cond_9

    if-gt v13, v6, :cond_9

    if-ltz v14, :cond_9

    const/16 v6, 0x8

    if-le v14, v6, :cond_5

    :goto_5
    move/from16 v17, v0

    move/from16 v18, v1

    move v14, v2

    const/16 v13, 0x9

    goto :goto_6

    :cond_5
    if-ne v12, v2, :cond_6

    if-le v13, v5, :cond_6

    goto :goto_5

    :cond_6
    if-ne v12, v3, :cond_7

    if-ge v13, v4, :cond_7

    goto :goto_5

    .line 213
    :cond_7
    iget-object v6, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    add-int v18, v8, v18

    aget-object v6, v6, v18

    add-int v17, v9, v17

    aget-char v6, v6, v17

    if-eq v6, v11, :cond_8

    goto :goto_5

    :cond_8
    move/from16 v17, v0

    move-object/from16 v0, p0

    move/from16 v18, v1

    move-object v1, v10

    move v6, v2

    move/from16 v2, p1

    move/from16 v3, p2

    move v4, v13

    move v13, v5

    move v5, v14

    move v14, v6

    const/16 v13, 0x9

    move v6, v12

    .line 216
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    goto :goto_6

    :cond_9
    move/from16 v17, v0

    move/from16 v18, v1

    move v14, v2

    move v13, v6

    :goto_6
    add-int/lit8 v0, v17, 0x1

    move v6, v13

    move v2, v14

    move/from16 v1, v18

    const/16 v3, 0x62

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_4

    .line 193
    :pswitch_2
    sget-object v11, Lcom/pikafish/xiangqi/Board;->DIAG:[[I

    array-length v13, v11

    const/4 v14, 0x0

    :goto_7
    if-ge v14, v13, :cond_19

    aget-object v0, v11, v14

    const/4 v1, 0x0

    .line 194
    aget v2, v0, v1

    add-int v4, v8, v2

    const/4 v1, 0x1

    aget v0, v0, v1

    add-int v5, v9, v0

    .line 195
    invoke-direct {v7, v12, v4, v5}, Lcom/pikafish/xiangqi/Board;->inPalace(CII)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object/from16 v0, p0

    move-object v1, v10

    move/from16 v2, p1

    move/from16 v3, p2

    move v6, v12

    .line 196
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    :cond_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_7

    :cond_b
    move v13, v6

    .line 242
    sget-object v0, Lcom/pikafish/xiangqi/Board;->ORTHO:[[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_19

    aget-object v3, v0, v2

    const/4 v4, 0x0

    .line 243
    aget v5, v3, v4

    add-int v4, v8, v5

    const/4 v5, 0x1

    aget v6, v3, v5

    add-int v5, v9, v6

    :goto_9
    if-ltz v4, :cond_d

    if-gt v4, v13, :cond_d

    if-ltz v5, :cond_d

    const/16 v6, 0x8

    if-gt v5, v6, :cond_d

    .line 245
    iget-object v6, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v6, v6, v4

    aget-char v6, v6, v5

    if-ne v6, v11, :cond_c

    .line 247
    new-instance v6, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {v6, v8, v9, v4, v5}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x0

    .line 254
    aget v14, v3, v6

    add-int/2addr v4, v14

    const/4 v6, 0x1

    .line 255
    aget v14, v3, v6

    add-int/2addr v5, v14

    goto :goto_9

    .line 249
    :cond_c
    invoke-static {v6}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v3

    if-eq v3, v12, :cond_d

    .line 250
    new-instance v3, Lcom/pikafish/xiangqi/Board$Move;

    invoke-direct {v3, v8, v9, v4, v5}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_e
    move v14, v2

    if-ne v12, v14, :cond_f

    const/4 v0, 0x1

    goto :goto_a

    :cond_f
    const/4 v0, -0x1

    :goto_a
    add-int v4, v8, v0

    move-object/from16 v0, p0

    move-object v1, v10

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v5, p2

    move v6, v12

    .line 289
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    if-ne v12, v14, :cond_10

    const/4 v0, 0x5

    if-ge v8, v0, :cond_11

    :cond_10
    const/16 v0, 0x62

    if-ne v12, v0, :cond_19

    const/4 v0, 0x4

    if-gt v8, v0, :cond_19

    :cond_11
    add-int/lit8 v5, v9, -0x1

    move-object/from16 v0, p0

    move-object v1, v10

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p1

    move v6, v12

    .line 291
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    add-int/lit8 v5, v9, 0x1

    .line 292
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    goto/16 :goto_10

    :cond_12
    move v13, v6

    .line 221
    sget-object v14, Lcom/pikafish/xiangqi/Board;->HORSE:[[I

    array-length v15, v14

    const/4 v6, 0x0

    :goto_b
    if-ge v6, v15, :cond_19

    aget-object v0, v14, v6

    const/4 v1, 0x0

    .line 222
    aget v2, v0, v1

    add-int v4, v8, v2

    const/4 v1, 0x1

    aget v3, v0, v1

    add-int v5, v9, v3

    if-ltz v4, :cond_16

    if-gt v4, v13, :cond_16

    if-ltz v5, :cond_16

    const/16 v3, 0x8

    if-le v5, v3, :cond_13

    :goto_c
    move/from16 v16, v3

    move/from16 v17, v6

    goto :goto_e

    .line 227
    :cond_13
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_14

    const/4 v1, 0x0

    .line 228
    aget v0, v0, v1

    div-int/2addr v0, v2

    add-int/2addr v0, v8

    move v1, v9

    goto :goto_d

    :cond_14
    const/4 v1, 0x1

    .line 232
    aget v0, v0, v1

    div-int/2addr v0, v2

    add-int/2addr v0, v9

    move v1, v0

    move v0, v8

    .line 234
    :goto_d
    iget-object v2, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v2, v0

    aget-char v0, v0, v1

    if-eq v0, v11, :cond_15

    goto :goto_c

    :cond_15
    move-object/from16 v0, p0

    move-object v1, v10

    move/from16 v2, p1

    move/from16 v16, v3

    move/from16 v3, p2

    move/from16 v17, v6

    move v6, v12

    .line 237
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    goto :goto_e

    :cond_16
    move/from16 v17, v6

    const/16 v16, 0x8

    :goto_e
    add-int/lit8 v6, v17, 0x1

    goto :goto_b

    .line 184
    :cond_17
    sget-object v11, Lcom/pikafish/xiangqi/Board;->ORTHO:[[I

    array-length v13, v11

    const/4 v14, 0x0

    :goto_f
    if-ge v14, v13, :cond_19

    aget-object v0, v11, v14

    const/4 v15, 0x0

    .line 185
    aget v1, v0, v15

    add-int v4, v8, v1

    const/16 v16, 0x1

    aget v0, v0, v16

    add-int v5, v9, v0

    .line 186
    invoke-direct {v7, v12, v4, v5}, Lcom/pikafish/xiangqi/Board;->inPalace(CII)Z

    move-result v0

    if-eqz v0, :cond_18

    move-object/from16 v0, p0

    move-object v1, v10

    move/from16 v2, p1

    move/from16 v3, p2

    move v6, v12

    .line 187
    invoke-direct/range {v0 .. v6}, Lcom/pikafish/xiangqi/Board;->addIfPossible(Ljava/util/List;IIIIC)V

    :cond_18
    add-int/lit8 v14, v14, 0x1

    goto :goto_f

    :cond_19
    :goto_10
    return-object v10

    :pswitch_data_0
    .packed-switch 0x41
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

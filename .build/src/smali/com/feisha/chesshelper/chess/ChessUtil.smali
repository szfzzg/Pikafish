.class public final Lcom/feisha/chesshelper/chess/ChessUtil;
.super Ljava/lang/Object;
.source "ChessUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/chess/ChessUtil$BoardStateHolder;,
        Lcom/feisha/chesshelper/chess/ChessUtil$Piece;
    }
.end annotation


# static fields
.field private static final DIR_B:[Ljava/lang/String;

.field private static final DIR_W:[Ljava/lang/String;

.field private static final EMPTY_IDX:[I

.field private static final ORD_B:[Ljava/lang/String;

.field private static final ORD_M:Ljava/lang/String; = "\u4e2d"

.field private static final ORD_W:[Ljava/lang/String;

.field public static final START_FEN:Ljava/lang/String; = "rnbakabnr/111111111/1c11111c1/p1p1p1p1p/111111111/111111111/P1P1P1P1P/1C11111C1/111111111/RNBAKABNR"

.field private static final VAL_B:[Ljava/lang/String;

.field private static final VAL_W:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v0, 0x3a

    .line 40
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/feisha/chesshelper/chess/ChessUtil;->EMPTY_IDX:[I

    const/4 v0, 0x2

    .line 470
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u8fdb"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "\u9000"

    aput-object v5, v1, v4

    sput-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->DIR_W:[Ljava/lang/String;

    .line 471
    new-array v1, v0, [Ljava/lang/String;

    aput-object v5, v1, v2

    aput-object v3, v1, v4

    sput-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->DIR_B:[Ljava/lang/String;

    .line 472
    new-array v1, v0, [Ljava/lang/String;

    const-string v3, "\u524d"

    aput-object v3, v1, v2

    const-string v5, "\u540e"

    aput-object v5, v1, v4

    sput-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->ORD_W:[Ljava/lang/String;

    .line 473
    new-array v1, v0, [Ljava/lang/String;

    aput-object v5, v1, v2

    aput-object v3, v1, v4

    sput-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->ORD_B:[Ljava/lang/String;

    const/16 v1, 0x9

    .line 475
    new-array v3, v1, [Ljava/lang/String;

    const-string v5, "\u4e00"

    aput-object v5, v3, v2

    const-string v5, "\u4e8c"

    aput-object v5, v3, v4

    const-string v5, "\u4e09"

    aput-object v5, v3, v0

    const-string v5, "\u56db"

    const/4 v6, 0x3

    aput-object v5, v3, v6

    const-string v5, "\u4e94"

    const/4 v7, 0x4

    aput-object v5, v3, v7

    const-string v5, "\u516d"

    const/4 v8, 0x5

    aput-object v5, v3, v8

    const-string v5, "\u4e03"

    const/4 v9, 0x6

    aput-object v5, v3, v9

    const-string v5, "\u516b"

    const/4 v10, 0x7

    aput-object v5, v3, v10

    const-string v5, "\u4e5d"

    const/16 v11, 0x8

    aput-object v5, v3, v11

    sput-object v3, Lcom/feisha/chesshelper/chess/ChessUtil;->VAL_W:[Ljava/lang/String;

    .line 476
    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "\uff19"

    aput-object v3, v1, v2

    const-string v2, "\uff18"

    aput-object v2, v1, v4

    const-string v2, "\uff17"

    aput-object v2, v1, v0

    const-string v0, "\uff16"

    aput-object v0, v1, v6

    const-string v0, "\uff15"

    aput-object v0, v1, v7

    const-string v0, "\uff14"

    aput-object v0, v1, v8

    const-string v0, "\uff13"

    aput-object v0, v1, v9

    const-string v0, "\uff12"

    aput-object v0, v1, v10

    const-string v0, "\uff11"

    aput-object v0, v1, v11

    sput-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->VAL_B:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x14
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1c
        0x1f
        0x21
        0x23
        0x25
        0x28
        0x29
        0x2a
        0x2b
        0x2c
        0x2d
        0x2e
        0x2f
        0x30
        0x32
        0x33
        0x34
        0x35
        0x36
        0x37
        0x38
        0x39
        0x3a
        0x3d
        0x3f
        0x41
        0x43
        0x46
        0x48
        0x49
        0x4a
        0x4b
        0x4c
        0x4e
        0x50
        0x51
        0x52
        0x53
        0x54
        0x55
        0x56
        0x57
        0x58
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static VLogD(Ljava/lang/String;)V
    .locals 0

    .line 1025
    invoke-static {p0}, Lcom/feisha/chesshelper/vision/VLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method private static add(Ljava/util/List;Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 678
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 p2, p2, 0x61

    int-to-char p2, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static board2fenSimple(Ljava/util/List;Z)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/chess/ChessUtil$Piece;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x2

    .line 436
    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x9

    aput v2, v0, v1

    const/4 v3, 0x0

    const/16 v4, 0xa

    aput v4, v0, v3

    sget-object v5, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[C

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    move v6, v3

    :goto_1
    if-ge v6, v2, :cond_0

    .line 439
    aget-object v7, v0, v5

    const/16 v8, 0x31

    aput-char v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 442
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;

    .line 443
    iget-object v6, v5, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->name:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 444
    const-string v7, "w"

    iget-object v8, v5, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->camp:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 445
    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    .line 447
    :cond_3
    iget v7, v5, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->col:I

    .line 448
    iget v5, v5, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->row:I

    if-eqz p1, :cond_4

    rsub-int/lit8 v7, v7, 0x8

    rsub-int/lit8 v5, v5, 0x9

    :cond_4
    if-ltz v5, :cond_2

    if-ge v5, v4, :cond_2

    if-ltz v7, :cond_2

    if-ge v7, v2, :cond_2

    .line 454
    aget-object v5, v0, v5

    aput-char v6, v5, v7

    goto :goto_2

    .line 457
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_3
    if-ge v3, v4, :cond_7

    .line 459
    aget-object v1, v0, v3

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    if-eq v3, v2, :cond_6

    const/16 v1, 0x2f

    .line 461
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_7
    if-eqz p1, :cond_8

    .line 464
    const-string p1, " b"

    goto :goto_4

    :cond_8
    const-string p1, " w"

    :goto_4
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static diffFens(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 160
    const-string v0, ""

    if-eqz p0, :cond_22

    if-nez p1, :cond_0

    goto/16 :goto_6

    .line 164
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 165
    const-string p0, "fen \u4e0d\u7b49\u957f"

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0

    .line 168
    :cond_1
    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->rows(Ljava/lang/String;)[[C

    move-result-object v1

    .line 169
    invoke-static {p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->rows(Ljava/lang/String;)[[C

    move-result-object p1

    .line 171
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0xa

    const/16 v6, 0x9

    if-ge v4, v5, :cond_4

    move v5, v3

    :goto_1
    if-ge v5, v6, :cond_3

    .line 174
    aget-object v7, v1, v4

    aget-char v7, v7, v5

    aget-object v8, p1, v4

    aget-char v8, v8, v5

    if-eq v7, v8, :cond_2

    .line 175
    filled-new-array {v4, v5}, [I

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 179
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_5

    return-object v0

    .line 182
    :cond_5
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v3

    aget-object v4, p1, v4

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    const/4 v8, 0x1

    aget v7, v7, v8

    aget-char v4, v4, v7

    const/16 v7, 0x31

    if-ne v4, v7, :cond_6

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v3

    aget-object v4, p1, v4

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    aget v9, v9, v8

    aget-char v4, v4, v9

    if-ne v4, v7, :cond_6

    return-object v0

    .line 185
    :cond_6
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v3

    aget-object v4, p1, v4

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    aget v9, v9, v8

    aget-char v4, v4, v9

    if-eq v4, v7, :cond_7

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v3

    aget-object v4, p1, v4

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    aget v9, v9, v8

    aget-char v4, v4, v9

    if-eq v4, v7, :cond_7

    return-object v0

    .line 191
    :cond_7
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v3

    aget-object v4, p1, v4

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    aget v9, v9, v8

    aget-char v4, v4, v9

    if-ne v4, v7, :cond_8

    .line 192
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 193
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    goto :goto_2

    .line 195
    :cond_8
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 196
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 199
    :goto_2
    aget v7, v4, v3

    aget-object v7, v1, v7

    aget v9, v4, v8

    aget-char v7, v7, v9

    .line 201
    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 202
    const-string v9, "b"

    goto :goto_3

    :cond_9
    move-object v9, v0

    .line 204
    :goto_3
    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 205
    const-string v9, "w"

    .line 207
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v10, 0x64

    if-le v7, v10, :cond_b

    const/16 v7, 0x65

    invoke-virtual {p0, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_b
    move-object p0, v0

    .line 208
    :goto_4
    invoke-virtual {p0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    return-object v0

    .line 212
    :cond_c
    aget p0, v4, v3

    aget-object p0, v1, p0

    aget v7, v4, v8

    aget-char p0, p0, v7

    aget v7, v2, v3

    aget-object p1, p1, v7

    aget v7, v2, v8

    aget-char p1, p1, v7

    if-eq p0, p1, :cond_d

    return-object v0

    .line 215
    :cond_d
    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result p0

    if-eqz p0, :cond_e

    aget p0, v2, v3

    aget-object p0, v1, p0

    aget p1, v2, v8

    aget-char p0, p0, p1

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result p0

    if-eqz p0, :cond_e

    return-object v0

    .line 218
    :cond_e
    aget p0, v4, v3

    aget-object p0, v1, p0

    aget p1, v4, v8

    aget-char p0, p0, p1

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result p0

    if-eqz p0, :cond_f

    aget p0, v2, v3

    aget-object p0, v1, p0

    aget p1, v2, v8

    aget-char p0, p0, p1

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result p0

    if-eqz p0, :cond_f

    return-object v0

    .line 222
    :cond_f
    aget p0, v4, v3

    aget-object p1, v1, p0

    aget v1, v4, v8

    aget-char p1, p1, v1

    .line 223
    aget v1, v2, v3

    sub-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    .line 224
    aget v1, v4, v8

    aget v7, v2, v8

    sub-int/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v7, 0x72

    if-eq p1, v7, :cond_10

    const/16 v7, 0x52

    if-ne p1, v7, :cond_11

    .line 226
    :cond_10
    aget v7, v4, v3

    aget v9, v2, v3

    if-eq v7, v9, :cond_11

    aget v7, v4, v8

    aget v9, v2, v8

    if-eq v7, v9, :cond_11

    return-object v0

    :cond_11
    const/16 v7, 0x6e

    if-eq p1, v7, :cond_12

    const/16 v7, 0x4e

    if-ne p1, v7, :cond_14

    :cond_12
    if-ne p0, v5, :cond_13

    if-eq v1, v8, :cond_14

    :cond_13
    if-ne p0, v8, :cond_21

    if-eq v1, v5, :cond_14

    goto/16 :goto_5

    :cond_14
    const/16 v7, 0x63

    if-eq p1, v7, :cond_15

    const/16 v7, 0x43

    if-ne p1, v7, :cond_16

    .line 236
    :cond_15
    aget v7, v4, v3

    aget v9, v2, v3

    if-eq v7, v9, :cond_16

    aget v7, v4, v8

    aget v9, v2, v8

    if-eq v7, v9, :cond_16

    return-object v0

    :cond_16
    const/16 v7, 0x62

    if-eq p1, v7, :cond_17

    const/16 v7, 0x42

    if-ne p1, v7, :cond_18

    :cond_17
    if-ne p0, v5, :cond_21

    if-eq v1, v5, :cond_18

    goto :goto_5

    :cond_18
    const/16 v5, 0x61

    if-eq p1, v5, :cond_19

    const/16 v5, 0x41

    if-ne p1, v5, :cond_1a

    :cond_19
    if-ne p0, v8, :cond_21

    if-eq v1, v8, :cond_1a

    goto :goto_5

    :cond_1a
    const/16 v5, 0x6b

    const/16 v7, 0x4b

    if-eq p1, v5, :cond_1b

    if-ne p1, v7, :cond_1d

    :cond_1b
    if-ne p0, v8, :cond_1c

    if-eqz v1, :cond_1d

    :cond_1c
    if-nez p0, :cond_21

    if-eq v1, v8, :cond_1d

    goto :goto_5

    :cond_1d
    const/16 v5, 0x70

    if-eq p1, v5, :cond_1e

    if-ne p1, v7, :cond_20

    :cond_1e
    if-ne p0, v8, :cond_1f

    if-eqz v1, :cond_20

    :cond_1f
    if-nez p0, :cond_21

    if-eq v1, v8, :cond_20

    goto :goto_5

    .line 262
    :cond_20
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    aget p1, v4, v8

    aget v0, v4, v3

    rsub-int/lit8 v0, v0, 0x9

    invoke-static {p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget p1, v2, v8

    aget v0, v2, v3

    sub-int/2addr v6, v0

    invoke-static {p1, v6}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    :goto_5
    return-object v0

    .line 161
    :cond_22
    :goto_6
    const-string p0, "fen null"

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0
.end method

.method public static diffFens2(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 22

    .line 267
    const-string v0, ""

    if-eqz p0, :cond_2c

    if-nez p1, :cond_0

    goto/16 :goto_11

    .line 271
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 272
    const-string v1, "fen \u4e0d\u7b49\u957f"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0

    .line 275
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->rows(Ljava/lang/String;)[[C

    move-result-object v1

    .line 276
    invoke-static/range {p1 .. p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->rows(Ljava/lang/String;)[[C

    move-result-object v2

    .line 279
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 280
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 281
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const/16 v9, 0xa

    const/16 v10, 0x9

    const/16 v11, 0x31

    if-ge v7, v9, :cond_4

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v10, :cond_3

    .line 284
    aget-object v12, v1, v7

    aget-char v12, v12, v9

    aget-object v13, v2, v7

    aget-char v13, v13, v9

    if-eq v12, v13, :cond_2

    .line 285
    filled-new-array {v7, v9}, [I

    move-result-object v12

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    aget-object v12, v1, v7

    aget-char v12, v12, v9

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    aget-object v12, v2, v7

    aget-char v12, v12, v9

    invoke-static {v12}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    aget-object v12, v2, v7

    aget-char v12, v12, v9

    if-ne v12, v11, :cond_2

    add-int/lit8 v8, v8, 0x1

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 301
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v7, 0x4

    const/4 v9, 0x0

    const/4 v12, 0x1

    if-ne v1, v7, :cond_c

    if-ne v8, v2, :cond_c

    move-object v1, v9

    move-object v2, v1

    move-object v8, v2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_2
    if-ge v13, v7, :cond_a

    .line 303
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Character;

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Character;->charValue()C

    move-result v6

    .line 304
    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Character;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Character;->charValue()C

    move-result v18

    .line 305
    const-string v20, "error"

    if-ne v6, v11, :cond_7

    .line 306
    invoke-static/range {v18 .. v18}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 307
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    move-object v9, v6

    move/from16 v14, v18

    goto :goto_3

    .line 309
    :cond_5
    invoke-static/range {v18 .. v18}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 310
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    move/from16 v15, v18

    goto :goto_3

    .line 313
    :cond_6
    invoke-static/range {v20 .. v20}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    goto :goto_3

    .line 316
    :cond_7
    invoke-static {v6}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v18

    if-eqz v18, :cond_8

    .line 317
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    move/from16 v16, v6

    goto :goto_3

    .line 319
    :cond_8
    invoke-static {v6}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v18

    if-eqz v18, :cond_9

    .line 320
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    move/from16 v17, v6

    goto :goto_3

    .line 323
    :cond_9
    invoke-static/range {v20 .. v20}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_a
    const/16 v19, 0x0

    .line 327
    sget-boolean v3, Lcom/feisha/chesshelper/chess/ChessUtil$BoardStateHolder;->EXCHANGE:Z

    if-eqz v3, :cond_b

    move-object v3, v9

    move-object v9, v1

    move-object v1, v2

    move-object v2, v8

    move-object v8, v3

    move v13, v14

    move v14, v15

    move/from16 v3, v16

    move/from16 v7, v17

    goto :goto_4

    :cond_b
    move-object v3, v8

    move-object v8, v1

    move-object v1, v3

    move v13, v15

    move/from16 v7, v16

    move/from16 v3, v17

    :goto_4
    move/from16 v17, v10

    goto/16 :goto_b

    :cond_c
    const/16 v19, 0x0

    .line 341
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    const/4 v6, 0x3

    if-ne v1, v6, :cond_13

    if-ne v8, v2, :cond_13

    move-object v1, v9

    move-object v2, v1

    move/from16 v7, v19

    move v8, v7

    :goto_5
    if-ge v8, v6, :cond_e

    .line 343
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Character;

    invoke-virtual {v13}, Ljava/lang/Character;->charValue()C

    move-result v13

    if-eq v13, v11, :cond_d

    .line 344
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 345
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Character;

    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v7

    .line 346
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    :cond_d
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_e
    move-object v8, v9

    move/from16 v13, v19

    move v14, v13

    move v15, v14

    :goto_6
    if-ge v15, v6, :cond_11

    .line 351
    invoke-interface {v5, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Character;

    move/from16 v17, v10

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Character;->charValue()C

    move-result v10

    if-ne v10, v11, :cond_10

    .line 352
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Character;

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v10

    if-ne v10, v7, :cond_f

    .line 353
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 354
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Character;

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v13

    goto :goto_7

    .line 356
    :cond_f
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    .line 357
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Character;

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v14

    :cond_10
    :goto_7
    add-int/lit8 v15, v15, 0x1

    move/from16 v10, v17

    goto :goto_6

    :cond_11
    move/from16 v17, v10

    move v3, v7

    if-eqz v9, :cond_12

    move v7, v14

    goto/16 :goto_b

    :cond_12
    move/from16 v7, v19

    goto/16 :goto_b

    :cond_13
    move/from16 v17, v10

    .line 364
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v6, :cond_2b

    if-ne v8, v12, :cond_2b

    move-object v1, v9

    move/from16 v2, v19

    move v14, v2

    :goto_8
    if-ge v2, v6, :cond_15

    .line 366
    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Character;

    invoke-virtual {v7}, Ljava/lang/Character;->charValue()C

    move-result v7

    if-ne v7, v11, :cond_14

    .line 367
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 368
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Character;

    invoke-virtual {v7}, Ljava/lang/Character;->charValue()C

    move-result v14

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_15
    move-object v2, v9

    move-object v4, v2

    move/from16 v7, v19

    move v8, v7

    move/from16 v16, v8

    :goto_9
    if-ge v8, v6, :cond_18

    .line 372
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Character;

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v10

    if-eq v10, v11, :cond_17

    .line 373
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Character;

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v10

    if-ne v10, v14, :cond_16

    .line 374
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 375
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Character;

    invoke-virtual {v4}, Ljava/lang/Character;->charValue()C

    move-result v16

    .line 376
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    move-object/from16 v21, v4

    move-object v4, v2

    move-object/from16 v2, v21

    goto :goto_a

    .line 379
    :cond_16
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    .line 380
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Character;

    invoke-virtual {v9}, Ljava/lang/Character;->charValue()C

    move-result v9

    move/from16 v21, v9

    move-object v9, v7

    move/from16 v7, v21

    :cond_17
    :goto_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_18
    move-object v3, v9

    if-eqz v9, :cond_19

    move-object v9, v2

    move-object v2, v3

    move-object v8, v1

    move-object v1, v4

    move v13, v14

    move/from16 v3, v16

    move v14, v7

    goto :goto_b

    :cond_19
    move-object v9, v2

    move-object v2, v3

    move-object v8, v1

    move-object v1, v4

    move v13, v14

    move/from16 v3, v16

    move/from16 v14, v19

    :goto_b
    if-eqz v9, :cond_2a

    if-eqz v2, :cond_2a

    if-eqz v8, :cond_2a

    if-nez v1, :cond_1a

    goto/16 :goto_10

    :cond_1a
    if-ne v14, v7, :cond_29

    if-eq v13, v3, :cond_1b

    goto/16 :goto_f

    .line 402
    :cond_1b
    invoke-static {v14}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-static {v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    if-nez v4, :cond_1d

    :cond_1c
    invoke-static {v14}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-eqz v4, :cond_1e

    invoke-static {v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-eqz v4, :cond_1e

    :cond_1d
    move v4, v12

    goto :goto_c

    :cond_1e
    move/from16 v4, v19

    .line 403
    :goto_c
    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v5

    if-nez v5, :cond_20

    :cond_1f
    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v5

    if-eqz v5, :cond_21

    :cond_20
    move v5, v12

    goto :goto_d

    :cond_21
    move/from16 v5, v19

    :goto_d
    if-nez v4, :cond_28

    if-eqz v5, :cond_22

    goto/16 :goto_e

    .line 408
    :cond_22
    invoke-static {v14}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-nez v4, :cond_26

    :cond_23
    invoke-static {v14}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-static {v7}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    if-nez v4, :cond_26

    .line 409
    :cond_24
    invoke-static {v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-nez v4, :cond_26

    :cond_25
    invoke-static {v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v3

    if-eqz v3, :cond_27

    .line 411
    :cond_26
    const-string v1, "\u8d77\u843d\u4e0d\u662f\u540c\u4e00\u65b9"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0

    .line 415
    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget v3, v9, v12

    aget v4, v9, v19

    rsub-int/lit8 v10, v4, 0x9

    invoke-static {v3, v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, v2, v12

    aget v2, v2, v19

    rsub-int/lit8 v10, v2, 0x9

    invoke-static {v3, v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 416
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget v3, v8, v12

    aget v4, v8, v19

    rsub-int/lit8 v10, v4, 0x9

    invoke-static {v3, v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, v1, v12

    aget v1, v1, v19

    rsub-int/lit8 v10, v1, 0x9

    invoke-static {v3, v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 417
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 405
    :cond_28
    :goto_e
    const-string v1, "\u662f\u540c\u4e00\u65b9\u8fde\u7eed\u8d70\u68cb"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0

    .line 399
    :cond_29
    :goto_f
    const-string v1, "\u8d77\u843d\u4e0d\u662f\u540c\u4e00\u5b50"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    :cond_2a
    :goto_10
    return-object v0

    .line 388
    :cond_2b
    const-string v1, "\u5dee\u5f02\u975e\u771f"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    .line 389
    invoke-static/range {p0 .. p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    .line 390
    invoke-static/range {p1 .. p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0

    .line 268
    :cond_2c
    :goto_11
    const-string v1, "fen null"

    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    return-object v0
.end method

.method public static fenAddMove(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 81
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v2, 0x0

    .line 85
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x61

    const/4 v3, 0x1

    const/4 v4, 0x2

    .line 86
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 87
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/lit8 v4, v4, -0x61

    const/4 v5, 0x3

    .line 88
    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    rsub-int/lit8 v1, v3, 0x9

    mul-int/lit8 v1, v1, 0xa

    add-int/2addr v1, v2

    rsub-int/lit8 p1, p1, 0x9

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr p1, v4

    if-ltz v1, :cond_2

    .line 92
    array-length v2, v0

    if-ge v1, v2, :cond_2

    if-ltz p1, :cond_2

    array-length v2, v0

    if-lt p1, v2, :cond_1

    goto :goto_0

    .line 95
    :cond_1
    aget-char p0, v0, v1

    const/16 v2, 0x31

    .line 96
    aput-char v2, v0, v1

    .line 97
    aput-char p0, v0, p1

    .line 98
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    :cond_2
    :goto_0
    return-object p0
.end method

.method private static genMoves([[CCIILjava/lang/String;ZLjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[CCII",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 682
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    const/16 v0, 0x6b

    const/4 v1, 0x3

    const/4 v2, 0x6

    const/16 v3, 0xa

    const/4 v4, 0x2

    const/16 v5, 0x9

    const/16 v6, 0x31

    if-eq p1, v0, :cond_51

    const/16 v0, 0x6e

    if-eq p1, v0, :cond_41

    const/16 v0, 0x70

    const/4 v7, 0x4

    const/4 v8, 0x5

    if-eq p1, v0, :cond_35

    const/16 v0, 0x72

    if-eq p1, v0, :cond_2d

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_f

    :pswitch_0
    add-int/lit8 p1, p2, 0x1

    :goto_0
    if-ge p1, v3, :cond_2

    .line 729
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_0

    rsub-int/lit8 v0, p1, 0x9

    .line 730
    invoke-static {p6, p4, p3, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v3, :cond_2

    .line 733
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_1

    goto :goto_1

    .line 735
    :cond_1
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_2

    rsub-int/lit8 p1, p1, 0x9

    .line 736
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_2
    add-int/lit8 p1, p2, -0x1

    :goto_2
    if-ltz p1, :cond_5

    .line 746
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_3

    rsub-int/lit8 v0, p1, 0x9

    .line 747
    invoke-static {p6, p4, p3, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_2

    :cond_3
    add-int/lit8 p1, p1, -0x1

    :goto_3
    if-ltz p1, :cond_5

    .line 750
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_4

    add-int/lit8 p1, p1, -0x1

    goto :goto_3

    .line 752
    :cond_4
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_5

    rsub-int/lit8 p1, p1, 0x9

    .line 753
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_5
    add-int/lit8 p1, p3, 0x1

    :goto_4
    if-ge p1, v5, :cond_a

    .line 763
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-ne v0, v6, :cond_6

    rsub-int/lit8 v0, p2, 0x9

    .line 764
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_6
    :goto_5
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v5, :cond_a

    .line 767
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-ne v0, v6, :cond_7

    goto :goto_6

    .line 769
    :cond_7
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_8

    rsub-int/lit8 v0, p2, 0x9

    .line 770
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    goto :goto_7

    .line 772
    :cond_8
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_9

    goto :goto_7

    :cond_9
    :goto_6
    goto :goto_5

    :cond_a
    :goto_7
    add-int/lit8 p1, p3, -0x1

    :goto_8
    if-ltz p1, :cond_61

    .line 781
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-ne v0, v6, :cond_b

    rsub-int/lit8 v0, p2, 0x9

    .line 782
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_8

    :cond_b
    add-int/lit8 p1, p1, -0x1

    :goto_9
    if-ltz p1, :cond_61

    .line 785
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-ne v0, v6, :cond_c

    goto :goto_a

    .line 787
    :cond_c
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_d

    sub-int/2addr v5, p2

    .line 788
    invoke-static {p6, p4, p1, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    .line 790
    :cond_d
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_e

    goto/16 :goto_f

    :cond_e
    :goto_a
    add-int/lit8 p1, p1, -0x1

    goto :goto_9

    :pswitch_1
    if-eqz p5, :cond_16

    add-int/lit8 p1, p2, 0x2

    if-ge p1, v8, :cond_10

    add-int/lit8 v0, p3, 0x2

    if-ge v0, v5, :cond_10

    add-int/lit8 v1, p2, 0x1

    .line 802
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, 0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_10

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_f

    .line 803
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_10

    :cond_f
    rsub-int/lit8 v1, p1, 0x9

    .line 804
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_10
    if-ge p1, v8, :cond_12

    add-int/lit8 v0, p3, -0x2

    if-ltz v0, :cond_12

    add-int/lit8 v1, p2, 0x1

    .line 806
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, -0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_12

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_11

    .line 807
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_11
    rsub-int/lit8 p1, p1, 0x9

    .line 808
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_12
    add-int/lit8 p1, p2, -0x2

    if-ltz p1, :cond_14

    if-ge p1, v8, :cond_14

    add-int/lit8 v0, p3, -0x2

    if-ltz v0, :cond_14

    add-int/lit8 v1, p2, -0x1

    .line 810
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, -0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_14

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_13

    .line 811
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    rsub-int/lit8 v1, p1, 0x9

    .line 812
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_14
    if-ltz p1, :cond_61

    if-ge p1, v8, :cond_61

    add-int/lit8 v0, p3, 0x2

    if-ge v0, v5, :cond_61

    add-int/lit8 p2, p2, -0x1

    .line 814
    aget-object p2, p0, p2

    add-int/lit8 p3, p3, 0x1

    aget-char p2, p2, p3

    if-ne p2, v6, :cond_61

    aget-object p0, p0, p1

    aget-char p0, p0, v0

    if-eq p0, v6, :cond_15

    .line 815
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_15
    sub-int/2addr v5, p1

    .line 816
    invoke-static {p6, p4, v0, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_16
    add-int/lit8 p1, p2, 0x2

    if-ge p1, v3, :cond_18

    if-le p1, v7, :cond_18

    add-int/lit8 v0, p3, 0x2

    if-ge v0, v5, :cond_18

    add-int/lit8 v1, p2, 0x1

    .line 819
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, 0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_18

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_17

    .line 820
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_18

    :cond_17
    rsub-int/lit8 v1, p1, 0x9

    .line 821
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_18
    if-ge p1, v3, :cond_1a

    if-le p1, v7, :cond_1a

    add-int/lit8 v0, p3, -0x2

    if-ltz v0, :cond_1a

    add-int/lit8 v1, p2, 0x1

    .line 823
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, -0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_1a

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_19

    .line 824
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_19
    rsub-int/lit8 p1, p1, 0x9

    .line 825
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_1a
    add-int/lit8 p1, p2, -0x2

    if-le p1, v7, :cond_1c

    if-ge p1, v3, :cond_1c

    add-int/lit8 v0, p3, -0x2

    if-ltz v0, :cond_1c

    add-int/lit8 v1, p2, -0x1

    .line 827
    aget-object v1, p0, v1

    add-int/lit8 v2, p3, -0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_1c

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_1b

    .line 828
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_1c

    :cond_1b
    rsub-int/lit8 v1, p1, 0x9

    .line 829
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_1c
    if-le p1, v7, :cond_61

    if-ge p1, v3, :cond_61

    add-int/lit8 v0, p3, 0x2

    if-ge v0, v5, :cond_61

    add-int/lit8 p2, p2, -0x1

    .line 831
    aget-object p2, p0, p2

    add-int/lit8 p3, p3, 0x1

    aget-char p2, p2, p3

    if-ne p2, v6, :cond_61

    aget-object p0, p0, p1

    aget-char p0, p0, v0

    if-eq p0, v6, :cond_1d

    .line 832
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_1d
    sub-int/2addr v5, p1

    .line 833
    invoke-static {p6, p4, v0, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :pswitch_2
    if-eqz p5, :cond_25

    add-int/lit8 p1, p2, 0x1

    if-ge p1, v1, :cond_1f

    add-int/lit8 v0, p3, 0x1

    if-ge v0, v2, :cond_1f

    .line 840
    aget-object v3, p0, p1

    aget-char v3, v3, v0

    if-eq v3, v6, :cond_1e

    .line 841
    invoke-static {v3, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v3

    if-eqz v3, :cond_1f

    :cond_1e
    rsub-int/lit8 v3, p1, 0x9

    .line 842
    invoke-static {p6, p4, v0, v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_1f
    if-ge p1, v1, :cond_21

    add-int/lit8 v0, p3, -0x1

    if-le v0, v4, :cond_21

    .line 844
    aget-object v3, p0, p1

    aget-char v3, v3, v0

    if-eq v3, v6, :cond_20

    .line 845
    invoke-static {v3, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v3

    if-eqz v3, :cond_21

    :cond_20
    rsub-int/lit8 p1, p1, 0x9

    .line 846
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_21
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_23

    if-ge p2, v1, :cond_23

    add-int/lit8 p1, p3, -0x1

    if-le p1, v4, :cond_23

    .line 848
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-eq v0, v6, :cond_22

    .line 849
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_22
    rsub-int/lit8 v0, p2, 0x9

    .line 850
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_23
    if-ltz p2, :cond_61

    if-ge p2, v1, :cond_61

    add-int/lit8 p3, p3, 0x1

    if-ge p3, v2, :cond_61

    .line 852
    aget-object p0, p0, p2

    aget-char p0, p0, p3

    if-eq p0, v6, :cond_24

    .line 853
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_24
    sub-int/2addr v5, p2

    .line 854
    invoke-static {p6, p4, p3, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_25
    add-int/lit8 p1, p2, 0x1

    if-ge p1, v3, :cond_27

    if-le p1, v2, :cond_27

    add-int/lit8 v0, p3, 0x1

    if-ge v0, v2, :cond_27

    .line 857
    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_26

    .line 858
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_27

    :cond_26
    rsub-int/lit8 v1, p1, 0x9

    .line 859
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_27
    if-ge p1, v3, :cond_29

    if-le p1, v2, :cond_29

    add-int/lit8 v0, p3, -0x1

    if-le v0, v4, :cond_29

    .line 861
    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_28

    .line 862
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_29

    :cond_28
    rsub-int/lit8 p1, p1, 0x9

    .line 863
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_29
    add-int/lit8 p2, p2, -0x1

    if-le p2, v2, :cond_2b

    if-ge p2, v3, :cond_2b

    add-int/lit8 p1, p3, -0x1

    if-le p1, v4, :cond_2b

    .line 865
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-eq v0, v6, :cond_2a

    .line 866
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_2a
    rsub-int/lit8 v0, p2, 0x9

    .line 867
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_2b
    if-le p2, v2, :cond_61

    if-ge p2, v3, :cond_61

    add-int/lit8 p3, p3, 0x1

    if-ge p3, v2, :cond_61

    .line 869
    aget-object p0, p0, p2

    aget-char p0, p0, p3

    if-eq p0, v6, :cond_2c

    .line 870
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_2c
    sub-int/2addr v5, p2

    .line 871
    invoke-static {p6, p4, p3, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_2d
    add-int/lit8 p1, p2, 0x1

    :goto_b
    if-ge p1, v3, :cond_2f

    .line 686
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_2e

    rsub-int/lit8 v0, p1, 0x9

    .line 687
    invoke-static {p6, p4, p3, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 688
    :cond_2e
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_2f

    rsub-int/lit8 p1, p1, 0x9

    .line 689
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_2f
    add-int/lit8 p1, p2, -0x1

    :goto_c
    if-ltz p1, :cond_31

    .line 696
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-ne v0, v6, :cond_30

    rsub-int/lit8 v0, p1, 0x9

    .line 697
    invoke-static {p6, p4, p3, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_c

    .line 698
    :cond_30
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_31

    rsub-int/lit8 p1, p1, 0x9

    .line 699
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_31
    add-int/lit8 p1, p3, 0x1

    :goto_d
    if-ge p1, v5, :cond_33

    .line 706
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-ne v0, v6, :cond_32

    rsub-int/lit8 v0, p2, 0x9

    .line 707
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    .line 708
    :cond_32
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_33

    rsub-int/lit8 v0, p2, 0x9

    .line 709
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_33
    add-int/lit8 p3, p3, -0x1

    :goto_e
    if-ltz p3, :cond_61

    .line 716
    aget-object p1, p0, p2

    aget-char p1, p1, p3

    if-ne p1, v6, :cond_34

    rsub-int/lit8 p1, p2, 0x9

    .line 717
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    add-int/lit8 p3, p3, -0x1

    goto :goto_e

    .line 718
    :cond_34
    invoke-static {p1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    sub-int/2addr v5, p2

    .line 719
    invoke-static {p6, p4, p3, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_35
    if-eqz p5, :cond_3b

    add-int/lit8 p2, p2, 0x1

    if-le p2, v1, :cond_37

    if-ge p2, v3, :cond_37

    .line 879
    aget-object p1, p0, p2

    aget-char p1, p1, p3

    if-eq p1, v6, :cond_36

    .line 880
    invoke-static {p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result p1

    if-eqz p1, :cond_37

    :cond_36
    rsub-int/lit8 p1, p2, 0x9

    .line 881
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_37
    if-le p2, v7, :cond_39

    if-ge p2, v3, :cond_39

    add-int/lit8 p1, p3, -0x1

    if-ltz p1, :cond_39

    .line 883
    aget-object p5, p0, p2

    aget-char p5, p5, p1

    if-eq p5, v6, :cond_38

    .line 884
    invoke-static {p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result p5

    if-eqz p5, :cond_39

    :cond_38
    rsub-int/lit8 p5, p2, 0x9

    .line 885
    invoke-static {p6, p4, p1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_39
    if-le p2, v7, :cond_61

    if-ge p2, v3, :cond_61

    add-int/lit8 p1, p3, 0x1

    if-ge p1, v5, :cond_61

    .line 887
    aget-object p5, p0, p2

    aget-char p5, p5, p1

    if-eq p5, v6, :cond_3a

    const/16 v0, 0x41

    if-lt p5, v0, :cond_61

    add-int/lit8 p3, p3, -0x1

    const/16 p5, 0x5a

    .line 889
    invoke-static {p0, p2, p3, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->leSafe([[CIII)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_3a
    sub-int/2addr v5, p2

    .line 890
    invoke-static {p6, p4, p1, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_3b
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_3d

    if-ge p2, v2, :cond_3d

    .line 894
    aget-object p1, p0, p2

    aget-char p1, p1, p3

    if-eq p1, v6, :cond_3c

    .line 895
    invoke-static {p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result p1

    if-eqz p1, :cond_3d

    :cond_3c
    rsub-int/lit8 p1, p2, 0x9

    .line 896
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_3d
    if-ltz p2, :cond_3f

    if-ge p2, v8, :cond_3f

    add-int/lit8 p1, p3, -0x1

    if-ltz p1, :cond_3f

    .line 898
    aget-object p5, p0, p2

    aget-char p5, p5, p1

    if-eq p5, v6, :cond_3e

    .line 899
    invoke-static {p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result p5

    if-eqz p5, :cond_3f

    :cond_3e
    rsub-int/lit8 p5, p2, 0x9

    .line 900
    invoke-static {p6, p4, p1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_3f
    if-ltz p2, :cond_61

    if-ge p2, v8, :cond_61

    add-int/lit8 p1, p3, 0x1

    if-ge p1, v5, :cond_61

    .line 902
    aget-object p5, p0, p2

    aget-char p5, p5, p1

    if-eq p5, v6, :cond_40

    const/16 v0, 0x61

    if-lt p5, v0, :cond_61

    add-int/lit8 p3, p3, -0x1

    const/16 p5, 0x7a

    .line 904
    invoke-static {p0, p2, p3, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->leSafe([[CIII)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_40
    sub-int/2addr v5, p2

    .line 905
    invoke-static {p6, p4, p1, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_41
    add-int/lit8 p1, p2, 0x2

    if-ge p1, v3, :cond_43

    add-int/lit8 v0, p3, 0x1

    if-ge v0, v5, :cond_43

    add-int/lit8 v1, p2, 0x1

    .line 949
    aget-object v1, p0, v1

    aget-char v1, v1, p3

    if-ne v1, v6, :cond_43

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_42

    .line 950
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_43

    :cond_42
    rsub-int/lit8 v1, p1, 0x9

    .line 951
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_43
    if-ge p1, v3, :cond_45

    add-int/lit8 v0, p3, -0x1

    if-ltz v0, :cond_45

    add-int/lit8 v1, p2, 0x1

    .line 953
    aget-object v1, p0, v1

    aget-char v1, v1, p3

    if-ne v1, v6, :cond_45

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_44

    .line 954
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_45

    :cond_44
    rsub-int/lit8 p1, p1, 0x9

    .line 955
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_45
    add-int/lit8 p1, p2, -0x2

    if-ltz p1, :cond_47

    add-int/lit8 v0, p3, 0x1

    if-ge v0, v5, :cond_47

    add-int/lit8 v1, p2, -0x1

    .line 957
    aget-object v1, p0, v1

    aget-char v1, v1, p3

    if-ne v1, v6, :cond_47

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_46

    .line 958
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_47

    :cond_46
    rsub-int/lit8 v1, p1, 0x9

    .line 959
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_47
    if-ltz p1, :cond_49

    add-int/lit8 v0, p3, -0x1

    if-ltz v0, :cond_49

    add-int/lit8 v1, p2, -0x1

    .line 961
    aget-object v1, p0, v1

    aget-char v1, v1, p3

    if-ne v1, v6, :cond_49

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_48

    .line 962
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_49

    :cond_48
    rsub-int/lit8 p1, p1, 0x9

    .line 963
    invoke-static {p6, p4, v0, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_49
    add-int/lit8 p1, p2, -0x1

    if-ltz p1, :cond_4b

    add-int/lit8 v0, p3, -0x2

    if-ltz v0, :cond_4b

    .line 965
    aget-object v1, p0, p2

    add-int/lit8 v2, p3, -0x1

    aget-char v1, v1, v2

    if-ne v1, v6, :cond_4b

    aget-object v1, p0, p1

    aget-char v1, v1, v0

    if-eq v1, v6, :cond_4a

    .line 966
    invoke-static {v1, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v1

    if-eqz v1, :cond_4b

    :cond_4a
    rsub-int/lit8 v1, p1, 0x9

    .line 967
    invoke-static {p6, p4, v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_4b
    add-int/lit8 v0, p2, 0x1

    if-ge v0, v3, :cond_4d

    add-int/lit8 v1, p3, -0x2

    if-ltz v1, :cond_4d

    .line 969
    aget-object v2, p0, p2

    add-int/lit8 v4, p3, -0x1

    aget-char v2, v2, v4

    if-ne v2, v6, :cond_4d

    aget-object v2, p0, v0

    aget-char v2, v2, v1

    if-eq v2, v6, :cond_4c

    .line 970
    invoke-static {v2, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v2

    if-eqz v2, :cond_4d

    :cond_4c
    rsub-int/lit8 v2, v0, 0x9

    .line 971
    invoke-static {p6, p4, v1, v2}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_4d
    if-ltz p1, :cond_4f

    add-int/lit8 v1, p3, 0x2

    if-ge v1, v5, :cond_4f

    .line 973
    aget-object v2, p0, p2

    add-int/lit8 v4, p3, 0x1

    aget-char v2, v2, v4

    if-ne v2, v6, :cond_4f

    aget-object v2, p0, p1

    aget-char v2, v2, v1

    if-eq v2, v6, :cond_4e

    .line 974
    invoke-static {v2, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v2

    if-eqz v2, :cond_4f

    :cond_4e
    rsub-int/lit8 p1, p1, 0x9

    .line 975
    invoke-static {p6, p4, v1, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_4f
    if-ge v0, v3, :cond_61

    add-int/lit8 p1, p3, 0x2

    if-ge p1, v5, :cond_61

    .line 977
    aget-object p2, p0, p2

    add-int/lit8 p3, p3, 0x1

    aget-char p2, p2, p3

    if-ne p2, v6, :cond_61

    aget-object p0, p0, v0

    aget-char p0, p0, p1

    if-eq p0, v6, :cond_50

    .line 978
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_50
    sub-int/2addr v5, v0

    .line 979
    invoke-static {p6, p4, p1, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_51
    if-eqz p5, :cond_59

    add-int/lit8 p1, p2, 0x1

    if-ge p1, v1, :cond_53

    if-ge p3, v2, :cond_53

    if-le p3, v4, :cond_53

    .line 912
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_52

    .line 913
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_53

    :cond_52
    rsub-int/lit8 p1, p1, 0x9

    .line 914
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_53
    if-ge p2, v1, :cond_55

    add-int/lit8 p1, p3, -0x1

    if-ge p1, v2, :cond_55

    if-le p1, v4, :cond_55

    .line 916
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-eq v0, v6, :cond_54

    .line 917
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_55

    :cond_54
    rsub-int/lit8 v0, p2, 0x9

    .line 918
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_55
    add-int/lit8 p1, p2, -0x1

    if-ltz p1, :cond_57

    if-ge p1, v1, :cond_57

    if-ge p3, v2, :cond_57

    if-le p3, v4, :cond_57

    .line 920
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_56

    .line 921
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_57

    :cond_56
    rsub-int/lit8 p1, p1, 0x9

    .line 922
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_57
    if-ge p2, v1, :cond_61

    add-int/lit8 p3, p3, 0x1

    if-ge p3, v2, :cond_61

    if-le p3, v4, :cond_61

    .line 924
    aget-object p0, p0, p2

    aget-char p0, p0, p3

    if-eq p0, v6, :cond_58

    .line 925
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_58
    sub-int/2addr v5, p2

    .line 926
    invoke-static {p6, p4, p3, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    return-void

    :cond_59
    add-int/lit8 p1, p2, 0x1

    if-le p1, v2, :cond_5b

    if-ge p1, v3, :cond_5b

    if-ge p3, v2, :cond_5b

    if-le p3, v4, :cond_5b

    .line 929
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_5a

    .line 930
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_5b

    :cond_5a
    rsub-int/lit8 p1, p1, 0x9

    .line 931
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_5b
    if-le p2, v2, :cond_5d

    if-ge p2, v3, :cond_5d

    add-int/lit8 p1, p3, -0x1

    if-ge p1, v2, :cond_5d

    if-le p1, v4, :cond_5d

    .line 933
    aget-object v0, p0, p2

    aget-char v0, v0, p1

    if-eq v0, v6, :cond_5c

    .line 934
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_5d

    :cond_5c
    rsub-int/lit8 v0, p2, 0x9

    .line 935
    invoke-static {p6, p4, p1, v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_5d
    add-int/lit8 p1, p2, -0x1

    if-le p1, v2, :cond_5f

    if-ge p1, v3, :cond_5f

    if-ge p3, v2, :cond_5f

    if-le p3, v4, :cond_5f

    .line 937
    aget-object v0, p0, p1

    aget-char v0, v0, p3

    if-eq v0, v6, :cond_5e

    .line 938
    invoke-static {v0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result v0

    if-eqz v0, :cond_5f

    :cond_5e
    rsub-int/lit8 p1, p1, 0x9

    .line 939
    invoke-static {p6, p4, p3, p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_5f
    if-le p2, v2, :cond_61

    if-ge p2, v3, :cond_61

    add-int/lit8 p3, p3, 0x1

    if-ge p3, v2, :cond_61

    if-le p3, v4, :cond_61

    .line 941
    aget-object p0, p0, p2

    aget-char p0, p0, p3

    if-eq p0, v6, :cond_60

    .line 942
    invoke-static {p0, p5}, Lcom/feisha/chesshelper/chess/ChessUtil;->isEnemy(CZ)Z

    move-result p0

    if-eqz p0, :cond_61

    :cond_60
    sub-int/2addr v5, p2

    .line 943
    invoke-static {p6, p4, p3, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->add(Ljava/util/List;Ljava/lang/String;II)V

    :cond_61
    :goto_f
    return-void

    :pswitch_data_0
    .packed-switch 0x61
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static idx(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    const/4 v1, 0x1

    const/4 v2, 0x2

    .line 122
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    rsub-int/lit8 p0, p0, 0x9

    mul-int/lit8 p0, p0, 0xa

    add-int/2addr p0, v0

    return p0
.end method

.method private static isEnemy(CZ)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 674
    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result p0

    return p0
.end method

.method public static isFixing(Ljava/lang/String;)Z
    .locals 6

    .line 52
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    .line 53
    sget-object v1, Lcom/feisha/chesshelper/chess/ChessUtil;->EMPTY_IDX:[I

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget v4, v1, v3

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x31

    if-eq v4, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static isLower(C)Z
    .locals 1

    const/16 v0, 0x61

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isStartFen(Ljava/lang/String;)Z
    .locals 1

    .line 62
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v0, "rnbakabnr/111111111/1c11111c1/p1p1p1p1p/111111111/111111111/P1P1P1P1P/1C11111C1/111111111/RNBAKABNR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isUpper(C)Z
    .locals 1

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 663
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 664
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const/16 v2, 0x20

    .line 666
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 668
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 670
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static leSafe([[CIII)Z
    .locals 2

    const/4 v0, 0x1

    if-ltz p2, :cond_2

    const/16 v1, 0x8

    if-le p2, v1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    aget-object p0, p0, p1

    aget-char p0, p0, p2

    if-gt p0, p3, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static locatePt([D[D[I[I[I[II)Z
    .locals 17

    move-object/from16 v0, p4

    move-object/from16 v1, p5

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    const/4 v6, -0x1

    const/4 v7, 0x0

    move-wide v11, v4

    move v13, v6

    move v8, v7

    const-wide v9, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 995
    :goto_0
    array-length v14, v0

    if-ge v8, v14, :cond_1

    .line 996
    aget-wide v14, p0, v7

    aget v2, v0, v8

    int-to-double v2, v2

    sub-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    cmpg-double v14, v2, v9

    if-gez v14, :cond_0

    .line 999
    aget v9, v0, v8

    int-to-double v11, v9

    move-wide v9, v2

    move v13, v8

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    move v0, v7

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 1006
    :goto_1
    array-length v8, v1

    if-ge v0, v8, :cond_3

    .line 1007
    aget-wide v14, p1, v7

    aget v8, v1, v0

    move/from16 v16, v7

    int-to-double v7, v8

    sub-double/2addr v14, v7

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v14, v7, v2

    if-gez v14, :cond_2

    .line 1010
    aget v2, v1, v0

    int-to-double v2, v2

    move v6, v0

    move-wide v4, v2

    move-wide v2, v7

    :cond_2
    add-int/lit8 v0, v0, 0x1

    move/from16 v7, v16

    goto :goto_1

    :cond_3
    move/from16 v0, p6

    move/from16 v16, v7

    int-to-double v0, v0

    cmpl-double v7, v9, v0

    if-gtz v7, :cond_5

    cmpl-double v0, v2, v0

    if-lez v0, :cond_4

    goto :goto_2

    .line 1017
    :cond_4
    aput-wide v11, p0, v16

    .line 1018
    aput-wide v4, p1, v16

    .line 1019
    aput v13, p3, v16

    .line 1020
    aput v6, p2, v16

    const/4 v0, 0x1

    return v0

    :cond_5
    :goto_2
    return v16
.end method

.method public static moveList(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    if-nez p0, :cond_0

    .line 642
    const-string p0, "fen null"

    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->VLogD(Ljava/lang/String;)V

    .line 643
    const-string p0, ""

    return-object p0

    .line 645
    :cond_0
    invoke-static {p0}, Lcom/feisha/chesshelper/chess/ChessUtil;->rows(Ljava/lang/String;)[[C

    move-result-object v0

    .line 646
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 p0, 0x0

    move v2, p0

    :goto_0
    const/16 v1, 0xa

    if-ge v2, v1, :cond_4

    move v3, p0

    :goto_1
    const/16 v1, 0x9

    if-ge v3, v1, :cond_3

    .line 650
    aget-object v1, v0, v2

    aget-char v1, v1, v3

    if-eqz p1, :cond_1

    .line 651
    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->isLower(C)Z

    move-result v4

    goto :goto_2

    :cond_1
    invoke-static {v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->isUpper(C)Z

    move-result v4

    :goto_2
    if-nez v4, :cond_2

    move v5, p1

    goto :goto_3

    :cond_2
    rsub-int/lit8 v4, v2, 0x9

    .line 655
    invoke-static {v3, v4}, Lcom/feisha/chesshelper/chess/ChessUtil;->sq(II)Ljava/lang/String;

    move-result-object v4

    move v5, p1

    .line 656
    invoke-static/range {v0 .. v6}, Lcom/feisha/chesshelper/chess/ChessUtil;->genMoves([[CCIILjava/lang/String;ZLjava/util/List;)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    move p1, v5

    goto :goto_1

    :cond_3
    move v5, p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 659
    :cond_4
    invoke-static {v6}, Lcom/feisha/chesshelper/chess/ChessUtil;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 500
    const-string v2, ""

    if-eqz v0, :cond_24

    if-eqz v1, :cond_24

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    if-ge v3, v4, :cond_0

    goto/16 :goto_11

    .line 503
    :cond_0
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    const/4 v5, 0x2

    .line 504
    new-array v6, v5, [I

    const/4 v7, 0x1

    const/16 v8, 0xa

    aput v8, v6, v7

    const/16 v9, 0x9

    aput v9, v6, v3

    sget-object v10, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[C

    .line 505
    const-string v10, "/"

    const/4 v11, -0x1

    invoke-virtual {v0, v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    move v10, v3

    :goto_0
    if-ge v10, v8, :cond_5

    .line 506
    array-length v12, v0

    if-ge v10, v12, :cond_5

    .line 507
    aget-object v12, v0, v10

    move v13, v3

    move v14, v13

    .line 509
    :goto_1
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v13, v15, :cond_4

    .line 510
    invoke-virtual {v12, v13}, Ljava/lang/String;->charAt(I)C

    move-result v15

    .line 511
    const-string v8, "rnbakcpRNBAKCP"

    invoke-virtual {v8, v15}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v11, :cond_2

    if-ge v14, v9, :cond_1

    .line 513
    aget-object v8, v6, v14

    aput-char v15, v8, v10

    :cond_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 516
    :cond_2
    const-string v8, "123456789"

    invoke-virtual {v8, v15}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v11, :cond_3

    add-int/lit8 v15, v15, -0x30

    add-int/2addr v14, v15

    :cond_3
    :goto_2
    add-int/lit8 v13, v13, 0x1

    const/16 v8, 0xa

    goto :goto_1

    :cond_4
    add-int/lit8 v10, v10, 0x1

    const/16 v8, 0xa

    goto :goto_0

    .line 522
    :cond_5
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v8, 0x61

    sub-int/2addr v0, v8

    .line 523
    invoke-virtual {v1, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    rsub-int/lit8 v10, v10, 0x9

    .line 524
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v11

    sub-int/2addr v11, v8

    const/4 v12, 0x3

    .line 525
    invoke-virtual {v1, v12, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    rsub-int/lit8 v1, v1, 0x9

    if-ltz v0, :cond_23

    const/16 v4, 0x8

    if-gt v0, v4, :cond_23

    if-ltz v11, :cond_23

    if-gt v11, v4, :cond_23

    if-ltz v10, :cond_23

    if-gt v10, v9, :cond_23

    if-ltz v1, :cond_23

    if-le v1, v9, :cond_6

    goto/16 :goto_10

    .line 530
    :cond_6
    aget-object v12, v6, v0

    aget-char v12, v12, v10

    if-nez v12, :cond_7

    return-object v2

    .line 534
    :cond_7
    invoke-static {v12}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v13

    const-string v14, "w"

    if-eqz v13, :cond_8

    move-object v13, v14

    goto :goto_3

    :cond_8
    const-string v13, "b"

    .line 535
    :goto_3
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    sget-object v15, Lcom/feisha/chesshelper/chess/ChessUtil;->DIR_W:[Ljava/lang/String;

    goto :goto_4

    :cond_9
    sget-object v15, Lcom/feisha/chesshelper/chess/ChessUtil;->DIR_B:[Ljava/lang/String;

    .line 536
    :goto_4
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    sget-object v16, Lcom/feisha/chesshelper/chess/ChessUtil;->ORD_W:[Ljava/lang/String;

    goto :goto_5

    :cond_a
    sget-object v16, Lcom/feisha/chesshelper/chess/ChessUtil;->ORD_B:[Ljava/lang/String;

    .line 537
    :goto_5
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_b

    sget-object v17, Lcom/feisha/chesshelper/chess/ChessUtil;->VAL_W:[Ljava/lang/String;

    goto :goto_6

    :cond_b
    sget-object v17, Lcom/feisha/chesshelper/chess/ChessUtil;->VAL_B:[Ljava/lang/String;

    :goto_6
    move/from16 v18, v7

    .line 538
    invoke-static {v12}, Lcom/feisha/chesshelper/chess/ChessUtil;->pieceName(C)Ljava/lang/String;

    move-result-object v7

    const/16 v4, 0x41

    if-eq v12, v4, :cond_1b

    const/16 v4, 0x42

    if-eq v12, v4, :cond_1b

    if-eq v12, v8, :cond_1b

    const/16 v4, 0x62

    if-eq v12, v4, :cond_1b

    move v4, v3

    move v8, v4

    :goto_7
    if-ge v4, v9, :cond_10

    if-ne v4, v0, :cond_c

    move/from16 v20, v3

    goto :goto_9

    :cond_c
    move v9, v3

    move/from16 v20, v9

    :goto_8
    const/16 v3, 0xa

    if-ge v9, v3, :cond_e

    .line 551
    aget-object v3, v6, v4

    aget-char v3, v3, v9

    if-eqz v3, :cond_d

    if-ne v3, v12, :cond_d

    add-int/lit8 v8, v8, 0x1

    :cond_d
    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    :cond_e
    if-ge v8, v5, :cond_f

    move/from16 v8, v20

    :cond_f
    :goto_9
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v20

    const/16 v9, 0x9

    goto :goto_7

    :cond_10
    move/from16 v20, v3

    move-object/from16 v19, v2

    move v4, v3

    move v9, v4

    :goto_a
    const/16 v5, 0xa

    if-ge v3, v5, :cond_1a

    .line 561
    aget-object v21, v6, v0

    aget-char v5, v21, v3

    if-eqz v5, :cond_19

    if-eq v5, v12, :cond_11

    goto/16 :goto_c

    :cond_11
    if-ge v3, v10, :cond_13

    if-nez v8, :cond_12

    .line 566
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v2

    aget-object v2, v16, v18

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_b

    :cond_12
    move-object/from16 v21, v2

    .line 569
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v16, v18

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rsub-int/lit8 v5, v0, 0x8

    aget-object v5, v17, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :goto_b
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_d

    :cond_13
    move-object/from16 v21, v2

    if-ne v3, v10, :cond_15

    if-nez v4, :cond_14

    .line 574
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rsub-int/lit8 v5, v0, 0x8

    aget-object v5, v17, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_d

    :cond_14
    move v9, v4

    goto :goto_d

    .line 579
    :cond_15
    const-string v2, "\u4e2d"

    if-nez v8, :cond_17

    if-nez v4, :cond_16

    .line 581
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v16, v20

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_d

    .line 583
    :cond_16
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_b

    :cond_17
    if-nez v4, :cond_18

    .line 588
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v16, v20

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rsub-int/lit8 v5, v0, 0x8

    aget-object v5, v17, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_d

    .line 590
    :cond_18
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    rsub-int/lit8 v2, v0, 0x8

    aget-object v2, v17, v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_b

    :cond_19
    :goto_c
    move-object/from16 v21, v2

    :goto_d
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v21

    goto/16 :goto_a

    :cond_1a
    move-object/from16 v21, v2

    const/4 v2, 0x2

    if-le v4, v2, :cond_1c

    if-eq v4, v9, :cond_1c

    .line 598
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/feisha/chesshelper/chess/ChessUtil;->VAL_W:[Ljava/lang/String;

    move/from16 v5, v20

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v8, 0x8

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    aget-object v6, v3, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 600
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    .line 601
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sub-int/2addr v4, v9

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    goto :goto_e

    :cond_1b
    move-object/from16 v21, v2

    .line 605
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rsub-int/lit8 v3, v0, 0x8

    aget-object v3, v17, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    :cond_1c
    :goto_e
    move-object/from16 v2, v19

    if-le v10, v1, :cond_1e

    if-ne v0, v11, :cond_1d

    .line 611
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v20, 0x0

    aget-object v3, v15, v20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-int/2addr v10, v1

    add-int/lit8 v10, v10, -0x1

    aget-object v1, v17, v10

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 612
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    .line 613
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v15, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v8, 0x8

    rsub-int/lit8 v4, v10, 0x8

    aget-object v1, v17, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_f

    :cond_1d
    const/16 v8, 0x8

    const/16 v20, 0x0

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v15, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rsub-int/lit8 v4, v11, 0x8

    aget-object v1, v17, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_1e
    const/16 v8, 0x8

    if-ne v10, v1, :cond_1f

    .line 619
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5e73"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    rsub-int/lit8 v4, v11, 0x8

    aget-object v1, v17, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_1f
    if-ne v0, v11, :cond_20

    .line 622
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v15, v18

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-int/2addr v1, v10

    add-int/lit8 v1, v1, -0x1

    aget-object v3, v17, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 623
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    .line 624
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v15, v18

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v8, 0x8

    rsub-int/lit8 v4, v1, 0x8

    aget-object v1, v17, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_20
    const/16 v8, 0x8

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v15, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rsub-int/lit8 v4, v11, 0x8

    aget-object v1, v17, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 631
    :cond_21
    :goto_f
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    .line 632
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_22
    return-object v21

    :cond_23
    :goto_10
    move-object/from16 v21, v2

    return-object v21

    :cond_24
    :goto_11
    move-object/from16 v21, v2

    return-object v21
.end method

.method private static pieceName(C)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x4b

    if-eq p0, v0, :cond_7

    const/16 v0, 0x4e

    .line 479
    const-string v1, "\u9a6c"

    if-eq p0, v0, :cond_6

    const/16 v0, 0x50

    if-eq p0, v0, :cond_5

    const/16 v0, 0x52

    const-string v2, "\u8f66"

    if-eq p0, v0, :cond_4

    const/16 v0, 0x6b

    if-eq p0, v0, :cond_3

    const/16 v0, 0x6e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x70

    if-eq p0, v0, :cond_1

    const/16 v0, 0x72

    if-eq p0, v0, :cond_0

    const-string v0, "\u70ae"

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    .line 494
    const-string p0, ""

    return-object p0

    :pswitch_0
    return-object v0

    .line 482
    :pswitch_1
    const-string p0, "\u8c61"

    return-object p0

    .line 481
    :pswitch_2
    const-string p0, "\u58eb"

    return-object p0

    :pswitch_3
    return-object v0

    .line 489
    :pswitch_4
    const-string p0, "\u76f8"

    return-object p0

    .line 488
    :pswitch_5
    const-string p0, "\u4ed5"

    return-object p0

    :cond_0
    return-object v2

    .line 486
    :cond_1
    const-string p0, "\u5352"

    return-object p0

    :cond_2
    return-object v1

    .line 480
    :cond_3
    const-string p0, "\u5c06"

    return-object p0

    :cond_4
    return-object v2

    .line 493
    :cond_5
    const-string p0, "\u5175"

    return-object p0

    :cond_6
    return-object v1

    .line 487
    :cond_7
    const-string p0, "\u5e05"

    return-object p0

    nop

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

.method public static piecesCnt(Ljava/lang/String;)I
    .locals 4

    .line 66
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    move v1, v0

    .line 68
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 69
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x31

    if-eq v2, v3, :cond_0

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static rows(Ljava/lang/String;)[[C
    .locals 8

    const/16 v0, 0x63

    .line 129
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    .line 130
    new-array v0, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x9

    aput v3, v0, v2

    const/16 v2, 0xa

    aput v2, v0, v1

    sget-object v4, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[C

    move v4, v1

    :goto_0
    if-ge v4, v2, :cond_2

    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_1

    .line 133
    aget-object v6, v0, v4

    array-length v7, p0

    if-ge v4, v7, :cond_0

    aget-object v7, p0, v4

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v5, v7, :cond_0

    aget-object v7, p0, v4

    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    goto :goto_2

    :cond_0
    const/16 v7, 0x31

    :goto_2
    aput-char v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static setExchange(Z)V
    .locals 0

    .line 430
    sput-boolean p0, Lcom/feisha/chesshelper/chess/ChessUtil$BoardStateHolder;->EXCHANGE:Z

    return-void
.end method

.method private static sq(II)Ljava/lang/String;
    .locals 1

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p0, p0, 0x61

    int-to-char p0, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringFen(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_1

    .line 103
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    const/4 v2, 0x2

    .line 108
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->idx(Ljava/lang/String;)I

    move-result v0

    .line 109
    aget-char v3, p0, v0

    const/16 v4, 0x31

    .line 110
    aput-char v4, p0, v0

    const/4 v0, 0x4

    .line 111
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->idx(Ljava/lang/String;)I

    move-result v0

    aput-char v3, p0, v0

    const/4 v0, 0x5

    const/4 v2, 0x7

    .line 113
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/feisha/chesshelper/chess/ChessUtil;->idx(Ljava/lang/String;)I

    move-result v0

    .line 114
    aget-char v3, p0, v0

    .line 115
    aput-char v4, p0, v0

    .line 116
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->idx(Ljava/lang/String;)I

    move-result p1

    aput-char v3, p0, p1

    .line 117
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([C)V

    return-object p1

    :cond_1
    :goto_0
    return-object p0
.end method

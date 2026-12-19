.class public final Lcom/feisha/chesshelper/core/MiniBoard;
.super Ljava/lang/Object;
.source "MiniBoard.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/core/MiniBoard$BoardState;,
        Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;,
        Lcom/feisha/chesshelper/core/MiniBoard$Pen;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMiniBoard.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MiniBoard.kt\ncom/feisha/chesshelper/core/MiniBoard\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,456:1\n1#2:457\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008f\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010$\n\u0002\u0010\u000c\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u00013\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0003GHIB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010)\u001a\u00020*J\u000e\u0010+\u001a\u00020*2\u0006\u0010,\u001a\u00020#J\u0010\u0010-\u001a\u00020*2\u0006\u0010.\u001a\u00020/H\u0002J\u0008\u00100\u001a\u00020*H\u0003J\u0006\u00101\u001a\u00020*J\u0010\u00105\u001a\u00020*2\u0006\u0010,\u001a\u00020\u001aH\u0003J\u0010\u00106\u001a\u00020*2\u0006\u00107\u001a\u00020\u001aH\u0003J\u0012\u00108\u001a\u0004\u0018\u00010\u000f2\u0006\u00109\u001a\u00020\u000fH\u0002J8\u0010=\u001a\u00020*2\u0006\u0010>\u001a\u00020?2\u0006\u0010@\u001a\u00020;2\u0006\u0010A\u001a\u00020\u00052\u0006\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u00052\u0006\u0010D\u001a\u00020\u0005H\u0002J\u0008\u0010E\u001a\u00020FH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R*\u0010\u0012\u001a\u001e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00110\u0013j\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0011`\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\'\u001a\u00020#8F\u00a2\u0006\u0006\u001a\u0004\u0008\'\u0010(R\u0010\u00102\u001a\u000203X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00104R\u000e\u0010:\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006J"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/MiniBoard;",
        "",
        "<init>",
        "()V",
        "BASE_W",
        "",
        "BASE_H",
        "LP",
        "TP",
        "DW",
        "DH",
        "DC",
        "PIECE_MAP",
        "",
        "",
        "",
        "boardBmp",
        "Landroid/graphics/Bitmap;",
        "pieceBmps",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "main",
        "Landroid/os/Handler;",
        "wm",
        "Landroid/view/WindowManager;",
        "root",
        "Landroid/view/View;",
        "boardView",
        "Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;",
        "lp",
        "Landroid/view/WindowManager$LayoutParams;",
        "winW",
        "",
        "winH",
        "on",
        "",
        "lastFen",
        "lastBest",
        "lastPonder",
        "isOn",
        "()Z",
        "toggle",
        "",
        "setOn",
        "v",
        "ensureAssets",
        "ctx",
        "Landroid/content/Context;",
        "show",
        "hide",
        "tick",
        "com/feisha/chesshelper/core/MiniBoard$tick$1",
        "Lcom/feisha/chesshelper/core/MiniBoard$tick$1;",
        "attachDrag",
        "attachResize",
        "handle",
        "expandFen",
        "fen",
        "redPen",
        "Lcom/feisha/chesshelper/core/MiniBoard$Pen;",
        "blackPen",
        "drawArrow",
        "cv",
        "Landroid/graphics/Canvas;",
        "pen",
        "x1",
        "y1",
        "x2",
        "y2",
        "currentState",
        "Lcom/feisha/chesshelper/core/MiniBoard$BoardState;",
        "Pen",
        "BoardState",
        "MiniBoardView",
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


# static fields
.field private static final BASE_H:F = 711.0f

.field private static final BASE_W:F = 642.0f

.field private static final DC:F = 48.0f

.field private static final DH:F = 69.0f

.field private static final DW:F = 69.0f

.field public static final INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

.field private static final LP:F = 13.0f

.field private static final PIECE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TP:F = 13.0f

.field private static final blackPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

.field private static boardBmp:Landroid/graphics/Bitmap;

.field private static boardView:Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

.field private static lastBest:Ljava/lang/String;

.field private static lastFen:Ljava/lang/String;

.field private static lastPonder:Ljava/lang/String;

.field private static lp:Landroid/view/WindowManager$LayoutParams;

.field private static final main:Landroid/os/Handler;

.field private static on:Z

.field private static final pieceBmps:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Character;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final redPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

.field private static root:Landroid/view/View;

.field private static final tick:Lcom/feisha/chesshelper/core/MiniBoard$tick$1;

.field private static winH:I

.field private static winW:I

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$2xIe_2hredoGwVsolpHnijGjyXM(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/feisha/chesshelper/core/MiniBoard;->attachDrag$lambda$0(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$D5wRWjdLBoE_r4B-iH1XyUAfXDU(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/feisha/chesshelper/core/MiniBoard;->attachResize$lambda$0(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/feisha/chesshelper/core/MiniBoard;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/MiniBoard;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->INSTANCE:Lcom/feisha/chesshelper/core/MiniBoard;

    const/16 v0, 0xe

    .line 45
    new-array v0, v0, [Lkotlin/Pair;

    const/16 v1, 0x6b

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "bk"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x61

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "ba"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x62

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "bb"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x63

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "bc"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/16 v1, 0x6e

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "bn"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const/16 v1, 0x70

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "bp"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/16 v1, 0x72

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "br"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const/16 v1, 0x4b

    .line 46
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wk"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const/16 v1, 0x41

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wa"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const/16 v1, 0x42

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wb"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    const/16 v1, 0x43

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wc"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    const/16 v1, 0x4e

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wn"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v0, v2

    const/16 v1, 0x50

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wp"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    const/16 v1, 0x52

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const-string v2, "wr"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 44
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->PIECE_MAP:Ljava/util/Map;

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->pieceBmps:Ljava/util/HashMap;

    .line 54
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->main:Landroid/os/Handler;

    .line 64
    const-string v0, ""

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastFen:Ljava/lang/String;

    .line 65
    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastBest:Ljava/lang/String;

    .line 66
    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastPonder:Ljava/lang/String;

    .line 203
    new-instance v0, Lcom/feisha/chesshelper/core/MiniBoard$tick$1;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/MiniBoard$tick$1;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->tick:Lcom/feisha/chesshelper/core/MiniBoard$tick$1;

    .line 341
    new-instance v0, Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    const v1, -0x33bbbc

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/core/MiniBoard$Pen;-><init>(I)V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->redPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    .line 342
    new-instance v0, Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    const v1, -0xcccccd

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/core/MiniBoard$Pen;-><init>(I)V

    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->blackPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$currentState(Lcom/feisha/chesshelper/core/MiniBoard;)Lcom/feisha/chesshelper/core/MiniBoard$BoardState;
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/MiniBoard;->currentState()Lcom/feisha/chesshelper/core/MiniBoard$BoardState;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$drawArrow(Lcom/feisha/chesshelper/core/MiniBoard;Landroid/graphics/Canvas;Lcom/feisha/chesshelper/core/MiniBoard$Pen;FFFF)V
    .locals 0

    .line 32
    invoke-direct/range {p0 .. p6}, Lcom/feisha/chesshelper/core/MiniBoard;->drawArrow(Landroid/graphics/Canvas;Lcom/feisha/chesshelper/core/MiniBoard$Pen;FFFF)V

    return-void
.end method

.method public static final synthetic access$expandFen(Lcom/feisha/chesshelper/core/MiniBoard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/MiniBoard;->expandFen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBlackPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->blackPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    return-object v0
.end method

.method public static final synthetic access$getBoardBmp$p()Landroid/graphics/Bitmap;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->boardBmp:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static final synthetic access$getBoardView$p()Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->boardView:Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    return-object v0
.end method

.method public static final synthetic access$getLastBest$p()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastBest:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getLastFen$p()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastFen:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getLastPonder$p()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lastPonder:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getMain$p()Landroid/os/Handler;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->main:Landroid/os/Handler;

    return-object v0
.end method

.method public static final synthetic access$getOn$p()Z
    .locals 1

    .line 32
    sget-boolean v0, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    return v0
.end method

.method public static final synthetic access$getPieceBmps$p()Ljava/util/HashMap;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->pieceBmps:Ljava/util/HashMap;

    return-object v0
.end method

.method public static final synthetic access$getRedPen$p()Lcom/feisha/chesshelper/core/MiniBoard$Pen;
    .locals 1

    .line 32
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->redPen:Lcom/feisha/chesshelper/core/MiniBoard$Pen;

    return-object v0
.end method

.method public static final synthetic access$setLastBest$p(Ljava/lang/String;)V
    .locals 0

    .line 32
    sput-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->lastBest:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastFen$p(Ljava/lang/String;)V
    .locals 0

    .line 32
    sput-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->lastFen:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastPonder$p(Ljava/lang/String;)V
    .locals 0

    .line 32
    sput-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->lastPonder:Ljava/lang/String;

    return-void
.end method

.method private final attachDrag(Landroid/view/View;)V
    .locals 5

    .line 223
    new-instance v0, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 224
    new-instance v1, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 225
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 226
    new-instance v3, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 227
    new-instance v4, Lcom/feisha/chesshelper/core/MiniBoard$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/feisha/chesshelper/core/MiniBoard$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final attachDrag$lambda$0(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 228
    sget-object p4, Lcom/feisha/chesshelper/core/MiniBoard;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v0, 0x0

    if-nez p4, :cond_0

    return v0

    .line 229
    :cond_0
    invoke-virtual {p5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_8

    if-eq v1, v2, :cond_7

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    return v0

    .line 239
    :cond_1
    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p5}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget p0, p0, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v1, p0

    float-to-int p0, v1

    add-int/2addr p2, p0

    .line 240
    iget p0, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p5}, Landroid/view/MotionEvent;->getRawY()F

    move-result p3

    iget p1, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p3, p1

    float-to-int p1, p3

    add-int/2addr p0, p1

    .line 241
    sget-object p1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object p1

    invoke-virtual {p1}, Lcom/feisha/chesshelper/App;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    if-gez p2, :cond_2

    move p2, v0

    .line 243
    :cond_2
    sget p3, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    add-int/2addr p3, p2

    iget p5, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le p3, p5, :cond_3

    iget p2, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    sget p3, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    sub-int/2addr p2, p3

    :cond_3
    if-gez p0, :cond_4

    goto :goto_0

    :cond_4
    move v0, p0

    .line 245
    :goto_0
    sget p0, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    add-int/2addr p0, v0

    iget p3, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le p0, p3, :cond_5

    iget p0, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    sget p1, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    sub-int v0, p0, p1

    .line 246
    :cond_5
    iput p2, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 247
    iput v0, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 248
    sget-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    if-eqz p0, :cond_6

    :try_start_0
    sget-object p1, Lcom/feisha/chesshelper/core/MiniBoard;->wm:Landroid/view/WindowManager;

    if-eqz p1, :cond_6

    check-cast p4, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p1, p0, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_6
    :goto_1
    return v2

    .line 253
    :cond_7
    sget-object p0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {p0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object p0

    const-string p1, "miniboard"

    invoke-virtual {p0, p1, v0}, Lcom/feisha/chesshelper/App;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 254
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "x"

    iget p2, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "y"

    iget p2, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    .line 231
    :cond_8
    invoke-virtual {p5}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 232
    invoke-virtual {p5}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    iput p0, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 233
    iget p0, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p0, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 234
    iget p0, p4, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p0, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    return v2
.end method

.method private final attachResize(Landroid/view/View;)V
    .locals 4

    .line 265
    new-instance v0, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 266
    new-instance v1, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 267
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 268
    new-instance v3, Lcom/feisha/chesshelper/core/MiniBoard$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, v1, v2}, Lcom/feisha/chesshelper/core/MiniBoard$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final attachResize$lambda$0(Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 269
    sget-object p3, Lcom/feisha/chesshelper/core/MiniBoard;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 270
    :cond_0
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_6

    if-eq v1, v2, :cond_4

    const/4 p1, 0x2

    if-eq v1, p1, :cond_1

    return v0

    .line 280
    :cond_1
    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawX()F

    move-result p4

    iget p0, p0, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p4, p0

    int-to-float p0, p1

    mul-float/2addr p4, p0

    float-to-int p0, p4

    add-int/2addr p2, p0

    .line 281
    sget-object p0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {p0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object p0

    invoke-virtual {p0}, Lcom/feisha/chesshelper/App;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/16 p1, 0x50

    int-to-float p1, p1

    mul-float/2addr p1, p0

    float-to-int p1, p1

    if-lt p2, p1, :cond_3

    const/16 p1, 0x1ac

    int-to-float p1, p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    if-le p2, p0, :cond_2

    goto :goto_0

    .line 285
    :cond_2
    sput p2, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    int-to-float p0, p2

    const p1, 0x4431c000    # 711.0f

    mul-float/2addr p0, p1

    const p1, 0x44208000    # 642.0f

    div-float/2addr p0, p1

    float-to-int p0, p0

    .line 286
    sput p0, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    .line 287
    iput p2, p3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 288
    sget p0, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    iput p0, p3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 289
    sget-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    if-eqz p0, :cond_3

    :try_start_0
    sget-object p1, Lcom/feisha/chesshelper/core/MiniBoard;->wm:Landroid/view/WindowManager;

    if-eqz p1, :cond_3

    check-cast p3, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p1, p0, p3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_3
    :goto_0
    return v2

    .line 294
    :cond_4
    sget-object p0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {p0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object p0

    const-string p1, "miniboard"

    invoke-virtual {p0, p1, v0}, Lcom/feisha/chesshelper/App;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 295
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "w"

    sget p2, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 296
    sget-object p0, Lcom/feisha/chesshelper/core/MiniBoard;->boardView:Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;->invalidate()V

    :cond_5
    return v2

    .line 272
    :cond_6
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawX()F

    move-result p3

    iput p3, p0, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 273
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    iput p0, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 274
    sget p0, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    iput p0, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    return v2
.end method

.method private final currentState()Lcom/feisha/chesshelper/core/MiniBoard$BoardState;
    .locals 4

    .line 370
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCurrentFen()Ljava/lang/String;

    move-result-object v0

    .line 371
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCureentBest()Ljava/lang/String;

    move-result-object v1

    .line 372
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay;->getStrCureentPonder()Ljava/lang/String;

    move-result-object v2

    .line 373
    new-instance v3, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;

    invoke-direct {v3, v0, v1, v2}, Lcom/feisha/chesshelper/core/MiniBoard$BoardState;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method private final drawArrow(Landroid/graphics/Canvas;Lcom/feisha/chesshelper/core/MiniBoard$Pen;FFFF)V
    .locals 16

    move/from16 v0, p5

    move/from16 v1, p6

    sub-float v2, v1, p4

    float-to-double v2, v2

    sub-float v4, v0, p3

    float-to-double v4, v4

    .line 348
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    .line 349
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    .line 350
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    float-to-double v6, v0

    const/high16 v8, 0x42200000    # 40.0f

    float-to-double v8, v8

    mul-double v10, v8, v4

    sub-double/2addr v6, v10

    double-to-float v6, v6

    float-to-double v10, v1

    mul-double/2addr v8, v2

    sub-double/2addr v10, v8

    double-to-float v7, v10

    sub-float v8, v6, v0

    const/4 v9, 0x3

    int-to-float v9, v9

    div-float/2addr v8, v9

    add-float v13, v0, v8

    sub-float v8, v7, v1

    div-float/2addr v8, v9

    add-float v14, v1, v8

    .line 356
    invoke-virtual/range {p2 .. p2}, Lcom/feisha/chesshelper/core/MiniBoard$Pen;->getPaint()Landroid/graphics/Paint;

    move-result-object v15

    move-object/from16 v10, p1

    move/from16 v11, p3

    move/from16 v12, p4

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 358
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 359
    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    float-to-double v0, v6

    const/high16 v6, 0x41200000    # 10.0f

    float-to-double v9, v6

    mul-double/2addr v2, v9

    add-double v11, v0, v2

    double-to-float v6, v11

    float-to-double v11, v7

    mul-double/2addr v9, v4

    sub-double v4, v11, v9

    double-to-float v4, v4

    .line 360
    invoke-virtual {v8, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sub-double/2addr v0, v2

    double-to-float v0, v0

    add-double/2addr v11, v9

    double-to-float v1, v11

    .line 361
    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 362
    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 363
    invoke-virtual/range {p2 .. p2}, Lcom/feisha/chesshelper/core/MiniBoard$Pen;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    move-object/from16 v10, p1

    invoke-virtual {v10, v8, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 364
    invoke-virtual {v8}, Landroid/graphics/Path;->reset()V

    return-void
.end method

.method private final ensureAssets(Landroid/content/Context;)V
    .locals 8

    .line 82
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->boardBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 84
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "miniboard/board.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v1, v0

    check-cast v1, Ljava/io/InputStream;

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v2, 0x0

    :try_start_2
    invoke-static {v0, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sput-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->boardBmp:Landroid/graphics/Bitmap;

    .line 85
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->PIECE_MAP:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Character;

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 86
    sget-object v4, Lcom/feisha/chesshelper/core/MiniBoard;->pieceBmps:Ljava/util/HashMap;

    check-cast v4, Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "miniboard/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ".png"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    check-cast v1, Ljava/io/Closeable;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    move-object v5, v1

    check-cast v5, Ljava/io/InputStream;

    .line 87
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 86
    :try_start_4
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :cond_1
    :goto_1
    return-void

    :catchall_2
    move-exception p1

    .line 84
    :try_start_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-static {v0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p1

    .line 91
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5c0f\u68cb\u76d8\u7d20\u6750\u52a0\u8f7d\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method private final expandFen(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 313
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/String;

    const-string v2, " "

    const/4 v6, 0x0

    aput-object v2, v1, v6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    check-cast v0, Ljava/lang/String;

    .line 314
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    new-array v8, p1, [Ljava/lang/String;

    const-string v0, "/"

    aput-object v0, v8, v6

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 315
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1

    return-object v3

    .line 316
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x64

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 317
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v6

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    add-int/lit8 v5, v4, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 318
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    move v9, v6

    :goto_2
    if-ge v9, v8, :cond_4

    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x31

    if-gt v11, v10, :cond_2

    const/16 v12, 0x3a

    if-ge v10, v12, :cond_2

    add-int/lit8 v10, v10, -0x30

    move v12, v6

    :goto_3
    if-ge v12, v10, :cond_3

    .line 320
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 322
    :cond_2
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 325
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, p1

    if-ge v4, v7, :cond_5

    const/16 v4, 0x2f

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    move v4, v5

    goto :goto_1

    .line 328
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 v0, 0x5a

    if-lt p1, v0, :cond_7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    return-object v3
.end method

.method private final show()V
    .locals 18

    move-object/from16 v1, p0

    .line 97
    sget-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v0

    .line 98
    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/feisha/chesshelper/core/MiniBoard;->ensureAssets(Landroid/content/Context;)V

    .line 99
    sget-object v3, Lcom/feisha/chesshelper/core/MiniBoard;->boardBmp:Landroid/graphics/Bitmap;

    if-nez v3, :cond_0

    .line 100
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u5c0f\u68cb\u76d8\u7d20\u6750\u7f3a\u5931"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void

    .line 103
    :cond_0
    const-string v3, "window"

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/App;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/WindowManager;

    .line 104
    sput-object v3, Lcom/feisha/chesshelper/core/MiniBoard;->wm:Landroid/view/WindowManager;

    .line 106
    invoke-virtual {v0}, Lcom/feisha/chesshelper/App;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    .line 107
    iget v5, v4, Landroid/util/DisplayMetrics;->density:F

    const/16 v6, 0xc8

    int-to-float v6, v6

    mul-float/2addr v6, v5

    float-to-int v6, v6

    int-to-float v7, v6

    .line 110
    iget v8, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v8, v8

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_1

    iget v6, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v6, v6

    mul-float/2addr v6, v9

    float-to-int v6, v6

    .line 114
    :cond_1
    const-string v7, "miniboard"

    const/4 v8, 0x0

    invoke-virtual {v0, v7, v8}, Lcom/feisha/chesshelper/App;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 115
    const-string v7, "x"

    const/16 v9, 0x1e

    invoke-interface {v0, v7, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 116
    const-string v9, "y"

    const/16 v10, 0x190

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 117
    const-string v10, "w"

    invoke-interface {v0, v10, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v10, 0x64

    int-to-float v11, v10

    mul-float/2addr v11, v5

    float-to-int v11, v11

    if-le v0, v11, :cond_2

    const/16 v11, 0x384

    int-to-float v11, v11

    mul-float/2addr v11, v5

    float-to-int v11, v11

    if-ge v0, v11, :cond_2

    goto :goto_0

    :cond_2
    move v0, v8

    :goto_0
    if-lez v0, :cond_3

    move v6, v0

    .line 123
    :cond_3
    sput v6, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    int-to-float v0, v6

    const v6, 0x4431c000    # 711.0f

    mul-float/2addr v0, v6

    const v6, 0x44208000    # 642.0f

    div-float/2addr v0, v6

    float-to-int v0, v0

    .line 124
    sput v0, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    .line 126
    new-instance v0, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    invoke-direct {v0, v2}, Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;-><init>(Landroid/content/Context;)V

    .line 127
    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->boardView:Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    .line 130
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 131
    sget v11, Lcom/feisha/chesshelper/R$drawable;->ic_fw_board:I

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    const v11, 0x3f0ccccd    # 0.55f

    .line 132
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setAlpha(F)V

    const v11, 0x3ed70a3d    # 0.42f

    .line 133
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 134
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 136
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 138
    check-cast v0, Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 137
    invoke-virtual {v11, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    check-cast v6, Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v12, 0x22

    int-to-float v12, v12

    mul-float/2addr v12, v5

    float-to-int v5, v12

    const v12, 0x800055

    invoke-direct {v2, v5, v5, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 142
    invoke-virtual {v11, v6, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v12, Landroid/view/WindowManager$LayoutParams;

    .line 150
    sget v13, Lcom/feisha/chesshelper/core/MiniBoard;->winW:I

    sget v14, Lcom/feisha/chesshelper/core/MiniBoard;->winH:I

    const/16 v16, 0x28

    const/16 v17, -0x3

    const/16 v15, 0x7f6

    .line 149
    invoke-direct/range {v12 .. v17}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v2, 0x800033

    .line 159
    iput v2, v12, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 160
    iget v2, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v2, v10

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v7, v8, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    iput v2, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 161
    iget v2, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v2, v10

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v9, v8, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    iput v2, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 162
    sput-object v12, Lcom/feisha/chesshelper/core/MiniBoard;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 165
    :try_start_0
    move-object v2, v11

    check-cast v2, Landroid/view/View;

    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v3, v2, v12}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    check-cast v11, Landroid/view/View;

    sput-object v11, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    const/4 v2, 0x1

    .line 173
    sput-boolean v2, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    .line 174
    const-string v2, ""

    sput-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->lastFen:Ljava/lang/String;

    .line 175
    sput-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->lastBest:Ljava/lang/String;

    .line 176
    sput-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->lastPonder:Ljava/lang/String;

    .line 179
    invoke-direct {v1, v0}, Lcom/feisha/chesshelper/core/MiniBoard;->attachDrag(Landroid/view/View;)V

    .line 181
    invoke-direct {v1, v6}, Lcom/feisha/chesshelper/core/MiniBoard;->attachResize(Landroid/view/View;)V

    .line 184
    sget-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->main:Landroid/os/Handler;

    sget-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->tick:Lcom/feisha/chesshelper/core/MiniBoard$tick$1;

    check-cast v2, Ljava/lang/Runnable;

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 185
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u5c0f\u68cb\u76d8\u5df2\u5f00\u542f"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    .line 167
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5c0f\u68cb\u76d8\u6dfb\u52a0\u5931\u8d25: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 168
    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    .line 169
    sput-object v0, Lcom/feisha/chesshelper/core/MiniBoard;->lp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public final hide()V
    .locals 3

    const/4 v0, 0x0

    .line 189
    sput-boolean v0, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    .line 190
    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->main:Landroid/os/Handler;

    sget-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->tick:Lcom/feisha/chesshelper/core/MiniBoard$tick$1;

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 191
    sget-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    if-nez v1, :cond_0

    return-void

    .line 193
    :cond_0
    :try_start_0
    sget-object v2, Lcom/feisha/chesshelper/core/MiniBoard;->wm:Landroid/view/WindowManager;

    if-eqz v2, :cond_1

    invoke-interface {v2, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v1, 0x0

    .line 196
    sput-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->root:Landroid/view/View;

    .line 197
    sput-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->boardView:Lcom/feisha/chesshelper/core/MiniBoard$MiniBoardView;

    .line 198
    sput-object v1, Lcom/feisha/chesshelper/core/MiniBoard;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 199
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->syncBoardButton(Z)V

    .line 200
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u5c0f\u68cb\u76d8\u5df2\u5173\u95ed"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final isOn()Z
    .locals 1

    .line 68
    sget-boolean v0, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    return v0
.end method

.method public final setOn(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 77
    sget-boolean v0, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/feisha/chesshelper/core/MiniBoard;->show()V

    :cond_0
    if-nez p1, :cond_1

    .line 78
    sget-boolean p1, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/MiniBoard;->hide()V

    :cond_1
    return-void
.end method

.method public final toggle()V
    .locals 1

    .line 73
    sget-boolean v0, Lcom/feisha/chesshelper/core/MiniBoard;->on:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/MiniBoard;->hide()V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/MiniBoard;->show()V

    return-void
.end method

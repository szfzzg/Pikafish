.class public final Lcom/feisha/chesshelper/core/Tap;
.super Ljava/lang/Object;
.source "Tap.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0013J \u0010\u0014\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0013J\u0018\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0010H\u0002J\u0006\u0010\u0017\u001a\u00020\u000bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u00078F\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/Tap;",
        "",
        "<init>",
        "()V",
        "main",
        "Landroid/os/Handler;",
        "service",
        "Lcom/feisha/chesshelper/service/ChessAccessibilityService;",
        "getService",
        "()Lcom/feisha/chesshelper/service/ChessAccessibilityService;",
        "available",
        "",
        "getAvailable",
        "()Z",
        "press",
        "x",
        "",
        "y",
        "duration",
        "",
        "pressSync",
        "tapPath",
        "Landroid/graphics/Path;",
        "back",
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
.field public static final INSTANCE:Lcom/feisha/chesshelper/core/Tap;

.field private static final main:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$uO-W8qXibI12FIWnDF292hXSdBQ(IIJLkotlin/jvm/internal/Ref$BooleanRef;Lcom/feisha/chesshelper/service/ChessAccessibilityService;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/feisha/chesshelper/core/Tap;->pressSync$lambda$0(IIJLkotlin/jvm/internal/Ref$BooleanRef;Lcom/feisha/chesshelper/service/ChessAccessibilityService;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/feisha/chesshelper/core/Tap;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/Tap;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/feisha/chesshelper/core/Tap;->main:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic press$default(Lcom/feisha/chesshelper/core/Tap;IIJILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const-wide/16 p3, 0x32

    .line 25
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/feisha/chesshelper/core/Tap;->press(IIJ)Z

    move-result p0

    return p0
.end method

.method public static synthetic pressSync$default(Lcom/feisha/chesshelper/core/Tap;IIJILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const-wide/16 p3, 0x32

    .line 44
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/feisha/chesshelper/core/Tap;->pressSync(IIJ)Z

    move-result p0

    return p0
.end method

.method private static final pressSync$lambda$0(IIJLkotlin/jvm/internal/Ref$BooleanRef;Lcom/feisha/chesshelper/service/ChessAccessibilityService;Ljava/util/concurrent/CountDownLatch;)V
    .locals 7

    .line 52
    sget-object v0, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-direct {v0, p0, p1}, Lcom/feisha/chesshelper/core/Tap;->tapPath(II)Landroid/graphics/Path;

    move-result-object v2

    .line 53
    new-instance v1, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 p0, 0x1

    invoke-static {p2, p3, p0, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    const-wide/16 v3, 0x0

    invoke-direct/range {v1 .. v6}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 54
    new-instance p0, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p0}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p0, v1}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p0

    .line 55
    new-instance p1, Lcom/feisha/chesshelper/core/Tap$pressSync$1$1;

    invoke-direct {p1, p6}, Lcom/feisha/chesshelper/core/Tap$pressSync$1$1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    check-cast p1, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    const/4 p2, 0x0

    invoke-virtual {p5, p0, p1, p2}, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p0

    iput-boolean p0, p4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 64
    iget-boolean p0, p4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez p0, :cond_0

    invoke-virtual {p6}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    return-void
.end method

.method private final tapPath(II)Landroid/graphics/Path;
    .locals 2

    .line 77
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    .line 78
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr p1, v1

    add-float/2addr p2, v1

    .line 79
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    return-object v0
.end method


# virtual methods
.method public final back()Z
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 84
    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->performGlobalAction(I)Z

    move-result v0

    return v0
.end method

.method public final getAvailable()Z
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;
    .locals 1

    .line 20
    sget-object v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->Companion:Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;->getInstance()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    return-object v0
.end method

.method public final press(IIJ)Z
    .locals 7

    .line 26
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    if-nez v0, :cond_0

    move-object p1, p0

    check-cast p1, Lcom/feisha/chesshelper/core/Tap;

    .line 27
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string p2, "\u65e0\u969c\u788d\u670d\u52a1\u672a\u5f00\u542f\uff0c\u65e0\u6cd5\u70b9\u51fb"

    invoke-virtual {p1, p2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 33
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/feisha/chesshelper/core/Tap;->tapPath(II)Landroid/graphics/Path;

    move-result-object v2

    .line 34
    new-instance v1, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v3, 0x1

    invoke-static {p3, p4, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    const-wide/16 v3, 0x0

    invoke-direct/range {v1 .. v6}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 35
    new-instance p3, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p3}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p3, v1}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p3

    invoke-virtual {p3}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p3

    const/4 p4, 0x0

    .line 36
    invoke-virtual {v0, p3, p4, p4}, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 38
    sget-object p4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u70b9\u51fb\u5931\u8d25 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    :cond_1
    return p3
.end method

.method public final pressSync(IIJ)Z
    .locals 9

    .line 45
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v6

    if-nez v6, :cond_0

    const/4 p1, 0x0

    return p1

    .line 49
    :cond_0
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 50
    new-instance v5, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 51
    sget-object v8, Lcom/feisha/chesshelper/core/Tap;->main:Landroid/os/Handler;

    new-instance v0, Lcom/feisha/chesshelper/core/Tap$$ExternalSyntheticLambda0;

    move v1, p1

    move v2, p2

    move-wide v3, p3

    invoke-direct/range {v0 .. v7}, Lcom/feisha/chesshelper/core/Tap$$ExternalSyntheticLambda0;-><init>(IIJLkotlin/jvm/internal/Ref$BooleanRef;Lcom/feisha/chesshelper/service/ChessAccessibilityService;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/16 p1, 0x5dc

    int-to-long p1, p1

    add-long p3, v3, p1

    .line 66
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v7, p3, p4, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 67
    iget-boolean p1, v5, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return p1
.end method

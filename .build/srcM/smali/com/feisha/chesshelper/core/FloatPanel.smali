.class public final Lcom/feisha/chesshelper/core/FloatPanel;
.super Ljava/lang/Object;
.source "FloatPanel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFloatPanel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FloatPanel.kt\ncom/feisha/chesshelper/core/FloatPanel\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,349:1\n1#2:350\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u00012B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0008\u0010\u001c\u001a\u00020\u001dH\u0007J\u0006\u0010\u001e\u001a\u00020\u001dJ\u0016\u0010\u001f\u001a\u00020\u001d2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u0016J\u000e\u0010#\u001a\u00020\u001d2\u0006\u0010$\u001a\u00020\u0016J\u000e\u0010%\u001a\u00020\u001d2\u0006\u0010&\u001a\u00020\u0016J\u000e\u0010\'\u001a\u00020\u001d2\u0006\u0010&\u001a\u00020\u0016J\u000e\u0010(\u001a\u00020\u001d2\u0006\u0010)\u001a\u00020!J\u001e\u0010*\u001a\u00020\u001d2\u0006\u0010+\u001a\u00020\u000b2\u000c\u0010,\u001a\u0008\u0012\u0004\u0012\u00020\u001d0-H\u0003J\u0010\u0010.\u001a\u00020\u001d2\u0006\u0010+\u001a\u00020\u000bH\u0003J\u0010\u0010/\u001a\u00020\u001d2\u0006\u0010+\u001a\u00020\u000bH\u0003J\u0008\u00100\u001a\u00020\u001dH\u0002J\u0008\u00101\u001a\u00020\u001dH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u001a\u001a\u00020\u00168F\u00a2\u0006\u0006\u001a\u0004\u0008\u001a\u0010\u001b\u00a8\u00063"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/FloatPanel;",
        "",
        "ctx",
        "Landroid/content/Context;",
        "cb",
        "Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;",
        "<init>",
        "(Landroid/content/Context;Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;)V",
        "wm",
        "Landroid/view/WindowManager;",
        "root",
        "Landroid/view/View;",
        "lp",
        "Landroid/view/WindowManager$LayoutParams;",
        "tvInfo",
        "Landroid/widget/TextView;",
        "tvTime",
        "ivPlay",
        "Landroid/widget/ImageView;",
        "ivManual",
        "ivBoard",
        "manualOn",
        "",
        "boardOn",
        "infoPanel",
        "collapsed",
        "isShowing",
        "()Z",
        "show",
        "",
        "hide",
        "updateInfo",
        "text",
        "",
        "kill",
        "setPlaying",
        "playing",
        "setManual",
        "on",
        "setBoard",
        "setTimeText",
        "s",
        "attachTap",
        "v",
        "onTap",
        "Lkotlin/Function0;",
        "attachTime",
        "attachInfo",
        "collapse",
        "expand",
        "Callbacks",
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
.field private boardOn:Z

.field private final cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

.field private collapsed:Z

.field private final ctx:Landroid/content/Context;

.field private infoPanel:Landroid/view/View;

.field private ivBoard:Landroid/widget/ImageView;

.field private ivManual:Landroid/widget/ImageView;

.field private ivPlay:Landroid/widget/ImageView;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private manualOn:Z

.field private root:Landroid/view/View;

.field private tvInfo:Landroid/widget/TextView;

.field private tvTime:Landroid/widget/TextView;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$2_E1dKBGlvWZvzCB9QQf3EzOQ2E(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7KcQcrSHQs_MssDreksSqCg9jCs(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTime$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$8LYwyDT-tYeMmVx0x7GpgXIhdAA(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$LongRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/feisha/chesshelper/core/FloatPanel;->attachInfo$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$LongRef;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Ah9WXh-CsO9zpHFuVeUsHM8EAeI(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$3(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Cy1jMqQ_jsLFgHJRx5kTvPwrHLU(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$2(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FItWgZpw1JX2FV--fzs8bKi-beM(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$4(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MJK7kufY_iI5XFnwd00rZugaoJs(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$1(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Uk19Rp80ddLslx_RiH0S2RB9NX8(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rgDtctmneJ1AaJW96jKmssR5tZs(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->show$lambda$5(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cb"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    .line 36
    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    return-void
.end method

.method private final attachInfo(Landroid/view/View;)V
    .locals 9

    .line 283
    new-instance v2, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 284
    new-instance v3, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 285
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 286
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 287
    new-instance v6, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 288
    new-instance v8, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 289
    new-instance v7, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 290
    new-instance v0, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda0;

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda0;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$LongRef;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final attachInfo$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$LongRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 291
    iget-object p8, p0, Lcom/feisha/chesshelper/core/FloatPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v0, 0x0

    if-nez p8, :cond_0

    return v0

    .line 292
    :cond_0
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    if-eq v1, v2, :cond_7

    const/4 p7, 0x2

    if-eq v1, p7, :cond_1

    return v0

    .line 304
    :cond_1
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result p7

    iget p1, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p7, p1

    .line 305
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p1, p2

    .line 306
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p9, 0x41000000    # 8.0f

    cmpl-float p2, p2, p9

    if-gtz p2, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, p9

    if-lez p2, :cond_3

    .line 307
    :cond_2
    iput-boolean v2, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 309
    :cond_3
    iget p2, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int p3, p7

    add-int/2addr p2, p3

    iput p2, p8, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 310
    iget p2, p4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int p1, p1

    add-int/2addr p2, p1

    iput p2, p8, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 311
    iget-object p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-eqz p1, :cond_4

    :try_start_0
    iget-object p2, p0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    check-cast p8, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p2, p1, p8}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 312
    :catch_0
    :cond_4
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x43480000    # 200.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    iget-boolean p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->collapsed:Z

    if-eqz p1, :cond_5

    .line 313
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->expand()V

    .line 315
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide p3, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long/2addr p1, p3

    const-wide/16 p3, 0x1388

    cmp-long p1, p1, p3

    if-lez p1, :cond_6

    .line 316
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onClose()V

    :cond_6
    return v2

    .line 322
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    .line 323
    iget-boolean p3, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez p3, :cond_9

    iget-wide p3, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long p3, p1, p3

    const-wide/16 p5, 0xbb8

    cmp-long p3, p3, p5

    if-gez p3, :cond_9

    .line 324
    iget-wide p3, p7, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long p3, p1, p3

    const-wide/16 p5, 0x1f4

    cmp-long p3, p3, p5

    if-gez p3, :cond_8

    .line 325
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->collapse()V

    goto :goto_0

    .line 327
    :cond_8
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onCopyFen()V

    .line 329
    :goto_0
    iput-wide p1, p7, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    :cond_9
    return v2

    .line 294
    :cond_a
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    iput p0, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 295
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    iput p0, p2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 296
    iget p0, p8, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p0, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 297
    iget p0, p8, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p0, p4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 298
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iput-wide p0, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 299
    iput-boolean v0, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v2
.end method

.method private final attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 179
    new-instance v2, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 180
    new-instance v3, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 181
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 182
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 183
    new-instance v6, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 184
    new-instance v7, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 185
    new-instance v0, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda2;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final attachTap$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 186
    iget-object p8, p0, Lcom/feisha/chesshelper/core/FloatPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v0, 0x0

    if-nez p8, :cond_0

    return v0

    .line 187
    :cond_0
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_9

    if-eq v1, v2, :cond_7

    const/4 p7, 0x2

    if-eq v1, p7, :cond_1

    return v0

    .line 199
    :cond_1
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result p7

    iget p1, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p7, p1

    .line 200
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr p1, p2

    .line 201
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p9, 0x41000000    # 8.0f

    cmpl-float p2, p2, p9

    if-gtz p2, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, p9

    if-lez p2, :cond_3

    .line 202
    :cond_2
    iput-boolean v2, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 204
    :cond_3
    iget p2, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int p3, p7

    add-int/2addr p2, p3

    iput p2, p8, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 205
    iget p2, p4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int p1, p1

    add-int/2addr p2, p1

    iput p2, p8, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 206
    iget-object p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-eqz p1, :cond_4

    :try_start_0
    iget-object p2, p0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    check-cast p8, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {p2, p1, p8}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    :catch_0
    :cond_4
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x43480000    # 200.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    iget-boolean p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->collapsed:Z

    if-eqz p1, :cond_5

    .line 208
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/FloatPanel;->expand()V

    .line 210
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide p3, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long/2addr p1, p3

    const-wide/16 p3, 0x1388

    cmp-long p1, p1, p3

    if-lez p1, :cond_6

    .line 211
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onClose()V

    :cond_6
    return v2

    .line 217
    :cond_7
    iget-boolean p0, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez p0, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iget-wide p2, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long/2addr p0, p2

    const-wide/16 p2, 0xbb8

    cmp-long p0, p0, p2

    if-gez p0, :cond_8

    .line 218
    invoke-interface {p7}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_8
    return v2

    .line 189
    :cond_9
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    iput p0, p1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 190
    invoke-virtual {p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    iput p0, p2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 191
    iget p0, p8, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p0, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 192
    iget p0, p8, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p0, p4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    iput-wide p0, p5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 194
    iput-boolean v0, p6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v2
.end method

.method private final attachTime(Landroid/view/View;)V
    .locals 9

    .line 230
    new-instance v2, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 231
    new-instance v3, Lkotlin/jvm/internal/Ref$FloatRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$FloatRef;-><init>()V

    .line 232
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 233
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 234
    new-instance v6, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    .line 235
    new-instance v7, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 236
    new-instance v8, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 237
    new-instance v0, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda1;

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda1;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final attachTime$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$FloatRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    .line 238
    iget-object v8, v0, Lcom/feisha/chesshelper/core/FloatPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v9, 0x0

    if-nez v8, :cond_0

    return v9

    .line 239
    :cond_0
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v10

    const/4 v11, 0x1

    if-eqz v10, :cond_8

    if-eq v10, v11, :cond_7

    const/4 v12, 0x2

    if-eq v10, v12, :cond_1

    return v9

    .line 252
    :cond_1
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result v9

    iget v1, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v9, v1

    .line 253
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v10, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v1, v10

    .line 254
    iget-boolean v10, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/high16 v14, 0x41a00000    # 20.0f

    if-nez v10, :cond_3

    iget-boolean v10, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v10, :cond_3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v14

    if-lez v10, :cond_3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpl-float v10, v10, v15

    if-lez v10, :cond_3

    .line 255
    iget-object v3, v0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    cmpl-float v1, v1, v13

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    move v12, v11

    :goto_0
    invoke-interface {v3, v12}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onTimeStep(I)V

    .line 256
    iput-boolean v11, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 257
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    goto :goto_2

    .line 258
    :cond_3
    iget-boolean v6, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v6, :cond_5

    .line 259
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v3, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v14

    if-lez v1, :cond_6

    .line 260
    iget-object v1, v0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    sub-float/2addr v3, v4

    cmpl-float v3, v3, v13

    if-lez v3, :cond_4

    goto :goto_1

    :cond_4
    move v12, v11

    :goto_1
    invoke-interface {v1, v12}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onTimeStep(I)V

    .line 261
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    goto :goto_2

    .line 263
    :cond_5
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v6, 0x41200000    # 10.0f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_6

    .line 264
    iput-boolean v11, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 265
    iget v2, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int v3, v9

    add-int/2addr v2, v3

    iput v2, v8, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 266
    iget v2, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    float-to-int v1, v1

    add-int/2addr v2, v1

    iput v2, v8, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 267
    iget-object v1, v0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-eqz v1, :cond_6

    :try_start_0
    iget-object v2, v0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v2, v1, v8}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    :catch_0
    :cond_6
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-lez v1, :cond_7

    .line 270
    iget-object v0, v0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {v0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onClose()V

    :cond_7
    return v11

    .line 241
    :cond_8
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, v1, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 242
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, v2, Lkotlin/jvm/internal/Ref$FloatRef;->element:F

    .line 243
    iget v0, v8, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 244
    iget v0, v8, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 245
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, v5, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 246
    iput-boolean v9, v6, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 247
    iput-boolean v9, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return v11
.end method

.method private final collapse()V
    .locals 2

    const/4 v0, 0x1

    .line 340
    iput-boolean v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->collapsed:Z

    .line 341
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->infoPanel:Landroid/view/View;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private final expand()V
    .locals 2

    const/4 v0, 0x0

    .line 345
    iput-boolean v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->collapsed:Z

    .line 346
    iget-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->infoPanel:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private static final show$lambda$0(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onPlayToggle()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final show$lambda$1(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onManualToggle()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final show$lambda$2(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onBoardToggle()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final show$lambda$3(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onChange()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final show$lambda$4(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onFlash()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final show$lambda$5(Lcom/feisha/chesshelper/core/FloatPanel;)Lkotlin/Unit;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->cb:Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-interface {p0}, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;->onSave()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final hide()V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 117
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    .line 121
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 122
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvInfo:Landroid/widget/TextView;

    .line 123
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvTime:Landroid/widget/TextView;

    .line 124
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivPlay:Landroid/widget/ImageView;

    .line 125
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivManual:Landroid/widget/ImageView;

    .line 126
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivBoard:Landroid/widget/ImageView;

    .line 127
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->infoPanel:Landroid/view/View;

    const/4 v0, 0x0

    .line 128
    iput-boolean v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->collapsed:Z

    return-void
.end method

.method public final isShowing()Z
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final setBoard(Z)V
    .locals 1

    .line 159
    iput-boolean p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->boardOn:Z

    .line 160
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivBoard:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const p1, -0xdd6601

    .line 162
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 163
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void

    .line 165
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    const p1, 0x3f59999a    # 0.85f

    .line 166
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public final setManual(Z)V
    .locals 1

    .line 145
    iput-boolean p1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->manualOn:Z

    .line 146
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivManual:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const p1, -0x666667

    .line 148
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    const p1, 0x3f266666    # 0.65f

    .line 149
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void

    .line 151
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 152
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public final setPlaying(Z)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    sget p1, Lcom/feisha/chesshelper/R$drawable;->ic_fw_pause:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/feisha/chesshelper/R$drawable;->ic_fw_play:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public final setTimeText(Ljava/lang/String;)V
    .locals 1

    const-string v0, "s"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvTime:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final show()V
    .locals 10

    .line 56
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/feisha/chesshelper/R$layout;->view_float:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 60
    iput-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    .line 61
    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Cfg;->getFloatyAlpha()D

    move-result-wide v3

    double-to-float v1, v3

    const v3, 0x3dcccccd    # 0.1f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 63
    sget v1, Lcom/feisha/chesshelper/R$id;->tvInfo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvInfo:Landroid/widget/TextView;

    .line 64
    sget v1, Lcom/feisha/chesshelper/R$id;->tvTime:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvTime:Landroid/widget/TextView;

    .line 65
    sget v1, Lcom/feisha/chesshelper/R$id;->ivPlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivPlay:Landroid/widget/ImageView;

    .line 66
    sget v1, Lcom/feisha/chesshelper/R$id;->ivManual:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivManual:Landroid/widget/ImageView;

    .line 67
    sget v1, Lcom/feisha/chesshelper/R$id;->ivBoard:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ivBoard:Landroid/widget/ImageView;

    .line 68
    sget v1, Lcom/feisha/chesshelper/R$id;->floatInfo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->infoPanel:Landroid/view/View;

    .line 69
    iget-boolean v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->manualOn:Z

    invoke-virtual {p0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    .line 70
    iget-boolean v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->boardOn:Z

    invoke-virtual {p0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setBoard(Z)V

    .line 73
    iget-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/16 v3, 0x14a

    int-to-float v3, v3

    .line 74
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 75
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v4

    float-to-int v1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 77
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x228

    const/4 v9, -0x3

    const/4 v6, -0x2

    const/16 v7, 0x7f6

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v1, 0x800033

    .line 89
    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x1e

    .line 90
    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 v1, 0x24

    int-to-float v1, v1

    .line 92
    iget-object v3, p0, Lcom/feisha/chesshelper/core/FloatPanel;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 93
    iput-object v4, p0, Lcom/feisha/chesshelper/core/FloatPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 96
    :try_start_0
    iget-object v1, p0, Lcom/feisha/chesshelper/core/FloatPanel;->wm:Landroid/view/WindowManager;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v1, v0, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    sget v1, Lcom/feisha/chesshelper/R$id;->fPlay:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "findViewById(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda3;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 105
    sget v1, Lcom/feisha/chesshelper/R$id;->fManual:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda4;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 106
    sget v1, Lcom/feisha/chesshelper/R$id;->fBoard:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda5;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 107
    sget v1, Lcom/feisha/chesshelper/R$id;->fChange:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda6;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 108
    sget v1, Lcom/feisha/chesshelper/R$id;->fFlash:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda7;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 109
    sget v1, Lcom/feisha/chesshelper/R$id;->fSave:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/feisha/chesshelper/core/FloatPanel$$ExternalSyntheticLambda8;-><init>(Lcom/feisha/chesshelper/core/FloatPanel;)V

    invoke-direct {p0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTap(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    .line 110
    sget v1, Lcom/feisha/chesshelper/R$id;->fTime:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->attachTime(Landroid/view/View;)V

    .line 111
    sget v1, Lcom/feisha/chesshelper/R$id;->floatInfo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/feisha/chesshelper/core/FloatPanel;->attachInfo(Landroid/view/View;)V

    return-void

    :catch_0
    move-exception v0

    .line 98
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u60ac\u6d6e\u7a97\u6dfb\u52a0\u5931\u8d25: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 99
    iput-object v2, p0, Lcom/feisha/chesshelper/core/FloatPanel;->root:Landroid/view/View;

    return-void
.end method

.method public final updateInfo(Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/feisha/chesshelper/core/FloatPanel;->tvInfo:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_1

    const/16 p1, -0x100

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    .line 136
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

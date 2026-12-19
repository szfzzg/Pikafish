.class public final Lcom/feisha/chesshelper/core/AutoPlay;
.super Ljava/lang/Object;
.source "AutoPlay.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;,
        Lcom/feisha/chesshelper/core/AutoPlay$StopSignal;,
        Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoPlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoPlay.kt\ncom/feisha/chesshelper/core/AutoPlay\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,1352:1\n1#2:1353\n1104#3,3:1354\n1104#3,3:1357\n774#4:1360\n865#4,2:1361\n13805#5,2:1363\n13805#5,2:1365\n13130#5,3:1367\n*S KotlinDebug\n*F\n+ 1 AutoPlay.kt\ncom/feisha/chesshelper/core/AutoPlay\n*L\n522#1:1354,3\n523#1:1357,3\n570#1:1360\n570#1:1361,2\n599#1:1363,2\n630#1:1365,2\n700#1:1367,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0091\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0017\n\u0002\u0010\u000b\n\u0002\u0008\u0013\n\u0002\u0010!\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0008\u0004\n\u0002\u0010\u0006\n\u0002\u0008\u0010\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0013*\u0001a\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0006\u008e\u0001\u008f\u0001\u0090\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010K\u001a\u00020D2\u0006\u0010L\u001a\u00020#J\u0006\u0010W\u001a\u00020DJ\u0006\u0010X\u001a\u00020DJ\u0006\u0010Y\u001a\u00020DJ\u0006\u0010Z\u001a\u00020DJ\u0010\u0010[\u001a\u00020D2\u0006\u0010\\\u001a\u00020#H\u0002J\u0006\u0010]\u001a\u00020DJ\u0008\u0010^\u001a\u00020DH\u0002J\u0008\u0010_\u001a\u00020DH\u0002J\u0010\u0010c\u001a\u00020\u000b2\u0006\u0010d\u001a\u00020eH\u0002J\u0008\u0010f\u001a\u00020\u0005H\u0002J\u0008\u0010g\u001a\u00020DH\u0002J\u0008\u0010h\u001a\u00020DH\u0002J\u0008\u0010i\u001a\u00020DH\u0002J\u0008\u0010j\u001a\u00020\u000bH\u0002J\u0006\u0010k\u001a\u00020DJ\u0012\u0010l\u001a\u00020D2\u0008\u0008\u0002\u0010m\u001a\u00020#H\u0002J\u0010\u0010n\u001a\u00020#2\u0006\u0010o\u001a\u00020\u000bH\u0002J\u0006\u0010r\u001a\u00020#J\u0006\u0010s\u001a\u00020DJ\u0016\u0010t\u001a\u00020#2\u000c\u0010u\u001a\u0008\u0012\u0004\u0012\u00020w0vH\u0002J\u0010\u0010z\u001a\u00020D2\u0006\u0010{\u001a\u00020\u0005H\u0002J\u0012\u0010|\u001a\u00020D2\u0008\u0008\u0002\u0010m\u001a\u00020#H\u0002J\"\u0010}\u001a\u00020~2\u0006\u0010\u007f\u001a\u00020\u000b2\u0007\u0010\u0080\u0001\u001a\u00020\u000b2\u0007\u0010\u0081\u0001\u001a\u00020\u000bH\u0002J\u0011\u0010\u0082\u0001\u001a\u00020~2\u0006\u0010\u007f\u001a\u00020\u000bH\u0002J\u001c\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u000b2\u0006\u0010.\u001a\u00020#2\u0007\u0010\u0084\u0001\u001a\u00020\u000bH\u0002J\u001b\u0010\u0085\u0001\u001a\u00020D2\u0007\u0010\u0086\u0001\u001a\u00020\u000b2\u0007\u0010\u0087\u0001\u001a\u00020#H\u0002J\u0007\u0010\u0088\u0001\u001a\u00020DJ\u0007\u0010\u0089\u0001\u001a\u00020DJ\u0007\u0010\u008a\u0001\u001a\u00020\u000bJ\t\u0010\u008b\u0001\u001a\u00020DH\u0002J\u0012\u0010\u008c\u0001\u001a\u00020D2\u0007\u0010\u008d\u0001\u001a\u00020yH\u0002R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\r\"\u0004\u0008\u0012\u0010\u000fR\u001a\u0010\u0013\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\r\"\u0004\u0008\u0015\u0010\u000fR\u001a\u0010\u0016\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\r\"\u0004\u0008\u0018\u0010\u000fR\u001a\u0010\u0019\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\r\"\u0004\u0008\u001b\u0010\u000fR\u001a\u0010\u001c\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\r\"\u0004\u0008\u001e\u0010\u000fR\u001a\u0010\u001f\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010\r\"\u0004\u0008!\u0010\u000fR\u001a\u0010\"\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'R\u001a\u0010(\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008)\u0010%\"\u0004\u0008*\u0010\'R\u001a\u0010+\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008,\u0010%\"\u0004\u0008-\u0010\'R\u001a\u0010.\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008/\u0010%\"\u0004\u00080\u0010\'R\u001a\u00101\u001a\u00020#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00081\u0010%\"\u0004\u00082\u0010\'R\u001a\u00103\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00084\u0010\r\"\u0004\u00085\u0010\u000fR\u0017\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u000b07\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00088\u00109R\u001a\u0010:\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008;\u0010\r\"\u0004\u0008<\u0010\u000fR\"\u0010?\u001a\u0004\u0018\u00010>2\u0008\u0010=\u001a\u0004\u0018\u00010>@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008@\u0010AR(\u0010B\u001a\u0010\u0012\u0004\u0012\u00020#\u0012\u0004\u0012\u00020D\u0018\u00010CX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008E\u0010F\"\u0004\u0008G\u0010HR\u0010\u0010I\u001a\u0004\u0018\u00010JX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010M\u001a\u0004\u0018\u00010NX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020PX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010Q\u001a\u0004\u0018\u00010RX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020TX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020VX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010`\u001a\u00020aX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010bR\u000e\u0010p\u001a\u00020#X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010q\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010x\u001a\u00020yX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0091\u0001"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/AutoPlay;",
        "",
        "<init>",
        "()V",
        "ii",
        "",
        "getIi",
        "()I",
        "setIi",
        "(I)V",
        "strCurrentInfo",
        "",
        "getStrCurrentInfo",
        "()Ljava/lang/String;",
        "setStrCurrentInfo",
        "(Ljava/lang/String;)V",
        "strCurrentFen",
        "getStrCurrentFen",
        "setStrCurrentFen",
        "strCurrentMoves",
        "getStrCurrentMoves",
        "setStrCurrentMoves",
        "strCureentTips",
        "getStrCureentTips",
        "setStrCureentTips",
        "strCureentBest",
        "getStrCureentBest",
        "setStrCureentBest",
        "strCureentPonder",
        "getStrCureentPonder",
        "setStrCureentPonder",
        "strAllMoves",
        "getStrAllMoves",
        "setStrAllMoves",
        "gManual",
        "",
        "getGManual",
        "()Z",
        "setGManual",
        "(Z)V",
        "gStopReq",
        "getGStopReq",
        "setGStopReq",
        "gFresh",
        "getGFresh",
        "setGFresh",
        "gChange",
        "getGChange",
        "setGChange",
        "isRunning",
        "setRunning",
        "statusMsg",
        "getStatusMsg",
        "setStatusMsg",
        "strPGNMoves",
        "",
        "getStrPGNMoves",
        "()Ljava/util/List;",
        "strStartFen",
        "getStrStartFen",
        "setStrStartFen",
        "value",
        "Lcom/feisha/chesshelper/vision/Recognizer;",
        "recognizer",
        "getRecognizer",
        "()Lcom/feisha/chesshelper/vision/Recognizer;",
        "onStateChanged",
        "Lkotlin/Function1;",
        "",
        "getOnStateChanged",
        "()Lkotlin/jvm/functions/Function1;",
        "setOnStateChanged",
        "(Lkotlin/jvm/functions/Function1;)V",
        "panel",
        "Lcom/feisha/chesshelper/core/FloatPanel;",
        "syncBoardButton",
        "on",
        "playThread",
        "Ljava/lang/Thread;",
        "main",
        "Landroid/os/Handler;",
        "infoTick",
        "Ljava/lang/Runnable;",
        "gt",
        "",
        "screenSource",
        "Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;",
        "initRecognizer",
        "reloadTemplates",
        "start",
        "stop",
        "notifyState",
        "running",
        "togglePlay",
        "startPlay",
        "stopPlay",
        "panelCallbacks",
        "com/feisha/chesshelper/core/AutoPlay$panelCallbacks$1",
        "Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;",
        "fmtTime",
        "v",
        "",
        "timeIndex",
        "startInfoTicker",
        "stopInfoTicker",
        "refreshInfo",
        "dynamicText",
        "calibrate",
        "mainAuto",
        "manual",
        "fenPlausible",
        "fen",
        "USE_LOCAL_PROFILES",
        "cloudFallbackToLocal",
        "ensureProfile",
        "selfCheck",
        "handleOcr",
        "items",
        "",
        "Lcom/feisha/chesshelper/core/OcrKit$Item;",
        "lastStuckLoopAt",
        "",
        "loopOnStuck",
        "failStreak",
        "mainAutoSingle",
        "waitMove",
        "Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;",
        "startFen",
        "againFen",
        "againMove",
        "waitMove2",
        "bestFromLocalEngine",
        "bestmove",
        "chessMove",
        "best",
        "exchange",
        "copyFen",
        "savePgn",
        "deviceId",
        "ensureRunning",
        "sleep",
        "ms",
        "StopSignal",
        "SoftStop",
        "WaitResult",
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
.field public static final INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

.field private static final USE_LOCAL_PROFILES:Z

.field private static volatile cloudFallbackToLocal:Z

.field private static volatile gChange:Z

.field private static volatile gFresh:Z

.field private static volatile gManual:Z

.field private static volatile gStopReq:Z

.field private static final gt:[D

.field private static volatile ii:I

.field private static infoTick:Ljava/lang/Runnable;

.field private static volatile isRunning:Z

.field private static lastStuckLoopAt:J

.field private static final main:Landroid/os/Handler;

.field private static volatile onStateChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static panel:Lcom/feisha/chesshelper/core/FloatPanel;

.field private static final panelCallbacks:Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;

.field private static playThread:Ljava/lang/Thread;

.field private static recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

.field private static final screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

.field private static volatile statusMsg:Ljava/lang/String;

.field private static volatile strAllMoves:Ljava/lang/String;

.field private static volatile strCureentBest:Ljava/lang/String;

.field private static volatile strCureentPonder:Ljava/lang/String;

.field private static volatile strCureentTips:Ljava/lang/String;

.field private static volatile strCurrentFen:Ljava/lang/String;

.field private static volatile strCurrentInfo:Ljava/lang/String;

.field private static volatile strCurrentMoves:Ljava/lang/String;

.field private static final strPGNMoves:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static strStartFen:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$7CP3PPISC-IY9lLdtm1cbfsYSKc(Lkotlin/jvm/functions/Function1;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/feisha/chesshelper/core/AutoPlay;->notifyState$lambda$0$0(Lkotlin/jvm/functions/Function1;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$8h8yopyP0I7a8-v4ytVx0tjDIyk()V
    .locals 0

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->calibrate$lambda$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$RgTwAbiznSM_701eXxOgCWmiqxY()Landroid/graphics/Bitmap;
    .locals 1

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource$lambda$0()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$T4sZo4kEHGdKG27wX7B89l7HJzw(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->initRecognizer$lambda$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YsGnKsCayMk_uN31l0TEu7LdJho()V
    .locals 0

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->startPlay$lambda$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$lvKpEiRQfwPM4209GLPud1srHj0()V
    .locals 0

    invoke-static {}, Lcom/feisha/chesshelper/core/AutoPlay;->start$lambda$1()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 43
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 46
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 49
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    .line 53
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    .line 57
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 60
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 79
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    .line 82
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    .line 97
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->main:Landroid/os/Handler;

    const/16 v0, 0x14

    .line 102
    new-array v0, v0, [D

    fill-array-data v0, :array_0

    .line 100
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->gt:[D

    .line 105
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

    .line 256
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panelCallbacks:Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;

    const/4 v0, 0x1

    .line 534
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->USE_LOCAL_PROFILES:Z

    return-void

    :array_0
    .array-data 8
        0x3fb999999999999aL    # 0.1
        0x3fc999999999999aL    # 0.2
        0x3fd3333333333333L    # 0.3
        0x3fd999999999999aL    # 0.4
        0x3fe0000000000000L    # 0.5
        0x3fe999999999999aL    # 0.8
        0x3ff0000000000000L    # 1.0
        0x3ff8000000000000L    # 1.5
        0x4000000000000000L    # 2.0
        0x4004000000000000L    # 2.5
        0x4008000000000000L    # 3.0
        0x400c000000000000L    # 3.5
        0x4010000000000000L    # 4.0
        0x4014000000000000L    # 5.0
        0x4020000000000000L    # 8.0
        0x4024000000000000L    # 10.0
        0x402e000000000000L    # 15.0
        0x4034000000000000L    # 20.0
        0x4039000000000000L    # 25.0
        0x403e000000000000L    # 30.0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$fmtTime(Lcom/feisha/chesshelper/core/AutoPlay;D)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/feisha/chesshelper/core/AutoPlay;->fmtTime(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getGt$p()[D
    .locals 1

    .line 27
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->gt:[D

    return-object v0
.end method

.method public static final synthetic access$getMain$p()Landroid/os/Handler;
    .locals 1

    .line 27
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->main:Landroid/os/Handler;

    return-object v0
.end method

.method public static final synthetic access$getPanel$p()Lcom/feisha/chesshelper/core/FloatPanel;
    .locals 1

    .line 27
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    return-object v0
.end method

.method public static final synthetic access$getPlayThread$p()Ljava/lang/Thread;
    .locals 1

    .line 27
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    return-object v0
.end method

.method public static final synthetic access$refreshInfo(Lcom/feisha/chesshelper/core/AutoPlay;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->refreshInfo()V

    return-void
.end method

.method public static final synthetic access$timeIndex(Lcom/feisha/chesshelper/core/AutoPlay;)I
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->timeIndex()I

    move-result p0

    return p0
.end method

.method private final bestFromLocalEngine(ZLjava/lang/String;)Ljava/lang/String;
    .locals 15

    .line 1203
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-string v1, "position fen "

    const-string v2, "\n"

    if-nez v0, :cond_0

    .line 1204
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    goto :goto_0

    .line 1206
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " moves "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    :goto_0
    if-eqz p1, :cond_1

    .line 1209
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    sget-boolean v1, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-static {v0, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveList(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    .line 1210
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v5, ""

    const/4 v6, 0x0

    move-object/from16 v4, p2

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x4

    const/4 v14, 0x0

    const-string v10, "  "

    const-string v11, " "

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1211
    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getGoCMD()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " searchmoves "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    goto :goto_1

    .line 1213
    :cond_1
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Cfg;->getGoCMD()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 1215
    :goto_1
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lcom/feisha/chesshelper/core/EngineMgr;->best$default(Lcom/feisha/chesshelper/core/EngineMgr;JILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static final calibrate$lambda$0()V
    .locals 6

    .line 433
    const-string v0, "\u914d\u51c6\u5f02\u5e38: "

    sget-object v1, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 435
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u622a\u56fe\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u622a\u5c4f\u6743\u9650"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void

    .line 439
    :cond_0
    :try_start_0
    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v3, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/feisha/chesshelper/vision/Calibrator;->calibrate(Landroid/graphics/Bitmap;Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 444
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_1

    :catchall_0
    move-exception v2

    .line 441
    :try_start_1
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    if-nez v5, :cond_1

    .line 447
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u914d\u51c6\u5f02\u5e38"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void

    .line 450
    :cond_1
    iget-object v0, v5, Lcom/feisha/chesshelper/vision/Calibrator$Result;->message:Ljava/lang/String;

    const-string v1, "message"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 451
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    iget-object v2, v5, Lcom/feisha/chesshelper/vision/Calibrator$Result;->message:Ljava/lang/String;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 453
    :cond_2
    iget-boolean v0, v5, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok:Z

    if-eqz v0, :cond_4

    .line 454
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->save(Landroid/content/Context;)Z

    .line 455
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->load(Landroid/content/Context;)Z

    .line 457
    invoke-static {}, Lcom/feisha/chesshelper/vision/Calibrator;->currentGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object v0

    .line 458
    sget-object v1, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v0}, Lcom/feisha/chesshelper/core/Profiles;->find(Landroid/content/Context;Lcom/feisha/chesshelper/vision/Calibrator$Geo;)Lcom/feisha/chesshelper/core/Profiles$Profile;

    move-result-object v1

    .line 459
    sget-object v2, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    sget-object v3, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    sget-object v4, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v5, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Lcom/feisha/chesshelper/core/Profiles;->saveEx(Landroid/content/Context;Lcom/feisha/chesshelper/vision/Calibrator$Geo;Ljava/io/File;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/feisha/chesshelper/core/Profiles$Profile;

    if-nez v1, :cond_3

    .line 461
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v1, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Profiles;->count(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u914d\u51c6\u6210\u529f\uff0c\u5df2\u8bb0\u4f4f\u8be5\u68cb\u76d8\uff08\u5171 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u79cd\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    goto :goto_2

    .line 463
    :cond_3
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u914d\u51c6\u6210\u529f\uff0c\u5df2\u66f4\u65b0\u6863\u6848\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 465
    :goto_2
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->reloadTemplates()V

    :cond_4
    return-void

    :catchall_1
    move-exception v0

    .line 444
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    throw v0
.end method

.method private final chessMove(Ljava/lang/String;Z)V
    .locals 8

    .line 1219
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez v0, :cond_6

    .line 1220
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 1221
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    goto/16 :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 1224
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x61

    const/4 v1, 0x1

    .line 1225
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    const/16 v2, 0x9

    rsub-int/lit8 v1, v1, 0x9

    const/4 v3, 0x2

    .line 1226
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x61

    const/4 v4, 0x3

    .line 1227
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    rsub-int/lit8 p1, p1, 0x9

    if-ltz v0, :cond_5

    if-ge v0, v2, :cond_5

    if-ltz v3, :cond_5

    if-ge v3, v2, :cond_5

    if-ltz v1, :cond_5

    const/16 v2, 0xa

    if-ge v1, v2, :cond_5

    if-ltz p1, :cond_5

    if-ge p1, v2, :cond_5

    if-eqz p2, :cond_2

    rsub-int/lit8 v0, v0, 0x8

    rsub-int/lit8 v1, v1, 0x9

    rsub-int/lit8 v3, v3, 0x8

    rsub-int/lit8 p1, p1, 0x9

    .line 1240
    :cond_2
    sget-object p2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p2}, Lcom/feisha/chesshelper/core/Cfg;->getSpeed()Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object p2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p2}, Lcom/feisha/chesshelper/core/Cfg;->getTapGap()I

    move-result p2

    goto :goto_0

    :cond_3
    sget-object p2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p2}, Lcom/feisha/chesshelper/core/Cfg;->getTapGap()I

    move-result p2

    add-int/lit16 p2, p2, 0x96

    :goto_0
    int-to-long v4, p2

    .line 1241
    sget-object p2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p2}, Lcom/feisha/chesshelper/core/Cfg;->getTapDur()I

    move-result p2

    int-to-long v6, p2

    .line 1242
    sget-object p2, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-static {v0}, Lcom/feisha/chesshelper/vision/BoardState;->cellX(I)I

    move-result v0

    invoke-static {v1}, Lcom/feisha/chesshelper/vision/BoardState;->cellY(I)I

    move-result v1

    invoke-virtual {p2, v0, v1, v6, v7}, Lcom/feisha/chesshelper/core/Tap;->pressSync(IIJ)Z

    .line 1243
    invoke-direct {p0, v4, v5}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    .line 1244
    sget-boolean p2, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    if-nez p2, :cond_5

    sget-boolean p2, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-eqz p2, :cond_4

    goto :goto_1

    .line 1245
    :cond_4
    sget-object p2, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-static {v3}, Lcom/feisha/chesshelper/vision/BoardState;->cellX(I)I

    move-result v0

    invoke-static {p1}, Lcom/feisha/chesshelper/vision/BoardState;->cellY(I)I

    move-result p1

    invoke-virtual {p2, v0, p1, v6, v7}, Lcom/feisha/chesshelper/core/Tap;->pressSync(IIJ)Z

    .line 1246
    sget-object p1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/Cfg;->getSpeed()Z

    move-result p1

    if-nez p1, :cond_5

    const-wide/16 p1, 0x96

    invoke-direct {p0, p1, p2}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    :cond_5
    :goto_1
    return-void

    .line 1219
    :cond_6
    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {p1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw p1
.end method

.method private final dynamicText()Ljava/lang/String;
    .locals 27

    .line 374
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    const-string v1, "."

    if-eqz v0, :cond_0

    sget v0, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u7740\u6cd5\u63a8\u8350\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget v0, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 377
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 378
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "info "

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static {v2, v3, v8, v9, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v11, 0x1

    .line 379
    new-array v3, v11, [Ljava/lang/String;

    const-string v12, " "

    aput-object v12, v3, v8

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 383
    const-string v3, "time "

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v3

    const-wide v14, 0x408f400000000000L    # 1000.0

    .line 384
    const-string v4, "substring(...)"

    const-string v16, ""

    if-ltz v3, :cond_2

    add-int/lit8 v3, v3, 0x5

    .line 385
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v3

    check-cast v17, Ljava/lang/CharSequence;

    new-array v3, v11, [Ljava/lang/String;

    aput-object v12, v3, v8

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v17 .. v22}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_1

    move-object/from16 v3, v16

    .line 387
    :cond_1
    :try_start_0
    sget-object v5, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%.2f"

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v17

    div-double v17, v17, v14

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "format(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "s"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_2
    move-object/from16 v3, v16

    :goto_1
    const/4 v6, 0x6

    const/4 v7, 0x0

    move-object v5, v3

    .line 392
    const-string v3, "nps "

    move-object/from16 v17, v4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    move-wide/from16 v19, v14

    move-object/from16 v15, v17

    move-object/from16 v14, v18

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v3

    if-ltz v3, :cond_5

    add-int/lit8 v3, v3, 0x4

    .line 394
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v21, v3

    check-cast v21, Ljava/lang/CharSequence;

    new-array v3, v11, [Ljava/lang/String;

    aput-object v12, v3, v8

    const/16 v25, 0x6

    const/16 v26, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v21 .. v26}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_3

    move-object/from16 v3, v16

    .line 395
    :cond_3
    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_5

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    cmp-long v5, v3, v5

    if-ltz v5, :cond_4

    long-to-double v3, v3

    div-double v3, v3, v19

    .line 396
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "k"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    :goto_2
    if-nez v3, :cond_6

    :cond_5
    move-object/from16 v3, v16

    :cond_6
    const/4 v6, 0x6

    const/4 v7, 0x0

    move-object v4, v3

    .line 399
    const-string v3, "wdl "

    move-object v5, v4

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    move-object/from16 v10, v17

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_7

    add-int/lit8 v2, v2, 0x4

    .line 401
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v2

    check-cast v19, Ljava/lang/CharSequence;

    new-array v2, v11, [Ljava/lang/String;

    aput-object v12, v2, v8

    const/16 v23, 0x6

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v20, v2

    invoke-static/range {v19 .. v24}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 402
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_7

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "|"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_7
    move-object/from16 v2, v16

    :goto_3
    const/16 v3, 0x8

    .line 404
    invoke-static {v13, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v4, 0x9

    .line 405
    invoke-static {v13, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_8

    move-object/from16 v4, v16

    .line 406
    :cond_8
    invoke-static {v13, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_9

    move-object/from16 v5, v16

    .line 407
    :cond_9
    const-string v6, "cp"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "("

    if-eqz v6, :cond_a

    .line 408
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    goto/16 :goto_6

    .line 409
    :cond_a
    const-string v6, "mate"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 410
    invoke-static {v4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_4

    :cond_b
    move v3, v8

    .line 411
    :goto_4
    const-string v4, ") "

    if-gez v3, :cond_c

    neg-int v3, v3

    .line 412
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "\u88ab\u7edd\u6740"

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 414
    :cond_c
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "\u7edd\u6740"

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_5
    move-object/from16 v16, v2

    goto :goto_6

    .line 418
    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    :cond_e
    :goto_6
    move-object/from16 v2, v16

    .line 423
    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v3

    if-eqz v3, :cond_f

    const-string v3, "\u4e91\u7740"

    const/4 v4, 0x0

    invoke-static {v1, v3, v8, v9, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string v3, "\u4e91\u5f15\u64ce"

    invoke-static {v1, v3, v8, v9, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 424
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u4e91\u5f15\u64ce "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 426
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final ensureRunning()V
    .locals 1

    .line 1332
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez v0, :cond_2

    .line 1333
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1334
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$StopSignal;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$StopSignal;-><init>()V

    :goto_0
    check-cast v0, Ljava/lang/Throwable;

    throw v0

    :cond_1
    return-void

    .line 1332
    :cond_2
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw v0
.end method

.method private final fenPlausible(Ljava/lang/String;)Z
    .locals 9

    .line 515
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x20

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 516
    invoke-static {p1, v0, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 517
    invoke-static {p1}, Lcom/feisha/chesshelper/chess/ChessUtil;->piecesCnt(Ljava/lang/String;)I

    move-result p1

    const/4 v5, 0x4

    if-lt p1, v5, :cond_a

    if-le p1, v0, :cond_1

    goto/16 :goto_2

    .line 519
    :cond_1
    check-cast v4, Ljava/lang/CharSequence;

    const/16 p1, 0x6b

    invoke-static {v4, p1, v1, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 v0, 0x4b

    invoke-static {v4, v0, v1, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_2

    :cond_2
    const/4 v0, 0x7

    .line 520
    new-array v0, v0, [Lkotlin/Pair;

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    aput-object p1, v0, v1

    const/16 p1, 0x61

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    aput-object p1, v0, v2

    const/16 p1, 0x62

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    aput-object p1, v0, v3

    const/16 p1, 0x6e

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v6, 0x3

    aput-object p1, v0, v6

    const/16 p1, 0x72

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    aput-object p1, v0, v5

    const/16 p1, 0x63

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v3, 0x5

    aput-object p1, v0, v3

    const/16 p1, 0x70

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v3, 0x6

    aput-object p1, v0, v3

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    .line 521
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Character;

    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move v5, v1

    move v6, v5

    .line 1355
    :goto_0
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ge v5, v7, :cond_5

    invoke-interface {v4, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    if-ne v7, v3, :cond_4

    add-int/lit8 v6, v6, 0x1

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    if-le v6, v0, :cond_6

    return v1

    :cond_6
    move v5, v1

    move v6, v5

    .line 1358
    :goto_1
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ge v5, v7, :cond_8

    invoke-interface {v4, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 523
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v8

    if-ne v7, v8, :cond_7

    add-int/lit8 v6, v6, 0x1

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_8
    if-le v6, v0, :cond_3

    return v1

    :cond_9
    return v2

    :cond_a
    :goto_2
    return v1
.end method

.method private final fmtTime(D)Ljava/lang/String;
    .locals 3

    double-to-int v0, p1

    int-to-double v1, v0

    cmpg-double v1, p1, v1

    if-nez v1, :cond_0

    .line 320
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final handleOcr(Ljava/util/List;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/core/OcrKit$Item;",
            ">;)Z"
        }
    .end annotation

    .line 715
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/feisha/chesshelper/core/OcrKit$Item;

    .line 716
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v5, "\u770b\u89c6\u9891"

    const/4 v6, 0x0

    invoke-static {v1, v5, v4, v2, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 717
    sget-object p1, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/Tap;->back()Z

    .line 718
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v0, "\u8df3\u8fc7\u770b\u89c6\u9891"

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return v3

    :cond_1
    const/4 v0, 0x4

    .line 722
    new-array v1, v0, [Ljava/lang/String;

    const-string v5, "\u5207\u6362\u5bf9\u624b"

    aput-object v5, v1, v4

    const-string v5, "\u7ee7\u7eed"

    aput-object v5, v1, v3

    const-string v5, "\u518d\u6765\u4e00\u5c40"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "10\u5206\u949f"

    aput-object v5, v1, v2

    move v2, v4

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v5, v1, v2

    .line 723
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/feisha/chesshelper/core/OcrKit$Item;

    .line 724
    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 725
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getCx()I

    move-result v0

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getCy()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\uff1a("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 726
    sget-object p1, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getCx()I

    move-result v0

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/OcrKit$Item;->getCy()I

    move-result v1

    const-wide/16 v4, 0x32

    invoke-virtual {p1, v0, v1, v4, v5}, Lcom/feisha/chesshelper/core/Tap;->pressSync(IIJ)Z

    return v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v4
.end method

.method private static final initRecognizer$lambda$0(Ljava/lang/String;)V
    .locals 1

    .line 113
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method private final loopOnStuck(I)V
    .locals 6

    .line 746
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getLoop()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    goto :goto_0

    .line 748
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 749
    sget-wide v2, Lcom/feisha/chesshelper/core/AutoPlay;->lastStuckLoopAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    goto :goto_0

    .line 750
    :cond_2
    sput-wide v0, Lcom/feisha/chesshelper/core/AutoPlay;->lastStuckLoopAt:J

    .line 752
    :try_start_0
    sget-object p1, Lcom/feisha/chesshelper/core/LoopRules;->INSTANCE:Lcom/feisha/chesshelper/core/LoopRules;

    sget-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/LoopRules;->handleOnce(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 753
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v0, "\u8bc6\u522b\u5361\u4f4f \u2192 \u7eed\u76d8\u5904\u7406\u4e86\u5f39\u7a97"

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 756
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7eed\u76d8\u5904\u7406\u5f02\u5e38: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method private final mainAuto(Z)V
    .locals 12

    .line 473
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->selfCheck()V

    .line 474
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getLoop()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 476
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureRunning()V

    .line 477
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/AutoPlay;->mainAutoSingle(Z)V

    .line 478
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getAutoSave()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 479
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->savePgn()V

    .line 480
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->setNewGame(Z)V

    .line 482
    :cond_1
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getGSuper()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 483
    sget-object v0, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/Cfg;->getGP1()I

    move-result v2

    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getGP2()I

    move-result v3

    const-wide/16 v4, 0x64

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/feisha/chesshelper/core/Tap;->press(IIJ)Z

    goto :goto_0

    .line 487
    :cond_2
    sget-object v0, Lcom/feisha/chesshelper/core/LoopRules;->INSTANCE:Lcom/feisha/chesshelper/core/LoopRules;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/LoopRules;->handleOnce(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 488
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    invoke-static {v0, v4, v5, v2, v3}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_0

    .line 489
    :cond_3
    sget-object v6, Lcom/feisha/chesshelper/core/OcrKit;->INSTANCE:Lcom/feisha/chesshelper/core/OcrKit;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v6 .. v11}, Lcom/feisha/chesshelper/core/OcrKit;->detect$default(Lcom/feisha/chesshelper/core/OcrKit;Landroid/graphics/Bitmap;JILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 490
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 491
    invoke-direct {p0, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->handleOcr(Ljava/util/List;)Z

    goto :goto_0

    .line 496
    :cond_4
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/AutoPlay;->mainAutoSingle(Z)V

    .line 497
    sget-object p1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/Cfg;->getAutoSave()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 498
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->savePgn()V

    .line 499
    sget-object p1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {p1, v1}, Lcom/feisha/chesshelper/core/Cfg;->setNewGame(Z)V

    :cond_5
    return-void
.end method

.method static synthetic mainAuto$default(Lcom/feisha/chesshelper/core/AutoPlay;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 472
    :cond_0
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/AutoPlay;->mainAuto(Z)V

    return-void
.end method

.method private final mainAutoSingle(Z)V
    .locals 29

    move-object/from16 v0, p0

    .line 761
    const-string v1, ""

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 762
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 763
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    .line 764
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 765
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    .line 766
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 768
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    if-nez v2, :cond_0

    goto/16 :goto_e

    :cond_0
    const/4 v3, 0x0

    move v4, v3

    .line 775
    :goto_0
    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureRunning()V

    .line 776
    sget-object v5, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static {v5, v6, v7, v8, v9}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v5

    const-wide/16 v6, 0x12c

    if-nez v5, :cond_1

    .line 778
    const-string v5, "\u622a\u56fe\u5931\u8d25"

    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 779
    sget-object v5, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v8, "\u2460 \u622a\u56fe\u5931\u8d25\uff08ScreenCap \u672a\u5c31\u7eea\u6216\u53d6\u5e27\u8d85\u65f6\uff09"

    invoke-virtual {v5, v8}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    .line 781
    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->loopOnStuck(I)V

    .line 782
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto :goto_0

    .line 785
    :cond_1
    sget-object v10, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u2460 \u622a\u56fe "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "x"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 786
    sget-object v10, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v11, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v11}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v11

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lcom/feisha/chesshelper/core/Cfg;->hasCalibration(Landroid/content/Context;)Z

    move-result v10

    invoke-virtual {v2, v5, v10}, Lcom/feisha/chesshelper/vision/Recognizer;->isExchange(Landroid/graphics/Bitmap;Z)Ljava/lang/Boolean;

    move-result-object v10

    .line 787
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 788
    sget-object v5, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    if-nez v10, :cond_2

    const-string v11, "\u672a\u77e5(\u672a\u68c0\u6d4b\u5230\u68cb\u76d8)"

    goto :goto_1

    :cond_2
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v11, "\u9ed1"

    goto :goto_1

    :cond_3
    const-string v11, "\u7ea2"

    :goto_1
    const-string v12, "\u2461 \u6211\u65b9\u6267"

    invoke-virtual {v12, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 789
    const-string v5, "xxxx"

    if-nez v10, :cond_4

    .line 790
    sput-boolean v3, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    .line 791
    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->setExchange(Z)V

    .line 792
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 793
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 794
    const-string v5, "\u672a\u8bc6\u522b\u5230\u68cb\u76d8\uff08\u6d6e\u7a97\u662f\u5426\u6321\u4f4f\u68cb\u76d8\uff1f\uff09"

    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    add-int/lit8 v4, v4, 0x1

    .line 796
    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->loopOnStuck(I)V

    .line 797
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto/16 :goto_0

    .line 800
    :cond_4
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    sput-boolean v11, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    .line 801
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    invoke-static {v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->setExchange(Z)V

    .line 803
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

    invoke-virtual {v2, v10}, Lcom/feisha/chesshelper/vision/Recognizer;->stillFen(Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "stillFen(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 804
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    const-wide/16 v11, 0xc8

    if-nez v10, :cond_5

    .line 805
    const-string v5, "\u68cb\u76d8\u4e0d\u9759\u6b62\u6216\u8bc6\u522b\u5931\u8d25"

    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 806
    sget-object v5, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v6, "\u2462 \u9759\u6b62\u5e27\u8bc6\u522b\u4e3a\u7a7a\uff0c\u7a0d\u540e\u91cd\u8bd5"

    invoke-virtual {v5, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    .line 808
    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->loopOnStuck(I)V

    .line 809
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto/16 :goto_0

    .line 812
    :cond_5
    sget-object v10, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v13, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u2462 \u5c40\u9762\uff1a"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 813
    sget-boolean v10, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez v10, :cond_39

    .line 816
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    const-string v13, " w"

    const/4 v14, 0x2

    invoke-static {v10, v13, v3, v14, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 817
    sput-boolean v3, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    .line 818
    invoke-static {v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->setExchange(Z)V

    goto :goto_2

    .line 821
    :cond_6
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    const-string v13, " b"

    invoke-static {v10, v13, v3, v14, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_38

    .line 822
    sput-boolean v8, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    .line 823
    invoke-static {v8}, Lcom/feisha/chesshelper/chess/ChessUtil;->setExchange(Z)V

    .line 832
    :goto_2
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->piecesCnt(Ljava/lang/String;)I

    move-result v10

    const/4 v13, 0x3

    if-le v13, v10, :cond_7

    .line 833
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 834
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 835
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    :goto_3
    move-object/from16 v23, v1

    move/from16 v17, v3

    goto/16 :goto_23

    .line 839
    :cond_7
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->isFixing(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->isStartFen(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_8

    .line 840
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 841
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 842
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto :goto_3

    .line 847
    :cond_8
    sget-boolean v10, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    const-string v15, "moveToChinese(...)"

    if-eqz v10, :cond_c

    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->isStartFen(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 848
    sget-object v10, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 849
    sget-object v13, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    if-eqz p1, :cond_9

    invoke-direct {v0, v13}, Lcom/feisha/chesshelper/core/AutoPlay;->waitMove2(Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    move-result-object v13

    goto :goto_4

    :cond_9
    invoke-direct {v0, v13, v1, v1}, Lcom/feisha/chesshelper/core/AutoPlay;->waitMove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    move-result-object v13

    .line 850
    :goto_4
    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_b

    .line 851
    :goto_5
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 852
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 853
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto :goto_3

    .line 856
    :cond_b
    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 857
    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 864
    :cond_c
    sput v3, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    .line 865
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 866
    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2, v8}, Lcom/feisha/chesshelper/core/Cfg;->setNewGame(Z)V

    .line 867
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 868
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    .line 869
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u2463 \u5f00\u5c40\uff1a"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 872
    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v2

    if-nez v2, :cond_d

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/EngineMgr;->getAlive()Z

    move-result v2

    if-nez v2, :cond_d

    .line 873
    const-string v2, "\u5f15\u64ce\u672a\u5c31\u7eea\uff0c\u6b63\u5728\u542f\u52a8\u2026"

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 874
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v4, "\u5f15\u64ce\u672a\u5c31\u7eea\uff0c\u5c1d\u8bd5\u542f\u52a8"

    invoke-virtual {v2, v4}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 875
    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v4, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v2, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 876
    const-string v1, "\u5f15\u64ce\u542f\u52a8\u5931\u8d25\uff08\u5230\u300c\u5f15\u64ce\u300d\u9875\u70b9 UCI \u770b\u8be6\u60c5\uff09"

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 877
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u5f15\u64ce\u542f\u52a8\u5931\u8d25\uff0c\u4e2d\u6b62\u672c\u8f6e"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    .line 881
    :cond_d
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 883
    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    const-string v4, "ucinewgame\n"

    invoke-virtual {v2, v4}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 884
    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/EngineMgr;->ready()Z

    .line 888
    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/Cfg;->getCloudUse()Z

    move-result v2

    .line 894
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    move-object v4, v1

    move v12, v3

    move v13, v12

    .line 899
    :goto_6
    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureRunning()V

    .line 903
    sget-object v16, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual/range {v16 .. v16}, Lcom/feisha/chesshelper/core/Cfg;->getLoop()Z

    move-result v16

    if-eqz v16, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sub-long v16, v16, v10

    const-wide/16 v18, 0xfa0

    cmp-long v16, v16, v18

    if-lez v16, :cond_f

    .line 904
    sget-object v10, Lcom/feisha/chesshelper/core/LoopRules;->INSTANCE:Lcom/feisha/chesshelper/core/LoopRules;

    sget-object v11, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v11}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v11

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lcom/feisha/chesshelper/core/LoopRules;->handleOnce(Landroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_e

    .line 905
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u7eed\u76d8\u547d\u4e2d\uff08\u5c40\u9762\u957f\u65f6\u95f4\u4e0d\u53d8\uff09\uff0c\u7ed3\u675f\u672c\u5c40\u91cd\u65b0\u540c\u6b65"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    .line 909
    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 915
    :cond_f
    sget-object v16, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual/range {v16 .. v16}, Lcom/feisha/chesshelper/core/Cfg;->getBookUse()Z

    move-result v16

    if-eqz v16, :cond_11

    move/from16 v16, v8

    sget v8, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    sget-object v17, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual/range {v17 .. v17}, Lcom/feisha/chesshelper/core/Cfg;->getBookStep()I

    move-result v6

    if-ge v8, v6, :cond_12

    .line 916
    sget-object v6, Lcom/feisha/chesshelper/core/OpeningBook;->INSTANCE:Lcom/feisha/chesshelper/core/OpeningBook;

    .line 917
    sget-object v7, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 918
    sget v8, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    if-nez v8, :cond_10

    sget-object v8, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v8}, Lcom/feisha/chesshelper/chess/ChessUtil;->piecesCnt(Ljava/lang/String;)I

    move-result v8

    const/16 v3, 0x1c

    if-lt v8, v3, :cond_10

    const/4 v3, 0x5

    goto :goto_7

    :cond_10
    const/4 v3, 0x0

    .line 916
    :goto_7
    invoke-virtual {v6, v7, v3}, Lcom/feisha/chesshelper/core/OpeningBook;->getBest(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_12

    .line 922
    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    .line 923
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 924
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v4, v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u5f00\u5c40\u5e93\uff1a"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 925
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move-object v4, v3

    move/from16 v3, v16

    goto :goto_8

    :cond_11
    move/from16 v16, v8

    :cond_12
    const/4 v3, 0x0

    :goto_8
    if-nez v3, :cond_14

    if-eqz v2, :cond_14

    .line 931
    sget v6, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    sget-object v7, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/core/Cfg;->getCloudStep()I

    move-result v7

    if-ge v6, v7, :cond_14

    .line 932
    sget-object v3, Lcom/feisha/chesshelper/core/CloudBook;->INSTANCE:Lcom/feisha/chesshelper/core/CloudBook;

    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcom/feisha/chesshelper/core/CloudBook;->query(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 933
    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_13

    .line 935
    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    .line 936
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 937
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v4, v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u4e91\u7740\uff1a"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 938
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move-object v4, v3

    goto/16 :goto_12

    .line 941
    :cond_13
    const-string v2, "\u4e91\u5e93\u5df2\u65ad\u5f00"

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 942
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v3, "\u4e91\u5e93\u65e0\u7ed3\u679c\uff0c\u672c\u5c40\u6539\u7528\u5f15\u64ce"

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move/from16 v8, v16

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v6, 0x12c

    goto/16 :goto_6

    :cond_14
    if-nez v3, :cond_24

    .line 946
    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v3

    if-eqz v3, :cond_16

    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    if-nez v3, :cond_16

    .line 948
    sget-object v20, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    sget-object v21, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getGoCMD()Ljava/lang/String;

    move-result-object v22

    const/16 v25, 0x4

    const/16 v26, 0x0

    const-wide/16 v23, 0x0

    invoke-static/range {v20 .. v26}, Lcom/feisha/chesshelper/core/CloudEngine;->analyze$default(Lcom/feisha/chesshelper/core/CloudEngine;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_17

    .line 951
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v6, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/core/CloudEngine;->getLastError()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u4e91\u5f15\u64ce\u4e0d\u53ef\u7528\uff08"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff09\u2192 \u81ea\u52a8\u56de\u9000\u672c\u5730\u5f15\u64ce"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 952
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v6, "\u4e91\u5f15\u64ce\u8fde\u4e0d\u4e0a\uff0c\u5df2\u81ea\u52a8\u5207\u56de\u672c\u5730\u5f15\u64ce"

    invoke-virtual {v3, v6}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 953
    sput-boolean v16, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    .line 954
    sget-object v3, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/CloudEngine;->close()V

    .line 955
    sget-object v3, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/EngineMgr;->getAlive()Z

    move-result v3

    if-nez v3, :cond_15

    .line 956
    sget-object v3, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v6, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v3, v6}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    const-wide/16 v6, 0x320

    .line 957
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    .line 959
    :cond_15
    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->gChange:Z

    invoke-direct {v0, v3, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->bestFromLocalEngine(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    .line 964
    :cond_16
    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->gChange:Z

    invoke-direct {v0, v3, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->bestFromLocalEngine(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 966
    :cond_17
    :goto_9
    move-object/from16 v20, v3

    check-cast v20, Ljava/lang/CharSequence;

    if-eqz v20, :cond_20

    invoke-interface/range {v20 .. v20}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_18

    goto/16 :goto_f

    .line 982
    :cond_18
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v6, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v6

    if-eqz v6, :cond_19

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u4e91\u5f15\u64ce\uff1a"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_a

    :cond_19
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u5f15\u64ce\uff1a"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_a
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 983
    sget-object v4, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v4

    if-eqz v4, :cond_1a

    sget-boolean v4, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    if-nez v4, :cond_1a

    sget-object v4, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/core/CloudEngine;->getLastInfo()Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_1a
    sget-object v4, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/core/EngineMgr;->getLastInfo()Ljava/lang/String;

    move-result-object v4

    :goto_b
    sput-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 984
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const-string v6, "substring(...)"

    const/16 v7, 0xd

    if-lt v4, v7, :cond_1b

    const/16 v4, 0x9

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_c

    :cond_1b
    move-object v4, v1

    .line 985
    :goto_c
    sput-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    const/16 v24, 0x6

    const/16 v25, 0x0

    .line 987
    const-string v21, "ponder "

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v7

    move-object/from16 v8, v20

    if-ltz v7, :cond_1c

    .line 989
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v9, v7, 0xb

    if-lt v12, v9, :cond_1c

    add-int/lit8 v7, v7, 0x7

    invoke-virtual {v3, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_d

    :cond_1c
    move-object v3, v1

    .line 988
    :goto_d
    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 991
    const-string v3, "none"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v8, v3, v7, v14, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 992
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u8f93\u8d62\u5df2\u5b9a\u91cd\u542f"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 993
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 994
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 995
    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v1

    if-nez v1, :cond_1d

    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    :cond_1d
    :goto_e
    return-void

    .line 998
    :cond_1e
    const-string v3, "ponder"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v8, v3, v7, v14, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    .line 999
    sget-object v3, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v7, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v7

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v3, v7}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    :cond_1f
    const/4 v12, 0x0

    goto :goto_13

    :cond_20
    :goto_f
    move-object v6, v9

    .line 967
    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v3

    if-eqz v3, :cond_21

    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    if-nez v3, :cond_21

    const-string v3, "\u4e91\u5f15\u64ce\u65e0\u54cd\u5e94"

    goto :goto_10

    :cond_21
    const-string v3, "\u5f15\u64ce\u65e0\u54cd\u5e94"

    :goto_10
    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    add-int/lit8 v12, v12, 0x1

    .line 972
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u5f15\u64ce\u65e0\u54cd\u5e94\uff08\u7b2c "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u6b21\uff09"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 973
    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/Cfg;->getCloudEngine()Z

    move-result v3

    if-eqz v3, :cond_22

    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    if-nez v3, :cond_22

    sget-object v3, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/core/CloudEngine;->close()V

    goto :goto_11

    :cond_22
    sget-object v3, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v7, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v7}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v7

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v3, v7}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    :goto_11
    if-lt v12, v14, :cond_23

    .line 975
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u5f15\u64ce\u8fde\u7eed\u65e0\u54cd\u5e94\uff0c\u7ed3\u675f\u672c\u5c40\u4ea4\u7ed9\u7eed\u76d8\u5904\u7406"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    :cond_23
    const-wide/16 v7, 0x12c

    .line 978
    invoke-direct {v0, v7, v8}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    move-object v9, v6

    move-wide v6, v7

    move/from16 v8, v16

    const/4 v3, 0x0

    goto/16 :goto_6

    :cond_24
    :goto_12
    move-object v6, v9

    .line 1003
    :goto_13
    const-string v3, " \u6b21\u8ba4\u4e0d\u51fa\u5c40\u9762\uff0c\u7ed3\u675f\u672c\u5c40\u4ea4\u7ed9\u7eed\u76d8\u5904\u7406"

    const-string v7, "\u8fde\u7eed "

    const-string v9, " "

    if-eqz p1, :cond_31

    .line 1004
    sget-boolean v20, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez v20, :cond_30

    .line 1005
    sget v20, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    add-int/lit8 v20, v20, 0x1

    sput v20, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    .line 1006
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v6, v4}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    .line 1008
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1009
    sget-object v14, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-direct {v0, v14}, Lcom/feisha/chesshelper/core/AutoPlay;->waitMove2(Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    move-result-object v14

    .line 1010
    sget-boolean v22, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez v22, :cond_2f

    .line 1011
    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_25

    const/16 v17, 0x0

    .line 1012
    sput-boolean v17, Lcom/feisha/chesshelper/core/AutoPlay;->gFresh:Z

    move/from16 v8, v16

    const/4 v3, 0x0

    const-wide/16 v6, 0x12c

    :goto_14
    const/4 v9, 0x0

    :goto_15
    const/4 v14, 0x2

    goto/16 :goto_6

    .line 1015
    :cond_25
    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_26

    goto :goto_16

    :cond_26
    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_28

    .line 1016
    :goto_16
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 1017
    sput-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    add-int/lit8 v13, v13, 0x1

    .line 1021
    sget-object v6, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/core/Cfg;->getLoop()Z

    move-result v6

    if-eqz v6, :cond_27

    const/4 v6, 0x3

    if-lt v13, v6, :cond_27

    .line 1022
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    .line 1025
    :cond_27
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v6, "\u53cc\u65b9\u8d70\u8bc6\u522b\u5931\u8d25\uff0c\u7a0d\u540e\u91cd\u8bd5"

    invoke-virtual {v3, v6}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    const-wide/16 v7, 0x12c

    .line 1026
    invoke-direct {v0, v7, v8}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    move-wide v6, v7

    move/from16 v8, v16

    :goto_17
    const/4 v3, 0x0

    goto :goto_14

    .line 1030
    :cond_28
    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1031
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 1032
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "\u53cc\u65b9\u8d70\uff1a"

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 1034
    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Ljava/lang/CharSequence;

    move/from16 v3, v16

    new-array v10, v3, [Ljava/lang/String;

    const/4 v11, 0x0

    aput-object v9, v10, v11

    const/16 v27, 0x6

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v24, v10

    invoke-static/range {v23 .. v28}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1035
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_29

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    goto :goto_18

    :cond_29
    move-object v10, v1

    :goto_18
    check-cast v10, Ljava/lang/String;

    invoke-static {v6, v10}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1036
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v13

    if-lez v13, :cond_2a

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    goto :goto_19

    :cond_2a
    move-object v13, v1

    :goto_19
    check-cast v13, Ljava/lang/String;

    invoke-static {v6, v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->fenAddMove(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1037
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v13

    const/4 v11, 0x1

    if-ge v11, v13, :cond_2b

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    goto :goto_1a

    :cond_2b
    move-object v13, v1

    :goto_1a
    check-cast v13, Ljava/lang/String;

    invoke-static {v6, v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v23, v1

    .line 1038
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-ge v11, v1, :cond_2c

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1b

    :cond_2c
    move-object/from16 v1, v23

    :goto_1b
    check-cast v1, Ljava/lang/String;

    invoke-static {v6, v1}, Lcom/feisha/chesshelper/chess/ChessUtil;->fenAddMove(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1039
    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    .line 1040
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    move/from16 v24, v2

    const-string v2, "fen error: "

    invoke-direct {v11, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " != "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    goto :goto_1c

    :cond_2d
    move/from16 v24, v2

    .line 1043
    :goto_1c
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 1045
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_2e

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v1

    goto :goto_1d

    :cond_2e
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1d
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 1047
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1048
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v26, v5

    move-wide v10, v7

    const-wide/16 v7, 0x12c

    const/16 v16, 0x1

    goto/16 :goto_22

    .line 1010
    :cond_2f
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw v1

    .line 1004
    :cond_30
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw v1

    :cond_31
    move-object/from16 v23, v1

    move/from16 v24, v2

    .line 1050
    sget v1, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    .line 1052
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1053
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1056
    sget-boolean v6, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-direct {v0, v4, v6}, Lcom/feisha/chesshelper/core/AutoPlay;->chessMove(Ljava/lang/String;Z)V

    .line 1057
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-static {v6, v4}, Lcom/feisha/chesshelper/chess/ChessUtil;->fenAddMove(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "fenAddMove(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1058
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 1059
    sget-object v6, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v14, "\u6211\u8d70\uff1a"

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 1061
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_32

    move-object v6, v4

    goto :goto_1e

    :cond_32
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1e
    sput-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 1063
    invoke-static {v1, v4}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1064
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0xe

    invoke-static {v6, v8}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 1065
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1067
    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Cfg;->getTimeWait()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1068
    sget-object v1, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    sget-object v8, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v8}, Lcom/feisha/chesshelper/core/Cfg;->getMinT()I

    move-result v8

    sget-object v14, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/Cfg;->getMaxT()I

    move-result v14

    const/16 v16, 0x1

    add-int/lit8 v14, v14, 0x1

    sget-object v25, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual/range {v25 .. v25}, Lcom/feisha/chesshelper/core/Cfg;->getMinT()I

    move-result v25

    move-object/from16 v26, v5

    add-int/lit8 v5, v25, 0x1

    invoke-static {v14, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-virtual {v1, v8, v5}, Lkotlin/random/Random$Default;->nextInt(II)I

    move-result v1

    move-wide/from16 v27, v10

    int-to-long v10, v1

    invoke-direct {v0, v10, v11}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto :goto_1f

    :cond_33
    move-object/from16 v26, v5

    move-wide/from16 v27, v10

    const/16 v16, 0x1

    .line 1072
    :goto_1f
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1073
    sget-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    invoke-direct {v0, v5, v2, v4}, Lcom/feisha/chesshelper/core/AutoPlay;->waitMove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    move-result-object v2

    .line 1074
    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_34

    goto :goto_20

    :cond_34
    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_36

    .line 1075
    :goto_20
    sput-object v26, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 1076
    sput-object v26, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    add-int/lit8 v13, v13, 0x1

    .line 1078
    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Cfg;->getLoop()Z

    move-result v1

    const/4 v5, 0x3

    if-eqz v1, :cond_35

    if-lt v13, v5, :cond_35

    .line 1079
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void

    .line 1082
    :cond_35
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u7b49\u5bf9\u65b9\u8d70\u8bc6\u522b\u5931\u8d25\uff0c\u7a0d\u540e\u91cd\u8bd5"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    const-wide/16 v7, 0x12c

    .line 1083
    invoke-direct {v0, v7, v8}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    move-wide v6, v7

    move/from16 v8, v16

    move-object/from16 v1, v23

    move/from16 v2, v24

    move-object/from16 v5, v26

    move-wide/from16 v10, v27

    goto/16 :goto_17

    :cond_36
    const/4 v5, 0x3

    const-wide/16 v7, 0x12c

    .line 1087
    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getFen()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 1088
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 1089
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v5, "\u4ed6\u8d70\uff1a"

    invoke-direct {v14, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 1091
    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/feisha/chesshelper/chess/ChessUtil;->moveToChinese(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1092
    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xe

    invoke-static {v3, v5}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 1094
    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_37

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v2

    goto :goto_21

    :cond_37
    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;->getMove()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_21
    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 1096
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    move-wide v6, v7

    move/from16 v8, v16

    move-object/from16 v1, v23

    move/from16 v2, v24

    move-object/from16 v5, v26

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v13, 0x0

    goto/16 :goto_15

    :cond_38
    move-object/from16 v23, v1

    move/from16 v17, v3

    .line 827
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    :goto_23
    move/from16 v3, v17

    move-object/from16 v1, v23

    goto/16 :goto_0

    .line 813
    :cond_39
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw v1
.end method

.method static synthetic mainAutoSingle$default(Lcom/feisha/chesshelper/core/AutoPlay;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 760
    :cond_0
    invoke-direct {p0, p1}, Lcom/feisha/chesshelper/core/AutoPlay;->mainAutoSingle(Z)V

    return-void
.end method

.method private final notifyState(Z)V
    .locals 3

    .line 148
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->onStateChanged:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_0

    .line 149
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->main:Landroid/os/Handler;

    new-instance v2, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p1}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static final notifyState$lambda$0$0(Lkotlin/jvm/functions/Function1;Z)V
    .locals 0

    .line 149
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final refreshInfo()V
    .locals 7

    .line 350
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-nez v0, :cond_0

    return-void

    .line 351
    :cond_0
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    const-string v2, "xxxx"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 352
    const-string v1, ""

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 353
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 354
    sput-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    .line 355
    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    .line 356
    const-string v1, "\u7b49\u5f85\u5f00\u59cb..."

    invoke-virtual {v0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->updateInfo(Ljava/lang/String;Z)V

    return-void

    .line 362
    :cond_1
    sget v1, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    if-lez v1, :cond_2

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2

    sget-boolean v1, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_0

    .line 363
    :cond_2
    sget v1, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    if-lez v1, :cond_3

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_3

    sget-boolean v1, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    if-nez v1, :cond_3

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 365
    :goto_0
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->dynamicText()Ljava/lang/String;

    move-result-object v1

    .line 366
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const-string v4, "\u7edd\u6740"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v4, v3, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/feisha/chesshelper/core/FloatPanel;->updateInfo(Ljava/lang/String;Z)V

    return-void

    .line 367
    :cond_3
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 368
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->updateInfo(Ljava/lang/String;Z)V

    :cond_4
    return-void
.end method

.method private static final screenSource$lambda$0()Landroid/graphics/Bitmap;
    .locals 5

    .line 105
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private final sleep(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1343
    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1349
    sget-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {p1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    throw p1

    .line 1345
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 1347
    sget-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    if-eqz p1, :cond_2

    sget-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    if-eqz p1, :cond_2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    if-ne p1, p2, :cond_2

    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;

    invoke-direct {p1}, Lcom/feisha/chesshelper/core/AutoPlay$SoftStop;-><init>()V

    goto :goto_1

    :cond_2
    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$StopSignal;

    invoke-direct {p1}, Lcom/feisha/chesshelper/core/AutoPlay$StopSignal;-><init>()V

    :goto_1
    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method private static final start$lambda$1()V
    .locals 2

    .line 134
    sget-object v0, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/EngineMgr;->restart(Landroid/content/Context;)Z

    return-void
.end method

.method private final startInfoTicker()V
    .locals 4

    .line 333
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->stopInfoTicker()V

    .line 334
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$startInfoTicker$r$1;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$startInfoTicker$r$1;-><init>()V

    .line 340
    check-cast v0, Ljava/lang/Runnable;

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->infoTick:Ljava/lang/Runnable;

    .line 341
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->main:Landroid/os/Handler;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private final startPlay()V
    .locals 4

    .line 162
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    return-void

    .line 165
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/ScreenCap;->isReady()Z

    move-result v0

    if-nez v0, :cond_1

    .line 166
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u8bf7\u5148\u5141\u8bb8\u622a\u5c4f"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return-void

    .line 171
    :cond_1
    sget-object v0, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    if-nez v0, :cond_3

    .line 172
    sput-boolean v1, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    .line 173
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    .line 174
    :cond_2
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u65e0\u969c\u788d\u672a\u5f00\u542f\uff1a\u53ea\u8bc6\u522b\u4e0d\u8d70\u5b50\uff08\u53ef\u5728\u60ac\u6d6e\u7a97\u5173\u6389\u300c\u601d\u8003\u300d\u518d\u8bd5\uff09"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 175
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u65e0\u969c\u788d\u7f3a\u5931 \u2192 \u8fdb\u5165\u53ea\u8bc6\u522b\u6a21\u5f0f"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    :cond_3
    const/4 v0, 0x0

    .line 177
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->cloudFallbackToLocal:Z

    .line 178
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v3, "\u843d\u5b50\u5f00\u59cb"

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 179
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v2, :cond_4

    invoke-virtual {v2, v1}, Lcom/feisha/chesshelper/core/FloatPanel;->setPlaying(Z)V

    .line 180
    :cond_4
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v2, :cond_5

    sget-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    .line 181
    :cond_5
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    .line 182
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u843d\u5b50\u7ebf\u7a0b\u542f\u52a8"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 183
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda3;-><init>()V

    .line 228
    const-string v3, "auto-play"

    .line 183
    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 229
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 230
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    .line 231
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final startPlay$lambda$0()V
    .locals 8

    .line 186
    const-string v0, "\u843d\u5b50\u7ebf\u7a0b\u5df2\u505c\u6b62"

    const-string v1, "last-play"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 187
    :try_start_0
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureProfile()Z

    move-result v4

    if-nez v4, :cond_2

    .line 188
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->setPlaying(Z)V

    .line 189
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 226
    :cond_1
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->dump(Ljava/lang/String;)V

    return-void

    .line 193
    :cond_2
    :goto_0
    :try_start_1
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->INSTANCE:Lcom/feisha/chesshelper/core/AutoPlay;

    sput-boolean v3, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    .line 194
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 195
    sget-boolean v5, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 197
    :try_start_2
    invoke-direct {v4, v5}, Lcom/feisha/chesshelper/core/AutoPlay;->mainAuto(Z)V
    :try_end_2
    .catch Lcom/feisha/chesshelper/core/AutoPlay$SoftStop; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/feisha/chesshelper/core/AutoPlay$StopSignal; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 211
    :try_start_3
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u843d\u5b50\u5f02\u5e38: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 208
    :catch_0
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v4, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 201
    :catch_1
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    if-eq v4, v5, :cond_5

    .line 202
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v4, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 216
    :goto_1
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    if-ne v0, v4, :cond_3

    .line 217
    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    .line 219
    :cond_3
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v4, "\u843d\u5b50\u7ebf\u7a0b\u7ed3\u675f"

    invoke-virtual {v0, v4}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 226
    :cond_4
    :goto_2
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->dump(Ljava/lang/String;)V

    goto :goto_3

    .line 205
    :cond_5
    :try_start_4
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v5, "\u6a21\u5f0f\u5207\u6362\uff0c\u91cd\u542f\u672c\u8f6e"

    invoke-virtual {v4, v5}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 221
    :try_start_5
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u843d\u5b50\u7ebf\u7a0b\u5f02\u5e38\u9000\u51fa: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 222
    sget-object v4, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const/16 v5, 0x28

    invoke-static {v0, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    :cond_6
    const-string v0, "\u672a\u77e5"

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u843d\u5b50\u7ebf\u7a0b\u5f02\u5e38\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 223
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    if-ne v0, v4, :cond_8

    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    .line 224
    :cond_8
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/FloatPanel;->setPlaying(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :goto_3
    return-void

    :catchall_2
    move-exception v0

    .line 226
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v2, v1}, Lcom/feisha/chesshelper/core/Logs;->dump(Ljava/lang/String;)V

    throw v0
.end method

.method private final stopInfoTicker()V
    .locals 2

    .line 345
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->infoTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 346
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->infoTick:Ljava/lang/Runnable;

    return-void
.end method

.method private final stopPlay()V
    .locals 2

    .line 235
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 236
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    const/4 v1, 0x1

    .line 237
    sput-boolean v1, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    .line 238
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const/4 v0, 0x0

    .line 239
    sput v0, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    .line 240
    const-string v1, ""

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    .line 241
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    .line 242
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    .line 243
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    .line 244
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    .line 245
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    .line 246
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gFresh:Z

    .line 247
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gChange:Z

    .line 248
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    .line 249
    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    .line 250
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/FloatPanel;->setPlaying(Z)V

    .line 251
    :cond_1
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/FloatPanel;->setManual(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private final timeIndex()I
    .locals 8

    .line 323
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Cfg;->getGoTime()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 324
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->gt:[D

    array-length v2, v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 325
    sget-object v4, Lcom/feisha/chesshelper/core/AutoPlay;->gt:[D

    aget-wide v5, v4, v3

    sub-double/2addr v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double v4, v4, v6

    if-gez v4, :cond_0

    return v3

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x6

    return v0
.end method

.method private final waitMove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 1105
    sget-object v3, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    const-string v4, ""

    if-nez v3, :cond_0

    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v4, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 1107
    :cond_0
    sget-object v5, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v5}, Lcom/feisha/chesshelper/core/Cfg;->getSpeed()Z

    move-result v5

    move-object v10, v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 1113
    :cond_1
    :goto_0
    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureRunning()V

    .line 1114
    sget-object v11, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-static {v11, v12, v13, v15, v14}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v11

    if-nez v11, :cond_2

    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v4, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_2
    const/16 v12, 0x14

    if-ge v7, v12, :cond_a

    .line 1117
    sget-object v13, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

    sget-object v14, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/Cfg;->getInstability()Z

    move-result v14

    invoke-virtual {v3, v11, v13, v14}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFen(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;Z)Ljava/lang/String;

    move-result-object v13

    const-string v14, "screenFen(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1118
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 1124
    move-object v11, v13

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_3

    .line 1125
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v4, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_3
    move-object/from16 v14, p2

    .line 1129
    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    move/from16 v16, v7

    const-wide/16 v6, 0x64

    if-eqz v11, :cond_6

    const/16 v11, 0xa

    if-le v8, v11, :cond_5

    if-le v9, v12, :cond_4

    .line 1133
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u91cd\u8d70\u5931\u8d25\u8fd4\u56de"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 1134
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v4, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 1136
    :cond_4
    sget-boolean v6, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    invoke-direct {v0, v2, v6}, Lcom/feisha/chesshelper/core/AutoPlay;->chessMove(Ljava/lang/String;Z)V

    .line 1137
    sget-object v6, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "\u91cd\u8d70\uff1a"

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    const-wide/16 v6, 0xc8

    .line 1138
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 1142
    :cond_5
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 1148
    :cond_6
    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 1150
    invoke-direct {v0, v6, v7}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    :goto_2
    const/4 v7, 0x0

    goto/16 :goto_0

    :cond_7
    add-int/lit8 v7, v16, 0x1

    .line 1155
    invoke-static {v1, v13}, Lcom/feisha/chesshelper/chess/ChessUtil;->diffFens(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1156
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_9

    .line 1157
    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1158
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v13, v6}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_8
    move-object v10, v6

    goto/16 :goto_0

    :cond_9
    if-nez v5, :cond_1

    const-wide/16 v11, 0xc8

    .line 1163
    invoke-direct {v0, v11, v12}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    goto/16 :goto_0

    .line 1120
    :cond_a
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u8bc6\u522b\u9519\u8bef\u8fd4\u56de"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 1121
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 1122
    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v1, v4, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private final waitMove2(Ljava/lang/String;)Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;
    .locals 9

    .line 1170
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    const-string v1, ""

    if-nez v0, :cond_0

    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {p1, v1, v1}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 1172
    :cond_0
    sget-object v2, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/Cfg;->getSpeed()Z

    move-result v2

    move-object v3, v1

    .line 1174
    :cond_1
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->ensureRunning()V

    .line 1175
    sget-object v4, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-static {v4, v7, v8, v5, v6}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_2

    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {p1, v1, v1}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 1176
    :cond_2
    sget-object v5, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

    sget-object v6, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/core/Cfg;->getInstability()Z

    move-result v6

    invoke-virtual {v0, v4, v5, v6}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFen(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;Z)Ljava/lang/String;

    move-result-object v5

    .line 1177
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1179
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v5

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_3

    .line 1180
    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {p1, v1, v1}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 1182
    :cond_3
    invoke-static {p1, v5}, Lcom/feisha/chesshelper/chess/ChessUtil;->diffFens2(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1183
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_5

    .line 1184
    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1185
    new-instance p1, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {p1, v5, v4}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_4
    move-object v3, v4

    goto :goto_0

    :cond_5
    if-nez v2, :cond_6

    const-wide/16 v4, 0xc8

    .line 1190
    invoke-direct {p0, v4, v5}, Lcom/feisha/chesshelper/core/AutoPlay;->sleep(J)V

    .line 1192
    :cond_6
    :goto_0
    sget-boolean v4, Lcom/feisha/chesshelper/core/AutoPlay;->gFresh:Z

    if-eqz v4, :cond_1

    .line 1193
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;

    invoke-direct {v0, p1, v1}, Lcom/feisha/chesshelper/core/AutoPlay$WaitResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final calibrate()V
    .locals 2

    .line 432
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda5;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 467
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final copyFen()V
    .locals 4

    .line 1253
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v0

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/App;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1254
    const-string v1, "fen"

    check-cast v1, Ljava/lang/CharSequence;

    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1255
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u5f53\u524dFen\u7801\u5df2\u590d\u5236"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1257
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u590d\u5236\u5931\u8d25: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final deviceId()Ljava/lang/String;
    .locals 3

    .line 1321
    const-string v0, ""

    .line 1323
    :try_start_0
    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "android_id"

    .line 1322
    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    return-object v1

    :catch_0
    return-object v0
.end method

.method public final ensureProfile()Z
    .locals 26

    move-object/from16 v1, p0

    .line 546
    const-string v2, "\u6863\u6848 "

    sget-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/App$Companion;->getCvReady()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    .line 547
    const-string v0, "OpenCV \u52a0\u8f7d\u5931\u8d25\uff0c\u6b64\u673a\u578b\u6682\u4e0d\u652f\u6301"

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 548
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v3

    .line 551
    :cond_0
    sget-object v0, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v4

    .line 552
    sget-object v0, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {v0, v5, v6, v7, v8}, Lcom/feisha/chesshelper/core/ScreenCap;->capture$default(Lcom/feisha/chesshelper/core/ScreenCap;JILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_1

    .line 554
    const-string v0, "\u622a\u56fe\u5931\u8d25"

    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 555
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u81ea\u52a8\u914d\u51c6\uff1a\u622a\u56fe\u5931\u8d25"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return v3

    .line 560
    :cond_1
    :try_start_0
    invoke-static {v5}, Lcom/feisha/chesshelper/vision/Calibrator;->detectOnly(Landroid/graphics/Bitmap;)Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 562
    sget-object v6, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u81ea\u52a8\u914d\u51c6\uff1a\u68c0\u6d4b\u5f02\u5e38 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move-object v0, v8

    .line 566
    :goto_0
    sget-boolean v6, Lcom/feisha/chesshelper/core/AutoPlay;->USE_LOCAL_PROFILES:Z

    const-string v9, "\uff08\u514d\u914d\u51c6\uff09"

    const/4 v10, 0x3

    const-string v11, ""

    if-eqz v6, :cond_7

    if-eqz v0, :cond_7

    .line 570
    sget-object v6, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    move-object v12, v4

    check-cast v12, Landroid/content/Context;

    invoke-virtual {v6, v12}, Lcom/feisha/chesshelper/core/Profiles;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 1360
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .line 1361
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/feisha/chesshelper/core/Profiles$Profile;

    .line 570
    invoke-virtual {v15}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object v15

    invoke-virtual {v15, v0}, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarTo(Lcom/feisha/chesshelper/vision/Calibrator$Geo;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 1361
    invoke-interface {v13, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1362
    :cond_3
    check-cast v13, Ljava/util/List;

    .line 571
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/feisha/chesshelper/core/Profiles$Profile;

    .line 572
    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v0, v12, v13}, Lcom/feisha/chesshelper/core/Profiles;->activate(Landroid/content/Context;Lcom/feisha/chesshelper/core/Profiles$Profile;)V

    .line 574
    :try_start_1
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    if-eqz v0, :cond_4

    sget-object v14, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;

    invoke-virtual {v0, v5, v14, v10}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v0, :cond_5

    :cond_4
    move-object v0, v11

    :cond_5
    move/from16 v16, v7

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 576
    sget-object v14, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    move/from16 v16, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v15, " \u5b9e\u6d4b\u5f02\u5e38: "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move-object v0, v11

    .line 579
    :goto_3
    invoke-direct {v1, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->fenPlausible(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 580
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 581
    sput-object v11, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 582
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5df2\u8bc6\u522b\u68cb\u76d8\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v16

    .line 585
    :cond_6
    sget-object v7, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v13}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x28

    invoke-static {v0, v14}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u51e0\u4f55\u547d\u4e2d\u4f46\u8bc6\u522b\u4e0d\u5408\u6cd5\uff1a"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, " \u2192 \u8df3\u8fc7"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move/from16 v7, v16

    goto/16 :goto_2

    :cond_7
    move/from16 v16, v7

    .line 589
    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    .line 594
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->USE_LOCAL_PROFILES:Z

    const/4 v6, 0x2

    if-eqz v0, :cond_d

    if-eqz v2, :cond_d

    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    move-object v7, v4

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v0, v7}, Lcom/feisha/chesshelper/core/Profiles;->count(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_d

    .line 596
    new-instance v12, Ljava/io/File;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/App;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v13, "cfg_bak"

    invoke-direct {v12, v0, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 597
    invoke-static {v12}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 598
    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    .line 599
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0, v7}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1363
    array-length v13, v0

    move v14, v3

    :goto_4
    if-ge v14, v13, :cond_9

    aget-object v17, v0, v14

    .line 603
    :try_start_2
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    const-string v10, "getName(...)"

    invoke-static {v15, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, ".jpg"

    invoke-static {v15, v10, v3, v6, v8}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v10, Ljava/io/File;

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v10, v12, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    move-object/from16 v18, v10

    invoke-static/range {v17 .. v22}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_8
    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x3

    goto :goto_4

    .line 607
    :cond_9
    invoke-static {}, Lcom/feisha/chesshelper/vision/Calibrator;->currentGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object v10

    .line 609
    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v0, v7}, Lcom/feisha/chesshelper/core/Profiles;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/feisha/chesshelper/core/Profiles$Profile;

    .line 610
    sget-object v0, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v0, v7, v14}, Lcom/feisha/chesshelper/core/Profiles;->activate(Landroid/content/Context;Lcom/feisha/chesshelper/core/Profiles$Profile;)V

    .line 612
    :try_start_3
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->screenSource:Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const/4 v15, 0x3

    :try_start_4
    invoke-virtual {v2, v5, v0, v15}, Lcom/feisha/chesshelper/vision/Recognizer;->screenFenBak(Landroid/graphics/Bitmap;Lcom/feisha/chesshelper/vision/Recognizer$ScreenSource;I)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_6

    :catchall_4
    move-exception v0

    const/4 v15, 0x3

    .line 614
    :goto_6
    sget-object v15, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\u8bd5\u63a2 "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " \u5f02\u5e38: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    move-object v0, v11

    .line 617
    :goto_7
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->fenPlausible(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 619
    invoke-static {v12}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 620
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 621
    sput-object v11, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 622
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v14}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u4e2d\u5c40\u8bc6\u522b\u6210\u529f\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v16

    :cond_a
    const/4 v3, 0x0

    const/4 v6, 0x2

    const/4 v8, 0x0

    goto :goto_5

    .line 628
    :cond_b
    invoke-static {v10}, Lcom/feisha/chesshelper/vision/Calibrator;->applyGeo(Lcom/feisha/chesshelper/vision/Calibrator$Geo;)V

    .line 629
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v0, v7}, Lcom/feisha/chesshelper/core/Cfg;->save(Landroid/content/Context;)Z

    .line 630
    invoke-virtual {v12}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 1365
    array-length v2, v0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v2, :cond_c

    aget-object v20, v0, v3

    .line 632
    :try_start_5
    invoke-static/range {v20 .. v20}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v6, Ljava/io/File;

    sget-object v7, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    move-object v8, v4

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v7, v8}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    invoke-virtual/range {v20 .. v20}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v24, 0x4

    const/16 v25, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    move-object/from16 v21, v6

    invoke-static/range {v20 .. v25}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 636
    :cond_c
    invoke-static {v12}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 637
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/AutoPlay;->reloadTemplates()V

    .line 638
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u5df2\u6709\u68cb\u76d8\u6863\u6848\u90fd\u65e0\u6cd5\u8bc6\u522b\u5f53\u524d\u5c4f\u5e55\uff0c\u5c1d\u8bd5\u5b8c\u6574\u914d\u51c6"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 642
    :cond_d
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u65b0\u68cb\u76d8\uff0c\u81ea\u52a8\u914d\u51c6\u4e2d\u2026"

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 643
    new-instance v2, Ljava/io/File;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/App;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "cal_tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 644
    invoke-static {v2}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 645
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 647
    :try_start_6
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/feisha/chesshelper/vision/Calibrator;->calibrate(Landroid/graphics/Bitmap;Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Result;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 652
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_9

    :catchall_6
    move-exception v0

    .line 649
    :try_start_7
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u81ea\u52a8\u914d\u51c6\u5f02\u5e38: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 652
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_10

    .line 655
    iget-boolean v3, v0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->ok:Z

    if-nez v3, :cond_e

    goto :goto_b

    .line 669
    :cond_e
    invoke-static {}, Lcom/feisha/chesshelper/vision/Calibrator;->currentGeo()Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    move-result-object v0

    .line 671
    sget-object v3, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    check-cast v4, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v4, v0}, Lcom/feisha/chesshelper/core/Profiles;->find(Landroid/content/Context;Lcom/feisha/chesshelper/vision/Calibrator$Geo;)Lcom/feisha/chesshelper/core/Profiles$Profile;

    move-result-object v3

    .line 672
    sget-object v5, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v5, v4, v0, v2}, Lcom/feisha/chesshelper/core/Profiles;->saveEx(Landroid/content/Context;Lcom/feisha/chesshelper/vision/Calibrator$Geo;Ljava/io/File;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/feisha/chesshelper/core/Profiles$Profile;

    .line 673
    sget-object v5, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v5, v4, v0}, Lcom/feisha/chesshelper/core/Profiles;->activate(Landroid/content/Context;Lcom/feisha/chesshelper/core/Profiles$Profile;)V

    .line 674
    invoke-static {v2}, Lkotlin/io/FilesKt;->deleteRecursively(Ljava/io/File;)Z

    .line 675
    sput-object v11, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    if-eqz v3, :cond_f

    .line 677
    sget-object v2, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/Profiles$Profile;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v3, v4}, Lcom/feisha/chesshelper/core/Profiles;->count(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5df2\u66f4\u65b0\u68cb\u76d8\u6863\u6848\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\uff08\u5171 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u79cd\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    goto :goto_a

    .line 679
    :cond_f
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v2, Lcom/feisha/chesshelper/core/Profiles;->INSTANCE:Lcom/feisha/chesshelper/core/Profiles;

    invoke-virtual {v2, v4}, Lcom/feisha/chesshelper/core/Profiles;->count(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u65b0\u68cb\u76d8\u5df2\u8bb0\u4f4f\uff0c\u5171 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u79cd"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    :goto_a
    return v16

    .line 656
    :cond_10
    :goto_b
    const-string v2, "\u81ea\u52a8\u914d\u51c6\u5931\u8d25"

    if-eqz v0, :cond_12

    iget-object v0, v0, Lcom/feisha/chesshelper/vision/Calibrator$Result;->message:Ljava/lang/String;

    if-eqz v0, :cond_12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_11

    goto :goto_c

    :cond_11
    move-object v2, v0

    :goto_c
    check-cast v2, Ljava/lang/String;

    .line 657
    :cond_12
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "\u68cb\u5b50"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v0, v3, v6, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 658
    const-string v2, "\u9996\u6b21\u8fde\u7ebf\u9700\u81ea\u52a8\u914d\u51c6\uff1a\u8bf7\u628a\u68cb\u5c40\u6446\u5230\u5f00\u5c40\u72b6\u6001\uff0c\u56de\u5230\u68cb\u8f6f\u754c\u9762\u518d\u70b9\u4e00\u6b21\u5f00\u59cb"

    .line 660
    :cond_13
    sput-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    .line 661
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    return v6

    :catchall_7
    move-exception v0

    .line 652
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    throw v0
.end method

.method public final getGChange()Z
    .locals 1

    .line 72
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gChange:Z

    return v0
.end method

.method public final getGFresh()Z
    .locals 1

    .line 69
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gFresh:Z

    return v0
.end method

.method public final getGManual()Z
    .locals 1

    .line 63
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    return v0
.end method

.method public final getGStopReq()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    return v0
.end method

.method public final getIi()I
    .locals 1

    .line 37
    sget v0, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    return v0
.end method

.method public final getOnStateChanged()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 88
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->onStateChanged:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getRecognizer()Lcom/feisha/chesshelper/vision/Recognizer;
    .locals 1

    .line 84
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    return-object v0
.end method

.method public final getStatusMsg()Ljava/lang/String;
    .locals 1

    .line 79
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrAllMoves()Ljava/lang/String;
    .locals 1

    .line 60
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCureentBest()Ljava/lang/String;
    .locals 1

    .line 53
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCureentPonder()Ljava/lang/String;
    .locals 1

    .line 57
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCureentTips()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCurrentFen()Ljava/lang/String;
    .locals 1

    .line 43
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCurrentInfo()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrCurrentMoves()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    return-object v0
.end method

.method public final getStrPGNMoves()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 81
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    return-object v0
.end method

.method public final getStrStartFen()Ljava/lang/String;
    .locals 1

    .line 82
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    return-object v0
.end method

.method public final initRecognizer()V
    .locals 3

    return-void

    .line 110
    new-instance v0, Lcom/feisha/chesshelper/vision/Recognizer;

    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/vision/Recognizer;-><init>(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v0}, Lcom/feisha/chesshelper/vision/Recognizer;->imgInit()V

    .line 112
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    .line 113
    new-instance v0, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/vision/VLog;->sink:Lcom/feisha/chesshelper/vision/VLog$Sink;

    return-void
.end method

.method public final isRunning()Z
    .locals 1

    .line 75
    sget-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->isRunning:Z

    return v0
.end method

.method public final reloadTemplates()V
    .locals 1

    .line 117
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->recognizer:Lcom/feisha/chesshelper/vision/Recognizer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/feisha/chesshelper/vision/Recognizer;->imgInit()V

    :cond_0
    return-void
.end method

.method public final savePgn()V
    .locals 18

    .line 1263
    const-string v0, "\"]\n"

    .line 0
    const-string v1, "[FEN \""

    const-string v2, "[Black \""

    const-string v3, "[Red \""

    const-string v4, "[Time \""

    const-string v5, "[Date \""

    .line 1263
    sget-object v6, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    invoke-virtual {v6}, Lcom/feisha/chesshelper/core/Cfg;->getNewGame()Z

    move-result v6

    if-nez v6, :cond_0

    goto/16 :goto_2

    .line 1266
    :cond_0
    sget-object v6, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_1

    goto/16 :goto_2

    .line 1269
    :cond_1
    sget-object v7, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    const-string v9, " b"

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v7, v9, v10, v8, v11}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1270
    const-string v7, "..."

    invoke-interface {v6, v10, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1272
    :cond_2
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    rem-int/2addr v7, v8

    const/4 v9, 0x1

    if-ne v7, v9, :cond_3

    .line 1273
    const-string v7, "*"

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1276
    :cond_3
    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    .line 1277
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy.MM.dd"

    sget-object v12, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v7, v9, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1278
    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string v12, "HH:mm:ss"

    sget-object v13, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v9, v12, v13}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1279
    new-instance v12, Ljava/text/SimpleDateFormat;

    const-string v13, "yyyyMMdd_HHmm"

    sget-object v14, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v12, v13, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1280
    invoke-virtual {v12, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u5c0f\u98de\u9ca8\u68cb\u8c31_"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1282
    sget-boolean v13, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    const-string v14, "\u5176\u4ed6"

    const-string v15, "\u5c0f\u98de\u9ca8"

    if-eqz v13, :cond_4

    move-object v13, v14

    goto :goto_0

    :cond_4
    move-object v13, v15

    .line 1283
    :goto_0
    sget-boolean v16, Lcom/feisha/chesshelper/vision/BoardState;->EXCHANGE:Z

    if-eqz v16, :cond_5

    move-object v14, v15

    .line 1286
    :cond_5
    sget-object v15, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v16, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual/range {v16 .. v16}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v16

    move/from16 v17, v8

    move-object/from16 v8, v16

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v15, v8}, Lcom/feisha/chesshelper/core/Cfg;->pgnSaveDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v8

    .line 1287
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 1288
    new-instance v15, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ".pgn"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v15, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1289
    :try_start_0
    new-instance v8, Ljava/io/OutputStreamWriter;

    new-instance v10, Ljava/io/FileOutputStream;

    .line 1290
    invoke-direct {v10, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v10, Ljava/io/OutputStream;

    sget-object v12, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v10, v12}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v10, v8

    check-cast v10, Ljava/io/OutputStreamWriter;

    .line 1291
    const-string v12, "[Game \"Chinese Chess\"]\n"

    invoke-virtual {v10, v12}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1292
    const-string v12, "[Event \"\u5c0f\u98de\u9ca8 VS \u5176\u4ed6\"]\n"

    invoke-virtual {v10, v12}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1293
    const-string v12, "[Site \"\u7f51\u7edc\"]\n"

    invoke-virtual {v10, v12}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1294
    invoke-virtual {v7, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1295
    invoke-virtual {v9, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1296
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1297
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1298
    const-string v0, "[Result \"*\"]\n"

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1299
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"]\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1301
    :goto_1
    sget-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->strPGNMoves:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    if-ge v0, v2, :cond_6

    add-int/lit8 v2, v0, 0x1

    mul-int/lit8 v0, v0, 0x2

    .line 1303
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ". "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    move v0, v2

    goto :goto_1

    .line 1306
    :cond_6
    const-string v0, "============================\n"

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1307
    const-string v0, "\u6b22\u8fce\u4f7f\u7528 \u5c0f\u98de\u9ca8\u8c61\u68cb \u8fde\u7ebf\u52a9\u624b\n"

    invoke-virtual {v10, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1308
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1290
    :try_start_2
    invoke-static {v8, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1309
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u68cb\u8c31\u5df2\u4fdd\u5b58: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V

    .line 1310
    sget-object v0, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Cfg;->canWriteSharedStorage(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1311
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u63d0\u793a\uff1a\u6ca1\u5f00\u542f\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\uff0c\u68cb\u8c31\u5b58\u5230\u4e86\u5e94\u7528\u79c1\u6709\u76ee\u5f55"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->toastLog(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_7
    :goto_2
    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 1290
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 1314
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u68cb\u8c31\u4fdd\u5b58\u5931\u8d25: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final selfCheck()V
    .locals 13

    .line 686
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "=== \u81ea\u68c0 ===\nOpenCV: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 688
    :try_start_0
    sget-object v1, Lorg/opencv/core/Core;->VERSION:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v1, "\u672a\u52a0\u8f7d"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u5c4f\u5e55: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 689
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->WIDTH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->HEIGHT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u68cb\u76d8: MINX="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    sget v1, Lcom/feisha/chesshelper/vision/BoardState;->MINX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MAXX="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MAXX:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 691
    const-string v2, " MINY="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MINY:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MAXY="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->MAXY:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 692
    const-string v2, " AVGR="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->AVGR:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u7f51\u683cX: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    sget-object v3, Lcom/feisha/chesshelper/vision/BoardState;->GRIDX:[I

    const-string v1, "GRIDX"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ","

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u7f51\u683cY: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    sget-object v4, Lcom/feisha/chesshelper/vision/BoardState;->GRIDY:[I

    const-string v2, "GRIDY"

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const/16 v11, 0x3e

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u8bc6\u522b\u53c2\u6570: dp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    sget-wide v1, Lcom/feisha/chesshelper/vision/BoardState;->dp:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " minDst="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->minDst:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 696
    const-string v2, " p1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->param1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " p2="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->param2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 697
    const-string v2, " r=["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->minRadius:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/feisha/chesshelper/vision/BoardState;->maxRadius:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 698
    const-string v2, "] RScale="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/feisha/chesshelper/vision/BoardState;->RScale:D

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Sim="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/feisha/chesshelper/vision/BoardState;->Similarity:D

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 699
    sget-object v1, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Cfg;->cfgDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 700
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 1368
    array-length v3, v1

    move v4, v2

    move v5, v4

    :goto_1
    if-ge v4, v3, :cond_2

    aget-object v6, v1, v4

    .line 700
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getName(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    const-string v9, ".jpg"

    invoke-static {v6, v9, v2, v7, v8}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    move v5, v2

    .line 701
    :cond_2
    const-string v1, "\u6a21\u677f\u6587\u4ef6: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u4e2a\uff08wk.jpg="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/feisha/chesshelper/core/Cfg;->INSTANCE:Lcom/feisha/chesshelper/core/Cfg;

    sget-object v4, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/feisha/chesshelper/core/Cfg;->hasCalibration(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff09\n\u65e0\u969c\u788d: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 702
    sget-object v1, Lcom/feisha/chesshelper/core/Tap;->INSTANCE:Lcom/feisha/chesshelper/core/Tap;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/Tap;->getService()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u622a\u5c4f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/ScreenCap;->INSTANCE:Lcom/feisha/chesshelper/core/ScreenCap;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/ScreenCap;->isReady()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u5f15\u64ce: \u8fdb\u7a0b="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/EngineMgr;->getAlive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/EngineMgr;->getEngineName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    .line 704
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/EngineMgr;->getEngineVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u5f15\u64ce\u8def\u5f84: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 705
    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/EngineMgr;->binaryFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 706
    const-string v2, " exists="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/EngineMgr;->binaryFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 707
    const-string v2, " canExec="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/EngineMgr;->binaryFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->canExecute()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u6743\u91cd: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v2, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/EngineMgr;->nnueFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 709
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    sget-object v3, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v3}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/feisha/chesshelper/core/EngineMgr;->nnueFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const/16 v4, 0x400

    int-to-long v4, v4

    div-long/2addr v2, v4

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "MB\n=========="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 711
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "toString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method public final setGChange(Z)V
    .locals 0

    .line 72
    sput-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gChange:Z

    return-void
.end method

.method public final setGFresh(Z)V
    .locals 0

    .line 69
    sput-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gFresh:Z

    return-void
.end method

.method public final setGManual(Z)V
    .locals 0

    .line 63
    sput-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gManual:Z

    return-void
.end method

.method public final setGStopReq(Z)V
    .locals 0

    .line 66
    sput-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->gStopReq:Z

    return-void
.end method

.method public final setIi(I)V
    .locals 0

    .line 37
    sput p1, Lcom/feisha/chesshelper/core/AutoPlay;->ii:I

    return-void
.end method

.method public final setOnStateChanged(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 88
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->onStateChanged:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setRunning(Z)V
    .locals 0

    .line 75
    sput-boolean p1, Lcom/feisha/chesshelper/core/AutoPlay;->isRunning:Z

    return-void
.end method

.method public final setStatusMsg(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->statusMsg:Ljava/lang/String;

    return-void
.end method

.method public final setStrAllMoves(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strAllMoves:Ljava/lang/String;

    return-void
.end method

.method public final setStrCureentBest(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentBest:Ljava/lang/String;

    return-void
.end method

.method public final setStrCureentPonder(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentPonder:Ljava/lang/String;

    return-void
.end method

.method public final setStrCureentTips(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCureentTips:Ljava/lang/String;

    return-void
.end method

.method public final setStrCurrentFen(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentFen:Ljava/lang/String;

    return-void
.end method

.method public final setStrCurrentInfo(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentInfo:Ljava/lang/String;

    return-void
.end method

.method public final setStrCurrentMoves(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strCurrentMoves:Ljava/lang/String;

    return-void
.end method

.method public final setStrStartFen(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    sput-object p1, Lcom/feisha/chesshelper/core/AutoPlay;->strStartFen:Ljava/lang/String;

    return-void
.end method

.method public final start()V
    .locals 3

    .line 123
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->stop()V

    return-void

    .line 129
    :cond_0
    new-instance v0, Landroid/view/ContextThemeWrapper;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    sget v2, Lcom/feisha/chesshelper/R$style;->Theme_ChessHelper:I

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 130
    new-instance v1, Lcom/feisha/chesshelper/core/FloatPanel;

    check-cast v0, Landroid/content/Context;

    sget-object v2, Lcom/feisha/chesshelper/core/AutoPlay;->panelCallbacks:Lcom/feisha/chesshelper/core/AutoPlay$panelCallbacks$1;

    check-cast v2, Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;

    invoke-direct {v1, v0, v2}, Lcom/feisha/chesshelper/core/FloatPanel;-><init>(Landroid/content/Context;Lcom/feisha/chesshelper/core/FloatPanel$Callbacks;)V

    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/FloatPanel;->show()V

    sput-object v1, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    .line 131
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->startInfoTicker()V

    const/4 v0, 0x1

    .line 132
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->isRunning:Z

    .line 133
    invoke-direct {p0, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->notifyState(Z)V

    .line 134
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/feisha/chesshelper/core/AutoPlay$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stop()V
    .locals 3

    .line 138
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->stopPlay()V

    .line 139
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/FloatPanel;->hide()V

    :cond_0
    const/4 v0, 0x0

    .line 140
    sput-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    const/4 v0, 0x0

    .line 141
    sput-boolean v0, Lcom/feisha/chesshelper/core/AutoPlay;->isRunning:Z

    .line 142
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->stopInfoTicker()V

    .line 143
    sget-object v1, Lcom/feisha/chesshelper/core/EngineMgr;->INSTANCE:Lcom/feisha/chesshelper/core/EngineMgr;

    const-string v2, "quit\n"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/EngineMgr;->cmd(Ljava/lang/String;)Z

    .line 144
    invoke-direct {p0, v0}, Lcom/feisha/chesshelper/core/AutoPlay;->notifyState(Z)V

    return-void
.end method

.method public final syncBoardButton(Z)V
    .locals 1

    .line 94
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->panel:Lcom/feisha/chesshelper/core/FloatPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/FloatPanel;->setBoard(Z)V

    :cond_0
    return-void
.end method

.method public final togglePlay()V
    .locals 1

    .line 154
    sget-object v0, Lcom/feisha/chesshelper/core/AutoPlay;->playThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 155
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->stopPlay()V

    return-void

    .line 157
    :cond_0
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/AutoPlay;->startPlay()V

    return-void
.end method

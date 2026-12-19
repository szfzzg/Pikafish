.class public Lcom/pikafish/xiangqi/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/pikafish/xiangqi/BoardView$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;
    }
.end annotation


# static fields
.field private static final CUSTOM_DIFFICULTY_INDEX:I = 0x4

.field private static final DEFAULT_HASH_MB:I = 0x20

.field private static final DEFAULT_THREADS:I = 0x1

.field private static final DIFFICULTY_MS:[I

.field private static final DIFFICULTY_NAMES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "pikafish_engine_settings"

.field private static final REQ_BLACK_ENGINE:I = 0xc9

.field private static final REQ_BLACK_NET:I = 0xca

.field private static final REQ_RED_ENGINE:I = 0x65

.field private static final REQ_RED_NET:I = 0x66

.field private static final SIDE_NAMES:[Ljava/lang/String;

.field private static permAsked:Z


# instance fields
.field private analysisView:Landroid/widget/TextView;

.field private analyzeButton:Landroid/widget/Button;

.field private blackEngine:Lcom/pikafish/xiangqi/UciEngine;

.field private blackEngineInfoView:Landroid/widget/TextView;

.field private blackEngineLabel:Ljava/lang/String;

.field private blackEnginePath:Ljava/lang/String;

.field private blackErrorShown:Z

.field private blackFailed:Z

.field private blackHash:I

.field private blackHashInput:Landroid/widget/EditText;

.field private blackLastMoveMs:J

.field private blackNetLabel:Ljava/lang/String;

.field private blackNetPath:Ljava/lang/String;

.field private blackReady:Z

.field private blackThreads:I

.field private blackThreadsInput:Landroid/widget/EditText;

.field private blackTimerView:Landroid/widget/TextView;

.field private blackTotalMs:J

.field private board:Lcom/pikafish/xiangqi/Board;

.field private boardScale:F

.field private boardView:Lcom/pikafish/xiangqi/BoardView;

.field private bundledNet:Ljava/io/File;

.field private busy:Z

.field private busySide:C

.field private captureSoundId:I

.field private checkSoundId:I

.field private clockStarted:Z

.field private currentMoveStartMs:J

.field private customMoveTimeMs:J

.field private customTimeButton:Landroid/widget/Button;

.field private difficultyAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final difficultyItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private difficultyRestored:Z

.field private engineVsEngine:Z

.field private engineVsEngineBox:Landroid/widget/CheckBox;

.field private gameOver:Z

.field private generation:J

.field private hintFen:Ljava/lang/String;

.field private final history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;",
            ">;"
        }
    .end annotation
.end field

.field private humanSide:C

.field private importing:Z

.field private lastDifficultyIndex:I

.field private lastMove:Lcom/pikafish/xiangqi/Board$Move;

.field private lastSeenIdx:I

.field private lazyRestoreDone:Z

.field private final legalForSelected:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/Board$Move;",
            ">;"
        }
    .end annotation
.end field

.field private moveSoundId:I

.field private movesView:Landroid/widget/TextView;

.field private newButton:Landroid/widget/Button;

.field private pieceScale:F

.field private prefs:Landroid/content/SharedPreferences;

.field private redEngine:Lcom/pikafish/xiangqi/UciEngine;

.field private redEngineInfoView:Landroid/widget/TextView;

.field private redEngineLabel:Ljava/lang/String;

.field private redEnginePath:Ljava/lang/String;

.field private redErrorShown:Z

.field private redFailed:Z

.field private redHash:I

.field private redHashInput:Landroid/widget/EditText;

.field private redLastMoveMs:J

.field private redNetLabel:Ljava/lang/String;

.field private redNetPath:Ljava/lang/String;

.field private redReady:Z

.field private redThreads:I

.field private redThreadsInput:Landroid/widget/EditText;

.field private redTimerView:Landroid/widget/TextView;

.field private redTotalMs:J

.field private resultText:Ljava/lang/String;

.field private sandbox:Z

.field public sandboxButton:Landroid/widget/Button;

.field private sandboxFen:Ljava/lang/String;

.field private sandboxHeld:C

.field private sandboxHist:I

.field private sandboxLast:Lcom/pikafish/xiangqi/Board$Move;

.field public sandboxPanel:Landroid/widget/LinearLayout;

.field private selectSoundId:I

.field private selectedC:I

.field private selectedR:I

.field private settingsButton:Landroid/widget/Button;

.field private settingsDialog:Landroid/app/AlertDialog;

.field private sideSpinner:Landroid/widget/Spinner;

.field private sizeBoardLabel:Landroid/widget/TextView;

.field private sizePieceLabel:Landroid/widget/TextView;

.field private skipRestoreDialog:Z

.field private soundPlayers:[Landroid/media/MediaPlayer;

.field private soundPool:Landroid/media/SoundPool;

.field private soundReady:Z

.field private soundSlot:I

.field private soundsLoaded:Z

.field private startupPhase:Z

.field private statusView:Landroid/widget/TextView;

.field private strengthSpinner:Landroid/widget/Spinner;

.field private suppressDifficultyDialog:Z

.field private timeEdit:Landroid/widget/EditText;

.field private final timerHandler:Landroid/os/Handler;

.field private timerRunnable:Ljava/lang/Runnable;

.field private timingSide:C

.field private titleView:Landroid/widget/TextView;

.field private undoButton:Landroid/widget/Button;

.field private userPickedDifficulty:Z


# direct methods
.method public static synthetic $r8$lambda$3sbZ1W2haYNNI3iJnpxQoRcMzdE(Lcom/pikafish/xiangqi/MainActivity;CLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/MainActivity;->lambda$confirmResetEngine$20(CLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$5DuVV9OCojs7LbLKV8tW4SBAN-Q(Lcom/pikafish/xiangqi/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BxV58PX9K3ShvoMYScVpA8x6eeQ(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$prepareEngines$7(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HWsLIdGebSVfwR8njiAp8FFUK0w(Lcom/pikafish/xiangqi/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$showCustomTimeDialog$22(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Lxe-f_BBgu5H6XRIdhiuaJRELoM(Lcom/pikafish/xiangqi/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$0(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$MV2mR4vP7DqFEnMqrJV7Bio_DEY(Lcom/pikafish/xiangqi/MainActivity;CLandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$addEngineSection$15(CLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Obma6IrEsR1S-VjP-u28Cpqcpe0(Lcom/pikafish/xiangqi/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SxSzm0wnRKBZ5GAfxSqGmD8qf98(Lcom/pikafish/xiangqi/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$U5CSo8Gv_tgiuCHzMC-DZfb04No(Lcom/pikafish/xiangqi/MainActivity;CLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/MainActivity;->lambda$requestHumanSide$10(CLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UvH9OQG7w7Y9aEkM3gqR2dtEEvk(Lcom/pikafish/xiangqi/MainActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/MainActivity;->lambda$showCustomTimeDialog$21(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_swYoDHt6-jQh2a5S4eqU1m1r6c(Lcom/pikafish/xiangqi/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$showEngineSettings$12(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$f3miA91jDydYkYitRZYjfaD4Tt8(Lcom/pikafish/xiangqi/MainActivity;CLandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$addEngineSection$14(CLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iPoTNibero4ZZeMty6EpKOJ2n1Q(Lcom/pikafish/xiangqi/MainActivity;CZLandroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/pikafish/xiangqi/MainActivity;->lambda$importFile$19(CZLandroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nx8MOA99nZjvaGUAgeAOrPEOT4A(Lcom/pikafish/xiangqi/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$requestHumanSide$11(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$p3k5Xh_6loVzh2qg4upAsXrESx8(Lcom/pikafish/xiangqi/MainActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$showEngineSettings$13(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qRglyeP7jeiR2EypnRQQqYD61og(Lcom/pikafish/xiangqi/MainActivity;Landroid/media/SoundPool;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/MainActivity;->lambda$initSound$6(Landroid/media/SoundPool;II)V

    return-void
.end method

.method public static synthetic $r8$lambda$qcjZ6Ix9JEYPtRWuNMjeCxqlAIE(Lcom/pikafish/xiangqi/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rQbm1MJkkVINkhyLiQzYxjSGliM(Lcom/pikafish/xiangqi/MainActivity;CLandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$addEngineSection$16(CLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sMCQlA139ePIb4qgkjtgTC28rK8(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;C)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$importFile$18(Ljava/lang/String;C)V

    return-void
.end method

.method public static synthetic $r8$lambda$uPGAPesjg2v_VNTwIyqqed4sK_Q(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->lambda$prepareEngines$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$xrsmw8820p-5fEkEr19CzpZB8uI(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->lambda$prepareEngines$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$z6I7DqUY9wgHiSGGZ2wP7YoXFnE(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;C)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->lambda$importFile$17(Ljava/lang/String;C)V

    return-void
.end method

.method public static synthetic $r8$lambda$zZnxWj8Ii5WWy9PfWaRSq_QV1VA(Lcom/pikafish/xiangqi/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->lambda$buildUi$1(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetanalysisView(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/pikafish/xiangqi/MainActivity;->analysisView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetboard(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/Board;
    .locals 0

    iget-object p0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetboardView(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/BoardView;
    .locals 0

    iget-object p0, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetengineVsEngine(Lcom/pikafish/xiangqi/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgameOver(Lcom/pikafish/xiangqi/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgethumanSide(Lcom/pikafish/xiangqi/MainActivity;)C
    .locals 0

    iget-char p0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetimporting(Lcom/pikafish/xiangqi/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetresultText(Lcom/pikafish/xiangqi/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsuppressDifficultyDialog(Lcom/pikafish/xiangqi/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettimerHandler(Lcom/pikafish/xiangqi/MainActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcom/pikafish/xiangqi/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputbusySide(Lcom/pikafish/xiangqi/MainActivity;C)V
    .locals 0

    iput-char p1, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastDifficultyIndex(Lcom/pikafish/xiangqi/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/pikafish/xiangqi/MainActivity;->lastDifficultyIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckGameOver(Lcom/pikafish/xiangqi/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->checkGameOver()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mformatAnalysis(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->formatAnalysis(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhintTick(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->hintTick()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->onEngineError(CLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplayMoveSound(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playMoveSound()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecordMove(Lcom/pikafish/xiangqi/MainActivity;Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->recordMove(Lcom/pikafish/xiangqi/Board$Move;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestHumanSide(Lcom/pikafish/xiangqi/MainActivity;C)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->requestHumanSide(C)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFailed(Lcom/pikafish/xiangqi/MainActivity;CZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->setFailed(CZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetReady(Lcom/pikafish/xiangqi/MainActivity;CZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->setReady(CZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCustomTimeDialog(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->showCustomTimeDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateBoard(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateControls(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateEngineInfoViews(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateEngineInfoViews()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTimerLabels(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->scoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smsideName(C)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    const-string v0, "\u8f83\u5f3a\uff083 \u79d2\uff09"

    const-string v1, "\u6700\u5f3a\uff085 \u79d2\uff09"

    const-string v2, "\u5feb\u901f\uff080.5 \u79d2\uff09"

    const-string v3, "\u666e\u901a\uff081.5 \u79d2\uff09"

    .line 58
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/MainActivity;->DIFFICULTY_NAMES:[Ljava/lang/String;

    const/16 v0, 0xbb8

    const/16 v1, 0x1388

    const/16 v2, 0x1f4

    const/16 v3, 0x5dc

    .line 61
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/MainActivity;->DIFFICULTY_MS:[I

    const-string v0, "\u7ea2\u65b9\uff08\u5148\u884c\uff09"

    const-string v1, "\u9ed1\u65b9\uff08\u540e\u884c\uff09"

    .line 65
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/pikafish/xiangqi/MainActivity;->SIDE_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 8

    .line 49
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0x72

    .line 67
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    .line 69
    new-instance v0, Lcom/pikafish/xiangqi/Board;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/Board;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    .line 74
    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    const/4 v0, 0x0

    .line 75
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    .line 76
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 77
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    .line 78
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    .line 79
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    const-string v1, ""

    .line 80
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 81
    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    .line 85
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redReady:Z

    .line 86
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackReady:Z

    .line 87
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    .line 88
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    .line 89
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redErrorShown:Z

    .line 90
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackErrorShown:Z

    const/16 v4, 0x20

    .line 92
    iput v4, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    const/4 v5, 0x1

    .line 93
    iput v5, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    .line 94
    iput v4, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    .line 95
    iput v5, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    .line 98
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEnginePath:Ljava/lang/String;

    .line 99
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngineLabel:Ljava/lang/String;

    .line 100
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetPath:Ljava/lang/String;

    .line 101
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetLabel:Ljava/lang/String;

    .line 102
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEnginePath:Ljava/lang/String;

    .line 103
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineLabel:Ljava/lang/String;

    .line 104
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetPath:Ljava/lang/String;

    .line 105
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetLabel:Ljava/lang/String;

    .line 125
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->difficultyItems:Ljava/util/List;

    const-wide/16 v6, 0x7d0

    .line 126
    iput-wide v6, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    .line 127
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 128
    iput v5, p0, Lcom/pikafish/xiangqi/MainActivity;->lastDifficultyIndex:I

    .line 136
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundReady:Z

    .line 138
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    .line 140
    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    .line 141
    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    .line 142
    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    .line 143
    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    const-wide/16 v1, -0x1

    .line 144
    iput-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 145
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    .line 146
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->clockStarted:Z

    return-void
.end method

.method private addEngineSection(Landroid/widget/LinearLayout;C)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 892
    invoke-static/range {p2 .. p2}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u5f15\u64ce"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 893
    invoke-direct/range {p0 .. p0}, Lcom/pikafish/xiangqi/MainActivity;->createInfoText()Landroid/widget/TextView;

    move-result-object v3

    .line 894
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/MainActivity;->engineInfo(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x72

    if-ne v2, v4, :cond_0

    .line 896
    iput-object v3, v0, Lcom/pikafish/xiangqi/MainActivity;->redEngineInfoView:Landroid/widget/TextView;

    goto :goto_0

    .line 898
    :cond_0
    iput-object v3, v0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineInfoView:Landroid/widget/TextView;

    .line 900
    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 902
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 903
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 904
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2a

    .line 905
    invoke-direct {v0, v7}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x8

    .line 906
    invoke-direct {v0, v7}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const-string v7, "\u5bfc\u5165\u5f15\u64ce"

    .line 908
    invoke-direct {v0, v7}, Lcom/pikafish/xiangqi/MainActivity;->makeSmallButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    const-string v9, "\u5bfc\u5165\u6743\u91cd"

    .line 909
    invoke-direct {v0, v9}, Lcom/pikafish/xiangqi/MainActivity;->makeSmallButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v9

    const-string v10, "\u6062\u590d\u9ed8\u8ba4"

    .line 910
    invoke-direct {v0, v10}, Lcom/pikafish/xiangqi/MainActivity;->makeSmallButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v10

    .line 911
    new-instance v11, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v11, v0, v2}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/pikafish/xiangqi/MainActivity;C)V

    invoke-virtual {v7, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 912
    new-instance v11, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v11, v0, v2}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/pikafish/xiangqi/MainActivity;C)V

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 913
    new-instance v11, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v11, v0, v2}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/pikafish/xiangqi/MainActivity;C)V

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 915
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v11, v5, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 916
    invoke-virtual {v3, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v7, v5, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v11, 0x6

    .line 918
    invoke-direct {v0, v11}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 919
    invoke-virtual {v3, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 920
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v5, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 921
    invoke-direct {v0, v11}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 922
    invoke-virtual {v3, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 923
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 925
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 926
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 927
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 928
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 930
    invoke-direct {v0, v11}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 932
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\u54c8\u5e0c(MB)\uff1a"

    .line 933
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v9, 0x2

    const/high16 v10, 0x41500000    # 13.0f

    .line 934
    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    const v11, -0xa4c5e2

    .line 935
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    if-ne v2, v4, :cond_1

    .line 936
    iget v13, v0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    goto :goto_1

    :cond_1
    iget v13, v0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    :goto_1
    invoke-direct {v0, v13}, Lcom/pikafish/xiangqi/MainActivity;->makeNumberInput(I)Landroid/widget/EditText;

    move-result-object v13

    .line 937
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u7ebf\u7a0b\uff1a"

    .line 938
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 939
    invoke-virtual {v15, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 940
    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextColor(I)V

    if-ne v2, v4, :cond_2

    .line 941
    iget v5, v0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    goto :goto_2

    :cond_2
    iget v5, v0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    :goto_2
    invoke-direct {v0, v5}, Lcom/pikafish/xiangqi/MainActivity;->makeNumberInput(I)Landroid/widget/EditText;

    move-result-object v5

    .line 943
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 945
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    invoke-direct {v8, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 946
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    .line 948
    invoke-direct {v0, v7}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v7

    iput v7, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 949
    invoke-virtual {v3, v15, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 950
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v8

    const v9, 0x3f333333    # 0.7f

    invoke-direct {v7, v10, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 951
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-ne v2, v4, :cond_3

    .line 954
    iput-object v13, v0, Lcom/pikafish/xiangqi/MainActivity;->redHashInput:Landroid/widget/EditText;

    .line 955
    iput-object v5, v0, Lcom/pikafish/xiangqi/MainActivity;->redThreadsInput:Landroid/widget/EditText;

    goto :goto_3

    .line 957
    :cond_3
    iput-object v13, v0, Lcom/pikafish/xiangqi/MainActivity;->blackHashInput:Landroid/widget/EditText;

    .line 958
    iput-object v5, v0, Lcom/pikafish/xiangqi/MainActivity;->blackThreadsInput:Landroid/widget/EditText;

    :goto_3
    return-void
.end method

.method private addFlipRow(Landroid/widget/LinearLayout;)V
    .locals 10

    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u68cb\u76d8\u7ffb\u8f6c"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lcom/pikafish/xiangqi/FlipButtonClick;

    iget-object v4, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    invoke-direct {v3, v4}, Lcom/pikafish/xiangqi/FlipButtonClick;-><init>(Lcom/pikafish/xiangqi/BoardView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addSizeSliders(Landroid/widget/LinearLayout;)V
    .locals 8

    :try_start_0
    const-string v1, "\u68cb\u76d8\u4e0e\u68cb\u5b50\u5927\u5c0f"

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0xa4c5e2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x64

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_0

    const-string v2, "size_board_pct"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    :cond_0
    const-string v2, "\u68cb\u76d8\u5927\u5c0f"

    invoke-direct {p0, v2, v3}, Lcom/pikafish/xiangqi/MainActivity;->sizeLabelText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sizeBoardLabel:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    const/16 v2, 0x41

    sub-int v2, v3, v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance v1, Lcom/pikafish/xiangqi/SizeSeekListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/pikafish/xiangqi/SizeSeekListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0xa4c5e2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x5f

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1

    const-string v2, "size_piece_pct"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    :cond_1
    const-string v2, "\u68cb\u5b50\u5927\u5c0f"

    invoke-direct {p0, v2, v3}, Lcom/pikafish/xiangqi/MainActivity;->sizeLabelText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sizePieceLabel:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    const/16 v2, 0x41

    sub-int v2, v3, v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance v1, Lcom/pikafish/xiangqi/SizeSeekListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/pikafish/xiangqi/SizeSeekListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method private addTimeRow(Landroid/widget/LinearLayout;)V
    .locals 6

    :try_start_0
    const-string v0, "\u601d\u8003\u65f6\u95f4\uff08\u79d2\uff09"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x2002

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setInputType(I)V

    const-string v0, "\u586b\u79d2\u6570\uff0c\u4f8b\u5982 2.5\uff0c\u8303\u56f4 0.1 \u5230 120"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timeEdit:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method private applyDifficultyIndex(I)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->skipRestoreDialog:Z

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    const-string v1, "r"

    invoke-direct {p0, v1, p1}, Lcom/pikafish/xiangqi/MainActivity;->titleProbe(Ljava/lang/String;I)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    return-void
.end method

.method private applyEngineTuning()V
    .locals 8

    :try_start_0
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timeEdit:Landroid/widget/EditText;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x64

    if-ge v1, v2, :cond_0

    move v1, v2

    :cond_0
    const v2, 0x1d4c0

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    int-to-long v2, v1

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 973
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redHashInput:Landroid/widget/EditText;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreadsInput:Landroid/widget/EditText;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHashInput:Landroid/widget/EditText;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreadsInput:Landroid/widget/EditText;

    if-nez v1, :cond_3

    goto/16 :goto_4

    .line 977
    :cond_3
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x10

    const/16 v2, 0x400

    invoke-static {v0, v1, v2}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v0

    .line 978
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreadsInput:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    invoke-static {v3, v4}, Lcom/pikafish/xiangqi/MainActivity;->parseInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    const/16 v5, 0x8

    invoke-static {v3, v4, v5}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v3

    .line 979
    iget-object v6, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHashInput:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    invoke-static {v6, v7}, Lcom/pikafish/xiangqi/MainActivity;->parseInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6, v1, v2}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v1

    .line 980
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreadsInput:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget v6, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    invoke-static {v2, v6}, Lcom/pikafish/xiangqi/MainActivity;->parseInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2, v4, v5}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v2

    .line 982
    iget v5, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    const/4 v6, 0x0

    if-ne v0, v5, :cond_5

    iget v5, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    if-eq v3, v5, :cond_4

    goto :goto_1

    :cond_4
    move v5, v6

    goto :goto_2

    :cond_5
    :goto_1
    move v5, v4

    .line 983
    :goto_2
    iget v7, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    if-ne v1, v7, :cond_7

    iget v7, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    if-eq v2, v7, :cond_6

    goto :goto_3

    :cond_6
    move v4, v6

    .line 984
    :cond_7
    :goto_3
    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    .line 985
    iput v3, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    .line 986
    iput v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    .line 987
    iput v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    .line 988
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "red_hash"

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    .line 989
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "red_threads"

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    .line 990
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "black_hash"

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    .line 991
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "black_threads"

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    .line 992
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 993
    const-string v1, "custom_move_time_ms"

    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-nez v5, :cond_8

    if-eqz v4, :cond_d

    .line 996
    :cond_8
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    const/16 v0, 0x72

    if-eqz v5, :cond_9

    .line 998
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    :cond_9
    const/16 v1, 0x62

    if-eqz v4, :cond_a

    .line 1001
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    :cond_a
    if-eqz v5, :cond_b

    .line 1004
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    :cond_b
    if-eqz v4, :cond_c

    .line 1007
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    .line 1009
    :cond_c
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    :cond_d
    const-string v0, "\u54c8\u5e0c/\u7ebf\u7a0b\u8bbe\u7f6e\u5df2\u4fdd\u5b58\u5e76\u5e94\u7528"

    .line 1011
    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_e
    :goto_4
    return-void
.end method

.method private applyHumanSide(C)V
    .locals 2

    .line 832
    iput-char p1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    .line 833
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/16 v1, 0x72

    if-ne p1, v1, :cond_0

    const-string p1, "r"

    goto :goto_0

    :cond_0
    const-string p1, "b"

    :goto_0
    const-string v1, "human_side"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 834
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 835
    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    .line 836
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 838
    :cond_1
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->newGame()V

    .line 839
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return-void
.end method

.method private applySavedScales()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v1, :cond_0

    const-string v2, "size_board_pct"

    const/16 v3, 0x64

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v3, v2

    const v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {v1, v3}, Lcom/pikafish/xiangqi/BoardView;->setBoardScale(F)V

    const-string v2, "size_piece_pct"

    const/16 v3, 0x5f

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v3, v2

    const v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {v1, v3}, Lcom/pikafish/xiangqi/BoardView;->setPieceScale(F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private armClock()V
    .locals 2

    .line 1511
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->clockStarted:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    if-nez v0, :cond_1

    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1514
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v0, v0, Lcom/pikafish/xiangqi/Board;->side:C

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    .line 1515
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 1516
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    :cond_1
    :goto_0
    return-void
.end method

.method private backdrop()Landroid/graphics/drawable/Drawable;
    .locals 6

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "vimg/back.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 v2, 0x77

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    :cond_0
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0x131c2e

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object v1
.end method

.method private buildUi()V
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/pikafish/xiangqi/MainActivity;->startupPhase:Z

    .line 213
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 214
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-direct {v0}, Lcom/pikafish/xiangqi/MainActivity;->backdrop()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 215
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 217
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0xc

    .line 219
    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    const/16 v8, 0x10

    invoke-direct {v0, v8}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v7, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 220
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "pikafish\u8c61\u68cbv69\u6c99\u76d8"

    .line 224
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41a00000    # 20.0f

    const/4 v10, 0x2

    .line 225
    invoke-virtual {v4, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 226
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, -0x1

    .line 227
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->titleView:Landroid/widget/TextView;

    .line 230
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 231
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v13, 0x6

    .line 234
    invoke-direct {v0, v13}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const v14, -0x4ad2e1

    const v15, 0x800003

    .line 235
    invoke-direct {v0, v14, v15}, Lcom/pikafish/xiangqi/MainActivity;->makeTimerView(II)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lcom/pikafish/xiangqi/MainActivity;->redTimerView:Landroid/widget/TextView;

    const v14, -0xe4e4e5

    const v15, 0x800005

    .line 236
    invoke-direct {v0, v14, v15}, Lcom/pikafish/xiangqi/MainActivity;->makeTimerView(II)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lcom/pikafish/xiangqi/MainActivity;->blackTimerView:Landroid/widget/TextView;

    .line 237
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 239
    invoke-direct {v0, v13}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v2

    iput v2, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 240
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->redTimerView:Landroid/widget/TextView;

    invoke-virtual {v4, v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->blackTimerView:Landroid/widget/TextView;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    invoke-virtual {v3, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v2, Lcom/pikafish/xiangqi/BoardView;

    invoke-direct {v2, v0}, Lcom/pikafish/xiangqi/BoardView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    .line 246
    invoke-virtual {v2, v0}, Lcom/pikafish/xiangqi/BoardView;->setListener(Lcom/pikafish/xiangqi/BoardView$Listener;)V

    .line 247
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 249
    invoke-direct {v0, v13}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 250
    iget-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    .line 253
    invoke-virtual {v2, v10, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 254
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 255
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    const v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 256
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v2, v11, v4, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 257
    invoke-direct {v0, v3}, Lcom/pikafish/xiangqi/MainActivity;->addFlipRow(Landroid/widget/LinearLayout;)V

    .line 259
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v4, "\u65b0\u5c40"

    .line 261
    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    iput-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->newButton:Landroid/widget/Button;

    const-string v4, "\u6094\u68cb"

    .line 262
    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    iput-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->undoButton:Landroid/widget/Button;

    const-string v4, "\u5206\u6790\u5c40\u9762"

    .line 263
    invoke-direct {v0, v4}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    iput-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->analyzeButton:Landroid/widget/Button;

    .line 264
    iget-object v13, v0, Lcom/pikafish/xiangqi/MainActivity;->newButton:Landroid/widget/Button;

    iget-object v14, v0, Lcom/pikafish/xiangqi/MainActivity;->undoButton:Landroid/widget/Button;

    filled-new-array {v13, v14, v4}, [Landroid/widget/Button;

    move-result-object v4

    move v13, v11

    :goto_0
    const/4 v14, 0x3

    if-ge v13, v14, :cond_1

    .line 266
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2e

    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v14, v11, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v13, :cond_0

    .line 268
    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    iput v6, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 270
    :cond_0
    aget-object v6, v4, v13

    invoke-virtual {v2, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    const/16 v6, 0xa

    goto :goto_0

    .line 272
    :cond_1
    invoke-static {v0, v2}, Lcom/pikafish/xiangqi/SandboxUi;->setup(Lcom/pikafish/xiangqi/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 274
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 275
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 276
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 277
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 279
    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 280
    new-instance v6, Landroid/widget/CheckBox;

    invoke-direct {v6, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    const-string v13, "\u53cc\u5f15\u64ce\u5bf9\u6218"

    .line 281
    invoke-virtual {v6, v13}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 282
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v6, v10, v13}, Landroid/widget/CheckBox;->setTextSize(IF)V

    .line 283
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    invoke-virtual {v6, v9}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 284
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    new-instance v14, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v14, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v6, v14}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 289
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "\u5f15\u64ce\u8bbe\u7f6e"

    .line 291
    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    iput-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->settingsButton:Landroid/widget/Button;

    .line 292
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2a

    invoke-direct {v0, v14}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v6, v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v14, 0xa

    .line 293
    invoke-direct {v0, v14}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 294
    iget-object v14, v0, Lcom/pikafish/xiangqi/MainActivity;->settingsButton:Landroid/widget/Button;

    invoke-virtual {v2, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 298
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 300
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 302
    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 303
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "\u6267\u5b50\uff1a"

    .line 304
    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    invoke-virtual {v6, v10, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 306
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    new-instance v14, Landroid/widget/Spinner;

    invoke-direct {v14, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v14, v0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    .line 308
    new-instance v14, Landroid/widget/ArrayAdapter;

    sget-object v9, Lcom/pikafish/xiangqi/MainActivity;->SIDE_NAMES:[Ljava/lang/String;

    const v10, 0x1090008

    invoke-direct {v14, v0, v10, v9}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v9, 0x1090009

    .line 310
    invoke-virtual {v14, v9}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 311
    iget-object v9, v0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    invoke-virtual {v9, v14}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 312
    iget-object v9, v0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    iget-char v14, v0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    const/16 v10, 0x72

    if-ne v14, v10, :cond_2

    move v10, v11

    goto :goto_1

    :cond_2
    const/4 v10, 0x1

    :goto_1
    invoke-virtual {v9, v10, v11}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 313
    iget-object v9, v0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    new-instance v10, Lcom/pikafish/xiangqi/MainActivity$1;

    invoke-direct {v10, v0}, Lcom/pikafish/xiangqi/MainActivity$1;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 326
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u8fde\u7ebf\u4e0b\u68cb"

    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    new-instance v4, Lcom/pikafish/xiangqi/OnlineButtonClick;

    invoke-direct {v4, v0}, Lcom/pikafish/xiangqi/OnlineButtonClick;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 333
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 335
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 337
    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 338
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u601d\u8003\u65f6\u95f4\uff1a"

    .line 339
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x2

    .line 340
    invoke-virtual {v6, v8, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const v8, -0xa4c5e2

    .line 341
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 342
    new-instance v8, Landroid/widget/Spinner;

    invoke-direct {v8, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    .line 343
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyItems:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->clear()V

    .line 344
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyItems:Ljava/util/List;

    sget-object v9, Lcom/pikafish/xiangqi/MainActivity;->DIFFICULTY_NAMES:[Ljava/lang/String;

    invoke-static {v8, v9}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 345
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyItems:Ljava/util/List;

    const-string v9, "\u81ea\u5b9a\u4e49\u2026"

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    new-instance v8, Landroid/widget/ArrayAdapter;

    iget-object v9, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyItems:Ljava/util/List;

    const v10, 0x1090008

    invoke-direct {v8, v0, v10, v9}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyAdapter:Landroid/widget/ArrayAdapter;

    const v9, 0x1090009

    .line 348
    invoke-virtual {v8, v9}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 349
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    iget-object v9, v0, Lcom/pikafish/xiangqi/MainActivity;->difficultyAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v8, v9}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 350
    invoke-direct {v0}, Lcom/pikafish/xiangqi/MainActivity;->seedSpinner()V

    .line 368
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    iget-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "\u81ea\u5b9a\u4e49"

    .line 372
    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->makeSmallButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    iput-object v6, v0, Lcom/pikafish/xiangqi/MainActivity;->customTimeButton:Landroid/widget/Button;

    .line 373
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x48

    invoke-direct {v0, v8}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x28

    invoke-direct {v0, v9}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 374
    invoke-direct {v0, v12}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 375
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->customTimeButton:Landroid/widget/Button;

    new-instance v9, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v9, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    iget-object v8, v0, Lcom/pikafish/xiangqi/MainActivity;->customTimeButton:Landroid/widget/Button;

    invoke-virtual {v2, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->newButton:Landroid/widget/Button;

    new-instance v4, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v4, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 385
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->undoButton:Landroid/widget/Button;

    new-instance v4, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 386
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->analyzeButton:Landroid/widget/Button;

    new-instance v4, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v4, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    iget-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->settingsButton:Landroid/widget/Button;

    new-instance v4, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v2, "\u7740\u6cd5\u8bb0\u5f55"

    .line 389
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabelW(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    invoke-direct/range {p0 .. p0}, Lcom/pikafish/xiangqi/MainActivity;->createInfoText()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->movesView:Landroid/widget/TextView;

    .line 391
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 392
    iget-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->movesView:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x60

    .line 395
    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 394
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u5c40\u9762\u5206\u6790"

    .line 397
    invoke-direct {v0, v2}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabelW(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    invoke-direct/range {p0 .. p0}, Lcom/pikafish/xiangqi/MainActivity;->createInfoText()Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/pikafish/xiangqi/MainActivity;->analysisView:Landroid/widget/TextView;

    .line 399
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 400
    iget-object v4, v0, Lcom/pikafish/xiangqi/MainActivity;->analysisView:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x8c

    .line 403
    invoke-direct {v0, v6}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->setContentView(Landroid/view/View;)V

    .line 407
    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$3;

    invoke-direct {v1, v0}, Lcom/pikafish/xiangqi/MainActivity$3;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    iput-object v1, v0, Lcom/pikafish/xiangqi/MainActivity;->timerRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private cancelEngines()V
    .locals 4

    .line 744
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    const/4 v0, 0x0

    .line 745
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    .line 746
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 747
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngine:Lcom/pikafish/xiangqi/UciEngine;

    if-eqz v0, :cond_0

    .line 748
    invoke-virtual {v0}, Lcom/pikafish/xiangqi/UciEngine;->stopSearch()V

    .line 750
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngine:Lcom/pikafish/xiangqi/UciEngine;

    if-eqz v0, :cond_1

    .line 751
    invoke-virtual {v0}, Lcom/pikafish/xiangqi/UciEngine;->stopSearch()V

    .line 753
    :cond_1
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return-void
.end method

.method private checkGameOver()Z
    .locals 7

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1348
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->legalMoves()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 1351
    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v2, v0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-virtual {v0, v2}, Lcom/pikafish/xiangqi/Board;->isInCheck(C)Z

    move-result v0

    .line 1352
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v2, v2, Lcom/pikafish/xiangqi/Board;->side:C

    const-string v3, "\u7ea2\u65b9"

    const-string v4, "\u9ed1\u65b9"

    const/16 v5, 0x72

    if-ne v2, v5, :cond_2

    move-object v2, v3

    goto :goto_0

    :cond_2
    move-object v2, v4

    .line 1353
    :goto_0
    iget-object v6, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v6, v6, Lcom/pikafish/xiangqi/Board;->side:C

    if-ne v6, v5, :cond_3

    move-object v3, v4

    :cond_3
    if-eqz v0, :cond_4

    const-string v0, "\u88ab\u5c06\u6b7b"

    goto :goto_1

    :cond_4
    const-string v0, "\u65e0\u5b50\u53ef\u52a8"

    .line 1354
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u80dc\uff08"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    const/4 v0, 0x1

    .line 1355
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    .line 1356
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    .line 1357
    iput-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 1358
    iput-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    const-wide/16 v1, -0x1

    .line 1359
    iput-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 1360
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    .line 1361
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1362
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return v0
.end method

.method private static clampInt(III)I
    .locals 0

    .line 1676
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clampLong(JJJ)J
    .locals 0

    .line 1680
    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private clearSelection()V
    .locals 1

    const/4 v0, -0x1

    .line 1618
    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    .line 1619
    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    .line 1620
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private closeEngine(C)V
    .locals 4

    .line 688
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    const/16 v1, 0x72

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne p1, v1, :cond_0

    .line 690
    iput-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngine:Lcom/pikafish/xiangqi/UciEngine;

    .line 691
    iput-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->redReady:Z

    .line 692
    iput-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    goto :goto_0

    .line 694
    :cond_0
    iput-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngine:Lcom/pikafish/xiangqi/UciEngine;

    .line 695
    iput-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->blackReady:Z

    .line 696
    iput-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    :goto_0
    if-eqz v0, :cond_1

    .line 699
    invoke-virtual {v0}, Lcom/pikafish/xiangqi/UciEngine;->close()V

    :cond_1
    return-void
.end method

.method private confirmResetEngine(C)V
    .locals 3

    .line 1164
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1165
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u6062\u590d\u5185\u7f6e\u5f15\u64ce"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5c06\u5220\u9664\u8be5\u65b9\u5df2\u5bfc\u5165\u7684\u5f15\u64ce\u548c\u6743\u91cd\u6587\u4ef6\uff0c\u6062\u590d\u4f7f\u7528\u5185\u7f6e Pikafish\u3002"

    .line 1166
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/pikafish/xiangqi/MainActivity;C)V

    const-string p1, "\u6062\u590d"

    .line 1167
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 1168
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1169
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private copyAsset(Ljava/lang/String;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 615
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 616
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p2, 0x10000

    :try_start_1
    new-array p2, p2, [B

    .line 619
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 620
    invoke-virtual {v0, p2, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 622
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p2

    .line 615
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p2
.end method

.method private copyUri(Landroid/net/Uri;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1134
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 1135
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p1, :cond_2

    const/high16 p2, 0x10000

    :try_start_1
    new-array p2, p2, [B

    .line 1141
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 1142
    invoke-virtual {v0, p2, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1144
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p2

    goto :goto_1

    .line 1137
    :cond_2
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1134
    :goto_1
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw p2
.end method

.method private createInfoText()Landroid/widget/TextView;
    .locals 6

    .line 460
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x2

    .line 461
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0xd4d4d5

    .line 462
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, -0x209

    .line 463
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 v1, 0x8

    .line 464
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 465
    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v1, 0x1

    .line 466
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    return-object v0
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 1190
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1193
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1194
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1196
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1197
    invoke-static {v3}, Lcom/pikafish/xiangqi/MainActivity;->deleteRecursively(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1201
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static describe(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "\u672a\u77e5\u9519\u8bef"

    return-object p0

    .line 1695
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1696
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private difficultyMs()I
    .locals 2

    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    long-to-int v0, v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_0

    move v0, v1

    :cond_0
    const v1, 0x1d4c0

    if-le v0, v1, :cond_1

    move v0, v1

    :cond_1
    return v0
.end method

.method private doHumanMove(Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 0

    .line 1239
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->recordMove(Lcom/pikafish/xiangqi/Board$Move;)V

    .line 1240
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1241
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playMoveSound()V

    .line 1242
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->checkGameOver()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 1245
    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 471
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private engineFor(C)Lcom/pikafish/xiangqi/UciEngine;
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 559
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngine:Lcom/pikafish/xiangqi/UciEngine;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngine:Lcom/pikafish/xiangqi/UciEngine;

    :goto_0
    return-object p1
.end method

.method private engineInfo(C)Ljava/lang/String;
    .locals 4

    .line 767
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->isFailed(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u5f15\u64ce\u8bbe\u7f6e"

    goto :goto_0

    .line 769
    :cond_0
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u5df2\u5c31\u7eea"

    goto :goto_0

    .line 771
    :cond_1
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "\u52a0\u8f7d\u4e2d\u2026"

    goto :goto_0

    :cond_2
    const-string v0, "\u672a\u52a0\u8f7d"

    .line 776
    :goto_0
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->engineLabel(C)Ljava/lang/String;

    move-result-object v1

    .line 777
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->netLabel(C)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5f15\u64ce\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u6743\u91cd\uff1a"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u72b6\u6001\uff1a"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private engineLabel(C)Ljava/lang/String;
    .locals 2

    .line 541
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->enginePathPref(C)Ljava/lang/String;

    move-result-object v0

    .line 542
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "\u5185\u7f6e Pikafish"

    return-object p1

    :cond_0
    const/16 v1, 0x72

    if-ne p1, v1, :cond_1

    .line 545
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngineLabel:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineLabel:Ljava/lang/String;

    .line 546
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1
.end method

.method private enginePathPref(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 533
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEnginePath:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEnginePath:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method private ensureBundledNet()Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 603
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "pikafish.nnue"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 604
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "net.ok"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 605
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x989680

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    .line 606
    :cond_0
    invoke-direct {p0, v2, v0}, Lcom/pikafish/xiangqi/MainActivity;->copyAsset(Ljava/lang/String;Ljava/io/File;)V

    .line 607
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 608
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u65e0\u6cd5\u5199\u5165\u5f15\u64ce\u6807\u8bb0\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    return-object v0
.end method

.method private ensureSounds()V
    .locals 2

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundsLoaded:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundsLoaded:Z

    :try_start_0
    const-string v0, "sel.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->loadSoundAsset(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectSoundId:I

    const-string v0, "capture.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->loadSoundAsset(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->captureSoundId:I

    const-string v0, "check.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->loadSoundAsset(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->checkSoundId:I

    const-string v0, "move.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->loadSoundAsset(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->moveSoundId:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private fatalEngineError(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 730
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    .line 731
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    const-string v0, "\u5f15\u64ce\u4e0d\u53ef\u7528"

    .line 732
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 733
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 734
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 735
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5f15\u64ce\u521d\u59cb\u5316\u5931\u8d25"

    .line 736
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 737
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u786e\u5b9a"

    const/4 v1, 0x0

    .line 738
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 739
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method private formatAnalysis(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1704
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u6ca1\u6709\u5f97\u5230\u5206\u6790\u7ed3\u679c\u3002"

    return-object p1

    .line 1707
    :cond_0
    new-instance v0, Lcom/pikafish/xiangqi/Board;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/Board;-><init>()V

    .line 1708
    invoke-virtual {v0, p1}, Lcom/pikafish/xiangqi/Board;->loadFen(Ljava/lang/String;)V

    .line 1709
    iget-char p1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 1711
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/pikafish/xiangqi/UciEngine$Info;

    .line 1712
    iget v3, v3, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    .line 1714
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x72

    if-ne p1, v3, :cond_2

    const-string v3, "\u7ea2\u65b9"

    goto :goto_1

    :cond_2
    const-string v3, "\u9ed1\u65b9"

    .line 1715
    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u8d70\u68cb | \u5206\u6790\u6df1\u5ea6 "

    .line 1716
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1717
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/pikafish/xiangqi/UciEngine$Info;

    .line 1718
    iget v3, v2, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". \u8bc4\u5206 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1719
    invoke-static {v2, p1}, Lcom/pikafish/xiangqi/MainActivity;->scoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "   \u6df1\u5ea6 "

    .line 1720
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1721
    iget-object v2, v2, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/pikafish/xiangqi/MainActivity;->formatPv(Lcom/pikafish/xiangqi/Board;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1722
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "   "

    .line 1723
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1725
    :cond_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    const-string p1, "\u8bc4\u5206\u4ee5\u7ea2\u65b9\u89c6\u89d2\u663e\u793a"

    .line 1727
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1728
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static formatPv(Lcom/pikafish/xiangqi/Board;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 1732
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/Board;->copy()Lcom/pikafish/xiangqi/Board;

    move-result-object p0

    .line 1733
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\\s+"

    .line 1734
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 1735
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x4

    if-ge v5, v6, :cond_0

    goto :goto_1

    .line 1740
    :cond_0
    :try_start_0
    invoke-static {v4}, Lcom/pikafish/xiangqi/Board$Move;->parse(Ljava/lang/String;)Lcom/pikafish/xiangqi/Board$Move;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1744
    iget-object v7, p0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v8, v5, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    aget-object v7, v7, v8

    iget v8, v5, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    aget-char v7, v7, v8

    const/16 v8, 0x2e

    if-ne v7, v8, :cond_1

    goto :goto_1

    .line 1748
    :cond_1
    invoke-static {v7}, Lcom/pikafish/xiangqi/Board;->pieceName(C)C

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v7, 0x20

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    .line 1749
    invoke-virtual {v0, v4, v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/16 v8, 0x2d

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/16 v4, 0x3000

    .line 1750
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1751
    invoke-virtual {p0, v5}, Lcom/pikafish/xiangqi/Board;->applyMove(Lcom/pikafish/xiangqi/Board$Move;)C

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1753
    :catch_0
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatTime(J)Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x0

    .line 1563
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/32 v2, 0xea60

    .line 1564
    div-long v4, p0, v2

    .line 1565
    rem-long/2addr p0, v2

    long-to-double p0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v2

    cmp-long v0, v4, v0

    if-lez v0, :cond_0

    .line 1567
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%04.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1569
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1fs"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private hintTick()V
    .locals 10

    const-string v0, "PKQ"

    const-string v1, "T"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->hintFen:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    :cond_3
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->hintFen:Ljava/lang/String;

    iget-char v2, v0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v3

    if-nez v3, :cond_4

    return-void

    :cond_4
    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v3

    if-nez v3, :cond_5

    return-void

    :cond_5
    const/16 v4, 0x72

    if-ne v2, v4, :cond_6

    const/4 v0, 0x1

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    new-instance v4, Lcom/pikafish/xiangqi/HintListener;

    move-object v5, p0

    iget-wide v6, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    iget-object v8, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    move v9, v0

    invoke-direct/range {v4 .. v9}, Lcom/pikafish/xiangqi/HintListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;JLcom/pikafish/xiangqi/BoardView;Z)V

    move-object v8, v4

    move-object v4, v3

    move-object v5, v1

    const/16 v6, 0x258

    const/4 v7, 0x1

    const-string v0, "PKQ"

    const-string v1, "A"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {v4 .. v8}, Lcom/pikafish/xiangqi/UciEngine;->analyze(Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    return-void
.end method

.method private importFile(CZLandroid/net/Uri;)V
    .locals 8

    .line 1055
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    return-void

    .line 1058
    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    .line 1059
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    const/4 v0, 0x1

    .line 1060
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    .line 1061
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    if-eqz p2, :cond_1

    const-string v0, "\u5f15\u64ce"

    goto :goto_0

    :cond_1
    const-string v0, "\u6743\u91cd"

    .line 1062
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u5bfc\u5165"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1063
    invoke-direct {p0, p3}, Lcom/pikafish/xiangqi/MainActivity;->queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    .line 1065
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda16;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/pikafish/xiangqi/MainActivity;CZLandroid/net/Uri;Ljava/lang/String;)V

    const-string p1, "engine-import"

    invoke-direct {v0, v7, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1111
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private importSkinPic(Landroid/net/Uri;)V
    .locals 12

    :try_start_0
    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    move-object v6, p1

    const/4 v7, 0x0

    move-object v8, v7

    move-object v9, v7

    move-object v10, v7

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "_display_name"

    invoke-virtual {v11, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_0

    invoke-virtual {v11, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-virtual {v11}, Landroid/database/Cursor;->close()V

    :cond_1
    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_6

    const/16 v7, 0x2f

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    if-gez v7, :cond_2

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v6

    :cond_3
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/16 v7, 0x2e

    invoke-virtual {v0, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    if-lez v7, :cond_4

    const/4 v8, 0x0

    invoke-virtual {v0, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    invoke-static {v0}, Lcom/pikafish/xiangqi/CustomSkin;->normName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_6

    new-instance v3, Ljava/io/File;

    const-string v7, "skin"

    invoke-direct {v3, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5

    if-nez v5, :cond_6

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v7, 0x2000

    new-array v7, v7, [B

    :goto_1
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_5

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    :cond_5
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    :cond_6
    :goto_2
    return-void
.end method

.method private importSkinPics(Landroid/content/Intent;)V
    .locals 3

    :try_start_0
    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/CustomSkin;->importFrom(Landroid/content/Context;Landroid/content/Intent;)I

    move-result v0

    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->setCtx(Landroid/content/Context;)V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->reload()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->refreshSkinUi()V

    if-gtz v0, :cond_0

    const-string v1, "\u6ca1\u5bfc\u5165\u5230\u56fe\uff1a\u9009\u7684\u4e0d\u662f board/back/rk ra rb rn rr rc rp bk ba bb bn br bc bp \u4e4b\u4e00"

    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->toastShort(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5f20\uff0c\u6b63\u5728\u91cd\u65b0\u52a0\u8f7d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->toastShort(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method private initSound()V
    .locals 3

    .line 484
    :try_start_0
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v1, 0xe

    .line 485
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v1, 0x4

    .line 486
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 487
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 488
    new-instance v2, Landroid/media/SoundPool$Builder;

    invoke-direct {v2}, Landroid/media/SoundPool$Builder;-><init>()V

    .line 489
    invoke-virtual {v2, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v1

    .line 490
    invoke-virtual {v1, v0}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 491
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    .line 492
    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 493
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    const v1, 0x7f130000

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->moveSoundId:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 495
    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    :goto_0
    return-void
.end method

.method private isFailed(C)Z
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 567
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    :goto_0
    return p1
.end method

.method private isReady(C)Z
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 563
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redReady:Z

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackReady:Z

    :goto_0
    return p1
.end method

.method private static keyEngineLabel(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "red_engine_label"

    goto :goto_0

    :cond_0
    const-string p0, "black_engine_label"

    :goto_0
    return-object p0
.end method

.method private static keyEnginePath(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "red_engine_path"

    goto :goto_0

    :cond_0
    const-string p0, "black_engine_path"

    :goto_0
    return-object p0
.end method

.method private static keyNetLabel(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "red_net_label"

    goto :goto_0

    :cond_0
    const-string p0, "black_net_label"

    :goto_0
    return-object p0
.end method

.method private static keyNetPath(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "red_net_path"

    goto :goto_0

    :cond_0
    const-string p0, "black_net_path"

    :goto_0
    return-object p0
.end method

.method private synthetic lambda$addEngineSection$14(CLandroid/view/View;)V
    .locals 0

    const/4 p2, 0x1

    .line 911
    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->pickFile(CZ)V

    return-void
.end method

.method private synthetic lambda$addEngineSection$15(CLandroid/view/View;)V
    .locals 0

    const/4 p2, 0x0

    .line 912
    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->pickFile(CZ)V

    return-void
.end method

.method private synthetic lambda$addEngineSection$16(CLandroid/view/View;)V
    .locals 0

    .line 913
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->confirmResetEngine(C)V

    return-void
.end method

.method private synthetic lambda$buildUi$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 285
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-eq p2, p1, :cond_0

    .line 286
    invoke-direct {p0, p2}, Lcom/pikafish/xiangqi/MainActivity;->setEngineVsEngine(Z)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$buildUi$1(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x1

    .line 376
    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 377
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 378
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 379
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->showCustomTimeDialog()V

    return-void
.end method

.method private synthetic lambda$buildUi$2(Landroid/view/View;)V
    .locals 0

    .line 384
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->newGame()V

    return-void
.end method

.method private synthetic lambda$buildUi$3(Landroid/view/View;)V
    .locals 0

    .line 385
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->undo()V

    return-void
.end method

.method private synthetic lambda$buildUi$4(Landroid/view/View;)V
    .locals 0

    .line 386
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->startAnalysis()V

    return-void
.end method

.method private synthetic lambda$buildUi$5(Landroid/view/View;)V
    .locals 0

    .line 387
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->showEngineSettings()V

    return-void
.end method

.method private synthetic lambda$confirmResetEngine$20(CLandroid/content/DialogInterface;I)V
    .locals 0

    .line 1167
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->resetEngine(C)V

    return-void
.end method

.method private synthetic lambda$importFile$17(Ljava/lang/String;C)V
    .locals 3

    const/4 v0, 0x0

    .line 1093
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    .line 1094
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->loadEngineSettings()V

    .line 1095
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateEngineInfoViews()V

    .line 1096
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1097
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5bfc\u5165\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1098
    invoke-direct {p0, p2}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    .line 1099
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method private synthetic lambda$importFile$18(Ljava/lang/String;C)V
    .locals 2

    const/4 v0, 0x0

    .line 1104
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    .line 1105
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1107
    invoke-direct {p0, p2}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    .line 1108
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method private synthetic lambda$importFile$19(CZLandroid/net/Uri;Ljava/lang/String;)V
    .locals 5

    const-string v0, "engines/"

    .line 1067
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideFolder(C)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1068
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1069
    :cond_0
    new-instance p2, Ljava/io/IOException;

    const-string p3, "\u65e0\u6cd5\u521b\u5efa\u76ee\u5f55"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1071
    :cond_1
    :goto_0
    new-instance v0, Ljava/io/File;

    if-eqz p2, :cond_2

    const-string v2, "engine.bin"

    goto :goto_1

    :cond_2
    const-string v2, "net.nnue"

    :goto_1
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1072
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1073
    invoke-direct {p0, p3, v2}, Lcom/pikafish/xiangqi/MainActivity;->copyUri(Landroid/net/Uri;Ljava/io/File;)V

    if-eqz p2, :cond_4

    const/4 p3, 0x1

    .line 1075
    invoke-virtual {v2, p3, p3}, Ljava/io/File;->setExecutable(ZZ)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1078
    invoke-static {v2}, Lcom/pikafish/xiangqi/EngineFileChecker;->validate(Ljava/io/File;)V

    goto :goto_2

    .line 1076
    :cond_3
    new-instance p2, Ljava/io/IOException;

    const-string p3, "\u65e0\u6cd5\u8bbe\u7f6e\u5f15\u64ce\u6267\u884c\u6743\u9650"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1080
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_3

    .line 1081
    :cond_5
    new-instance p2, Ljava/io/IOException;

    const-string p3, "\u65e0\u6cd5\u8986\u76d6\u65e7\u6587\u4ef6"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1083
    :cond_6
    :goto_3
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 1086
    iget-object p3, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    if-eqz p2, :cond_7

    .line 1087
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyEnginePath(C)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyNetPath(C)Ljava/lang/String;

    move-result-object v1

    .line 1088
    :goto_4
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 1087
    invoke-interface {p3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    if-eqz p2, :cond_8

    .line 1089
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyEngineLabel(C)Ljava/lang/String;

    move-result-object p2

    goto :goto_5

    :cond_8
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyNetLabel(C)Ljava/lang/String;

    move-result-object p2

    :goto_5
    invoke-interface {p3, p2, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 1091
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1092
    new-instance p2, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0, p4, p1}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;C)V

    invoke-virtual {p0, p2}, Lcom/pikafish/xiangqi/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_6

    .line 1084
    :cond_9
    new-instance p2, Ljava/io/IOException;

    const-string p3, "\u65e0\u6cd5\u4fdd\u5b58\u6587\u4ef6"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p2

    .line 1102
    invoke-static {p2}, Lcom/pikafish/xiangqi/MainActivity;->describe(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p2

    .line 1103
    new-instance p3, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {p3, p0, p2, p1}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;C)V

    invoke-virtual {p0, p3}, Lcom/pikafish/xiangqi/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_6
    return-void
.end method

.method private synthetic lambda$initSound$6(Landroid/media/SoundPool;II)V
    .locals 0

    if-nez p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 492
    :goto_0
    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->soundReady:Z

    return-void
.end method

.method private synthetic lambda$prepareEngines$7(Ljava/lang/String;)V
    .locals 0

    .line 592
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->fatalEngineError(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$prepareEngines$8()V
    .locals 1

    const/16 v0, 0x72

    .line 596
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    const/16 v0, 0x62

    .line 597
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    return-void
.end method

.method private synthetic lambda$prepareEngines$9()V
    .locals 3

    .line 589
    :try_start_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->ensureBundledNet()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->bundledNet:Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 595
    new-instance v0, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    .line 591
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->describe(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u521d\u59cb\u5316\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 592
    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$requestHumanSide$10(CLandroid/content/DialogInterface;I)V
    .locals 0

    .line 825
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->applyHumanSide(C)V

    return-void
.end method

.method private synthetic lambda$requestHumanSide$11(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 827
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    iget-char p2, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    const/16 v0, 0x72

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    invoke-virtual {p1, p2, v1}, Landroid/widget/Spinner;->setSelection(IZ)V

    return-void
.end method

.method private synthetic lambda$showCustomTimeDialog$21(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 4

    const/4 p2, 0x1

    .line 1652
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, 0x3fb999999999999aL    # 0.1

    cmpg-double p1, v0, v2

    if-ltz p1, :cond_1

    const-wide v2, 0x4082c00000000000L    # 600.0

    cmpl-double p1, v0, v2

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    .line 1658
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    .line 1659
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "custom_move_time_ms"

    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    invoke-interface {p1, p3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1660
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->selectCustomDifficulty()V

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, "\u8bf7\u8f93\u5165 0.1 - 600 \u4e4b\u95f4\u7684\u79d2\u6570"

    .line 1654
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1655
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p1, "\u8bf7\u8f93\u5165\u6709\u6548\u6570\u5b57"

    .line 1662
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method private synthetic lambda$showCustomTimeDialog$22(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1666
    iget p1, p0, Lcom/pikafish/xiangqi/MainActivity;->lastDifficultyIndex:I

    const/4 p2, 0x4

    if-eq p1, p2, :cond_0

    const/4 p2, 0x1

    .line 1667
    iput-boolean p2, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 1668
    iget-object p2, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 1669
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    :cond_0
    return-void
.end method

.method private synthetic lambda$showEngineSettings$12(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 876
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->applyEngineTuning()V

    return-void
.end method

.method private synthetic lambda$showEngineSettings$13(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 880
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngineInfoView:Landroid/widget/TextView;

    .line 881
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineInfoView:Landroid/widget/TextView;

    .line 882
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redHashInput:Landroid/widget/EditText;

    .line 883
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreadsInput:Landroid/widget/EditText;

    .line 884
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHashInput:Landroid/widget/EditText;

    .line 885
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreadsInput:Landroid/widget/EditText;

    .line 886
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method private loadEngineSettings()V
    .locals 7

    .line 510
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "red_engine_path"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redEnginePath:Ljava/lang/String;

    .line 511
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "red_engine_label"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngineLabel:Ljava/lang/String;

    .line 512
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "red_net_path"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetPath:Ljava/lang/String;

    .line 513
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "red_net_label"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetLabel:Ljava/lang/String;

    .line 514
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black_engine_path"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEnginePath:Ljava/lang/String;

    .line 515
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black_engine_label"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineLabel:Ljava/lang/String;

    .line 516
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black_net_path"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetPath:Ljava/lang/String;

    .line 517
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black_net_label"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetLabel:Ljava/lang/String;

    .line 518
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "red_hash"

    const/16 v2, 0x20

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x10

    const/16 v3, 0x400

    invoke-static {v0, v1, v3}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    .line 519
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "red_threads"

    const/4 v5, 0x1

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v4, 0x8

    invoke-static {v0, v5, v4}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    .line 520
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "black_hash"

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0, v1, v3}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    .line 521
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black_threads"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0, v5, v4}, Lcom/pikafish/xiangqi/MainActivity;->clampInt(III)I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    return-void
.end method

.method private loadSoundAsset(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private makeButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 2

    .line 429
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 430
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 431
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    .line 432
    invoke-virtual {v0, p1, v1}, Landroid/widget/Button;->setTextSize(IF)V

    const/4 p1, -0x1

    .line 433
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const p1, -0x74a1cc

    .line 434
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-object v0
.end method

.method private makeNumberInput(I)Landroid/widget/EditText;
    .locals 2

    .line 963
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    .line 964
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 965
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 966
    invoke-virtual {v0, v1, p1}, Landroid/widget/EditText;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 967
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setGravity(I)V

    const/4 p1, 0x1

    .line 968
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    return-object v0
.end method

.method private makeSmallButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 439
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 440
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 441
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    .line 442
    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTextSize(IF)V

    const/4 v1, -0x1

    .line 443
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    const v1, -0x74a1cc

    .line 444
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v1, 0x6

    .line 445
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, p1, v1, p1}, Landroid/widget/Button;->setPadding(IIII)V

    return-object v0
.end method

.method private makeTimerView(II)Landroid/widget/TextView;
    .locals 4

    .line 417
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41500000    # 13.0f

    .line 418
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 419
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 420
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 421
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, -0x209

    .line 422
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 p1, 0x8

    .line 423
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, p2, v3, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 424
    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method private maybeStartEngineTurn()V
    .locals 4

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_0

    return-void

    .line 782
    :cond_0
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 785
    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v0, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 786
    iget-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    const-string v2, "\u5f15\u64ce\u52a0\u8f7d\u2026"

    const-string v3, "\u7b49\u5f85"

    if-eqz v1, :cond_4

    .line 787
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 788
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->startEngineTurn()V

    goto :goto_0

    .line 789
    :cond_2
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->isFailed(C)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 790
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5f15\u64ce\u4e0d\u53ef\u7528"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    goto :goto_0

    .line 792
    :cond_3
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 796
    :cond_4
    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne v0, v1, :cond_5

    .line 797
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->armClock()V

    .line 798
    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8f6e\u5230\u4f60\u8d70\u68cb\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void

    .line 801
    :cond_5
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 802
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->startEngineTurn()V

    goto :goto_1

    .line 803
    :cond_6
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->isFailed(C)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 804
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5f15\u64ce\u4e0d\u53ef\u7528\uff0c\u8bf7\u68c0\u67e5\u5f15\u64ce\u8bbe\u7f6e"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    goto :goto_1

    .line 806
    :cond_7
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    :cond_8
    :goto_1
    return-void
.end method

.method private netLabel(C)Ljava/lang/String;
    .locals 2

    .line 550
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->netPathPref(C)Ljava/lang/String;

    move-result-object v0

    .line 551
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x72

    if-ne p1, v1, :cond_0

    .line 552
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetLabel:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetLabel:Ljava/lang/String;

    .line 553
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1

    .line 555
    :cond_2
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->enginePathPref(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "\u5185\u7f6e NNUE"

    goto :goto_1

    :cond_3
    const-string p1, "\u672a\u8bbe\u7f6e\uff08\u9700\u5f15\u64ce\u81ea\u5e26\u7f51\u7edc\uff09"

    :goto_1
    return-object p1
.end method

.method private netPathPref(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 537
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->redNetPath:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackNetPath:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method private newGame()V
    .locals 1

    .line 1408
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    .line 1409
    new-instance v0, Lcom/pikafish/xiangqi/Board;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/Board;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    .line 1410
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 1411
    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    const/4 v0, 0x0

    .line 1412
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    const-string v0, ""

    .line 1413
    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    .line 1414
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1415
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->resetClock()V

    .line 1416
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1417
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateMoveList()V

    .line 1418
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1419
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method private onEngineError(CLjava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 704
    invoke-direct {p0, p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->setReady(CZ)V

    const/4 v1, 0x1

    .line 705
    invoke-direct {p0, p1, v1}, Lcom/pikafish/xiangqi/MainActivity;->setFailed(CZ)V

    .line 706
    iget-boolean v2, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-eqz v2, :cond_0

    iget-char v2, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    if-ne v2, p1, :cond_0

    .line 707
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    .line 708
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 710
    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateEngineInfoViews()V

    .line 711
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 712
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5f15\u64ce\u4e0d\u53ef\u7528"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    const/16 v0, 0x72

    if-ne p1, v0, :cond_1

    .line 713
    iget-boolean v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redErrorShown:Z

    goto :goto_0

    :cond_1
    iget-boolean v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackErrorShown:Z

    :goto_0
    if-nez v2, :cond_4

    .line 714
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    if-ne p1, v0, :cond_3

    .line 718
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redErrorShown:Z

    goto :goto_1

    .line 720
    :cond_3
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackErrorShown:Z

    .line 722
    :goto_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 723
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u5f15\u64ce\u9519\u8bef"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 724
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u786e\u5b9a"

    const/4 v0, 0x0

    .line 725
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 726
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_4
    :goto_2
    return-void
.end method

.method private onSandboxTap(II)V
    .locals 3

    iget-char v2, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    if-eqz v2, :cond_0

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v0, v0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v0, p1

    aput-char v2, v0, p2

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v0, v0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v0, p1

    aget-char v0, v0, p2

    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    if-ltz v1, :cond_3

    if-ne v1, p1, :cond_1

    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    if-ne v1, p2, :cond_1

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    :cond_1
    const/16 v2, 0x2e

    if-eq v0, v2, :cond_2

    invoke-static {v0}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v1, v1, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    aget-char v1, v1, v2

    invoke-static {v1}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v1

    if-ne v0, v1, :cond_2

    iput p1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    iput p2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playSelectSound()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    :cond_2
    new-instance v0, Lcom/pikafish/xiangqi/Board$Move;

    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->sandboxMove(Lcom/pikafish/xiangqi/Board$Move;)V

    return-void

    :cond_3
    const/16 v1, 0x2e

    if-ne v0, v1, :cond_4

    return-void

    :cond_4
    iput p1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    iput p2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playSelectSound()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void
.end method

.method private opponentSide()C
    .locals 2

    .line 811
    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    const/16 v1, 0x72

    if-ne v0, v1, :cond_0

    const/16 v1, 0x62

    :cond_0
    return v1
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 1685
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private pickFile(CZ)V
    .locals 2

    .line 1015
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    return-void

    .line 1018
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 1019
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    .line 1020
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x72

    if-ne p1, v1, :cond_2

    if-eqz p2, :cond_1

    const/16 p1, 0x65

    goto :goto_0

    :cond_1
    const/16 p1, 0x66

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    const/16 p1, 0xc9

    goto :goto_0

    :cond_3
    const/16 p1, 0xca

    .line 1028
    :goto_0
    :try_start_0
    invoke-virtual {p0, v0, p1}, Lcom/pikafish/xiangqi/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1030
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->describe(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668\uff1a"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method private pickSkinFiles()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x7c

    invoke-virtual {p0, v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string v0, "\u6253\u4e0d\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->toastShort(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private playAssetSound(Ljava/lang/String;)V
    .locals 13

    invoke-static {p0, p1}, Lcom/pikafish/xiangqi/Audio;->playExt(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v0, 0x2000

    new-array v4, v0, [B

    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    const/4 v0, 0x0

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_2
    iget-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPlayers:[Landroid/media/MediaPlayer;

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    const/4 v8, 0x4

    new-array v7, v8, [Landroid/media/MediaPlayer;

    iput-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPlayers:[Landroid/media/MediaPlayer;

    :goto_1
    iget v8, p0, Lcom/pikafish/xiangqi/MainActivity;->soundSlot:I

    aget-object v9, v7, v8

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/media/MediaPlayer;->release()V

    :cond_4
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    aput-object v0, v7, v8

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x4

    if-ge v8, v9, :cond_5

    const/4 v8, 0x0

    :cond_5
    iput v8, p0, Lcom/pikafish/xiangqi/MainActivity;->soundSlot:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method private playMoveSound()V
    .locals 2

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->saveTime()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playMoveSoundOrig()V

    return-void
.end method

.method private playMoveSoundOrig()V
    .locals 4

    const/16 v0, 0x2e

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    iget-char v0, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->captured:C

    :cond_0
    const/16 v1, 0x2e

    if-ne v0, v1, :cond_1

    const-string v0, "move.wav"

    goto :goto_0

    :cond_1
    const-string v0, "capture.wav"

    :goto_0
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->playAssetSound(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->isInCheck()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "check.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->playAssetSound(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private playSelectSound()V
    .locals 1

    const-string v0, "sel.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->playAssetSound(Ljava/lang/String;)V

    return-void
.end method

.method private playSoundId(I)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    if-gtz p1, :cond_0

    move v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private prepareEngines()V
    .locals 3

    .line 587
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    const-string v2, "engine-setup"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 599
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    const-string v0, "_display_name"

    .line 1115
    :try_start_0
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    .line 1117
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1118
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    .line 1120
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1121
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_2

    if-eqz v1, :cond_0

    .line 1126
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_1

    .line 1115
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0

    :cond_2
    if-eqz v1, :cond_3

    .line 1126
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1129
    :catch_0
    :cond_3
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p1, "engine-file"

    :cond_4
    return-object p1
.end method

.method private readDifficultyIndex()I
    .locals 8

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "diff.cfg"

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/MainActivity;->readIdxFrom(Ljava/io/File;)I

    move-result v0

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/MainActivity;->readIdxFrom(Ljava/io/File;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return v0

    :catch_0
    const/4 v0, 0x1

    return v0
.end method

.method private readIdxFrom(Ljava/io/File;)I
    .locals 6

    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v2, 0x10

    new-array v2, v2, [B

    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    if-lez v3, :cond_0

    new-instance v1, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_0

    const/4 v4, 0x4

    if-le v3, v4, :cond_0

    move v0, v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v0

    :catch_0
    const/4 v0, 0x1

    return v0
.end method

.method private recomputeClock()V
    .locals 6

    const-wide/16 v0, 0x0

    .line 1520
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    .line 1521
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    .line 1522
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    .line 1523
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    .line 1524
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    .line 1525
    iget-char v2, v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->side:C

    const/16 v3, 0x72

    if-ne v2, v3, :cond_0

    .line 1526
    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    iget-wide v4, v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    .line 1527
    iget-wide v1, v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    iput-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    goto :goto_0

    .line 1529
    :cond_0
    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    iget-wide v4, v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    .line 1530
    iget-wide v1, v1, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    iput-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1533
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    const-wide/16 v0, -0x1

    .line 1534
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 1535
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->clockStarted:Z

    .line 1536
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    return-void
.end method

.method private recordMove(Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 9

    .line 1367
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1368
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v2, v2, Lcom/pikafish/xiangqi/Board;->side:C

    .line 1369
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-wide/16 v4, 0x0

    if-nez v3, :cond_0

    .line 1370
    iget-char v6, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    if-ne v6, v2, :cond_0

    iget-wide v6, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    cmp-long v8, v6, v4

    if-lez v8, :cond_0

    sub-long v6, v0, v6

    .line 1371
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 1373
    :cond_0
    new-instance v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;-><init>(Lcom/pikafish/xiangqi/MainActivity$HistoryEntry-IA;)V

    .line 1374
    iput-char v2, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->side:C

    .line 1375
    iget-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v7, v7, Lcom/pikafish/xiangqi/Board;->grid:[[C

    iget v8, p1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    aget-object v7, v7, v8

    iget v8, p1, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    aget-char v7, v7, v8

    iput-char v7, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->piece:C

    .line 1376
    iget-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v7}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->fenBefore:Ljava/lang/String;

    .line 1377
    iput-object p1, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->move:Lcom/pikafish/xiangqi/Board$Move;

    .line 1378
    invoke-virtual {p1}, Lcom/pikafish/xiangqi/Board$Move;->uci()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->uci:Ljava/lang/String;

    .line 1379
    iput-wide v4, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    .line 1380
    iget-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v7, p1}, Lcom/pikafish/xiangqi/Board;->applyMove(Lcom/pikafish/xiangqi/Board$Move;)C

    move-result v7

    iput-char v7, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->captured:C

    iget-object v8, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    iget-char v7, v6, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->piece:C

    invoke-virtual {v8, v7, p1}, Lcom/pikafish/xiangqi/BoardView;->animateMove(CLcom/pikafish/xiangqi/Board$Move;)V

    .line 1381
    iget-object v7, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1382
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    const/4 p1, 0x1

    if-eqz v3, :cond_1

    .line 1384
    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->clockStarted:Z

    :cond_1
    const/16 v3, 0x72

    if-ne v2, v3, :cond_2

    .line 1388
    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    .line 1389
    iput-wide v4, p0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    goto :goto_0

    .line 1391
    :cond_2
    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    .line 1392
    iput-wide v4, p0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    .line 1394
    :goto_0
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v2, v2, Lcom/pikafish/xiangqi/Board;->side:C

    .line 1395
    iget-char v3, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    const/4 v4, 0x0

    if-ne v2, v3, :cond_3

    iget-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-eqz v3, :cond_5

    :cond_3
    invoke-direct {p0, v2}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_4
    move p1, v4

    :cond_5
    :goto_1
    if-eqz p1, :cond_6

    .line 1397
    iput-char v2, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    .line 1398
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    goto :goto_2

    .line 1400
    :cond_6
    iput-char v4, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    const-wide/16 v0, -0x1

    .line 1401
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 1403
    :goto_2
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    .line 1404
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateMoveList()V

    return-void
.end method

.method private refreshSkinUi()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->status()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->toastShort(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method private requestHumanSide(C)V
    .locals 2

    .line 815
    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne p1, v0, :cond_0

    return-void

    .line 818
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 819
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->applyHumanSide(C)V

    return-void

    .line 822
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5207\u6362\u6267\u5b50"

    .line 823
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5207\u6362\u6267\u5b50\u5c06\u5f00\u59cb\u65b0\u5bf9\u5c40\uff0c\u662f\u5426\u7ee7\u7eed\uff1f"

    .line 824
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/pikafish/xiangqi/MainActivity;C)V

    const-string p1, "\u5207\u6362"

    .line 825
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    const-string v1, "\u53d6\u6d88"

    .line 826
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 828
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private requestStoragePermission()V
    .locals 7

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    const-string v4, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x7a

    invoke-virtual {p0, v5, v6}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private resetClock()V
    .locals 3

    const-wide/16 v0, 0x0

    .line 1500
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    .line 1501
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    .line 1502
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    .line 1503
    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    const/4 v0, 0x0

    .line 1504
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    const-wide/16 v1, -0x1

    .line 1505
    iput-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    .line 1506
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->clockStarted:Z

    .line 1507
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateTimerLabels()V

    return-void
.end method

.method private resetEngine(C)V
    .locals 5

    .line 1173
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    .line 1174
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    .line 1175
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1176
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyEnginePath(C)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1177
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyEngineLabel(C)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1178
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyNetPath(C)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1179
    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->keyNetLabel(C)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1180
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1181
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->loadEngineSettings()V

    .line 1182
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideFolder(C)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "engines/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->deleteRecursively(Ljava/io/File;)V

    .line 1183
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateEngineInfoViews()V

    .line 1184
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1185
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V

    .line 1186
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method private restoreDifficultyOnResume()V
    .locals 0

    return-void
.end method

.method private sandboxMove(Lcom/pikafish/xiangqi/Board$Move;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->recordMove(Lcom/pikafish/xiangqi/Board$Move;)V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playMoveSound()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return-void
.end method

.method private saveTime()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "custom_move_time_ms"

    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private static scoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;
    .locals 4

    .line 1757
    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreType:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string p0, "\u2014"

    return-object p0

    :cond_0
    const-string v0, "mate"

    .line 1760
    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x72

    if-eqz v0, :cond_4

    .line 1761
    iget p0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreValue:I

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    neg-int p0, p0

    :goto_0
    const-string p1, " \u6b65\u6740"

    if-lez p0, :cond_2

    .line 1763
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u7ea2\u65b9 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    if-gez p0, :cond_3

    neg-int p0, p0

    .line 1766
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u9ed1\u65b9 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const-string p0, "\u6740\u68cb"

    return-object p0

    .line 1770
    :cond_4
    iget p0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->scoreValue:I

    if-ne p1, v1, :cond_5

    goto :goto_1

    :cond_5
    neg-int p0, p0

    .line 1771
    :goto_1
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v0, p0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%+.2f"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 450
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 451
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    .line 452
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 453
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, -0xa4c5e2

    .line 454
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0xc

    .line 455
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result p1

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private sectionLabelW(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private seedSpinner()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_2

    const-string v1, "custom_move_time_ms"

    const-wide/16 v2, 0x7d0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    long-to-int v2, v2

    const/16 v3, 0x64

    if-ge v2, v3, :cond_0

    move v2, v3

    :cond_0
    const v3, 0x1d4c0

    if-le v2, v3, :cond_1

    move v2, v3

    :cond_1
    int-to-long v3, v2

    iput-wide v3, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    return-void
.end method

.method private selectCustomDifficulty()V
    .locals 3

    const/4 v0, 0x1

    .line 1635
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 1636
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 1637
    iput-boolean v2, p0, Lcom/pikafish/xiangqi/MainActivity;->suppressDifficultyDialog:Z

    .line 1638
    iput v1, p0, Lcom/pikafish/xiangqi/MainActivity;->lastDifficultyIndex:I

    invoke-virtual {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->saveDifficultyIndex(I)V

    return-void
.end method

.method private setControlEnabled(Landroid/view/View;Z)V
    .locals 0

    .line 1613
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p2, 0x3ee66666    # 0.45f

    .line 1614
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private setEngineVsEngine(Z)V
    .locals 2

    .line 1249
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    .line 1250
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 1253
    :cond_0
    iput-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    .line 1254
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    .line 1255
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1256
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1257
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    if-eqz p1, :cond_1

    const-string p1, "\u53cc\u5f15\u64ce\u5bf9\u6218"

    .line 1259
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1260
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    goto :goto_1

    .line 1262
    :cond_1
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    .line 1263
    iget-boolean p1, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez p1, :cond_3

    .line 1264
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char p1, p1, Lcom/pikafish/xiangqi/Board;->side:C

    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne p1, v0, :cond_2

    .line 1265
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8f6e\u5230\u4f60\u8d70\u68cb\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff09"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1266
    :cond_2
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char p1, p1, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u5f15\u64ce\u601d\u8003\u4e2d\u2026"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1264
    :goto_0
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private setFailed(CZ)V
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 580
    iput-boolean p2, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    goto :goto_0

    .line 582
    :cond_0
    iput-boolean p2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    :goto_0
    return-void
.end method

.method private setReady(CZ)V
    .locals 1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_0

    .line 572
    iput-boolean p2, p0, Lcom/pikafish/xiangqi/MainActivity;->redReady:Z

    goto :goto_0

    .line 574
    :cond_0
    iput-boolean p2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackReady:Z

    :goto_0
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 1

    .line 475
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showCustomTimeDialog()V
    .locals 6

    .line 1642
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x2002

    .line 1643
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1644
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    long-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 1645
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1646
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u81ea\u5b9a\u4e49\u601d\u8003\u65f6\u95f4"

    .line 1647
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u8bf7\u8f93\u5165\u6bcf\u6b65\u641c\u7d22\u65f6\u95f4\uff08\u79d2\uff0c0.1 - 600\uff09"

    .line 1648
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1649
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/pikafish/xiangqi/MainActivity;Landroid/widget/EditText;)V

    const-string v0, "\u786e\u5b9a"

    .line 1650
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    const-string v2, "\u53d6\u6d88"

    .line 1665
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1672
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showEngineSettings()V
    .locals 5

    .line 847
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    return-void

    .line 850
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 853
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 854
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x12

    .line 855
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 857
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5bfc\u5165\u7684\u5f15\u64ce\u9700\u4e3a Android ARM64 \u53ef\u6267\u884c\u6587\u4ef6\uff08ELF PIE\uff09\uff0c\u6743\u91cd\u6587\u4ef6\u901a\u5e38\u4e3a .nnue\u3002\u6587\u4ef6\u4f1a\u4fdd\u5b58\u5230\u5e94\u7528\u79c1\u6709\u76ee\u5f55\uff0c\u91cd\u542f\u540e\u4ecd\u7136\u6709\u6548\u3002\u54c8\u5e0c\u8303\u56f4 16-1024 MB\uff0c\u7ebf\u7a0b\u6570\u8303\u56f4 1-8\u3002"

    .line 858
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x2

    .line 861
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0x94a4b6

    .line 862
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 863
    invoke-direct {p0, v3}, Lcom/pikafish/xiangqi/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 864
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 865
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->addTimeRow(Landroid/widget/LinearLayout;)V

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->addSizeSliders(Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/AnimSettings;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/Audio;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/SkinSettings;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/CalSettings;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    const/16 v1, 0x72

    .line 866
    invoke-direct {p0, v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->addEngineSection(Landroid/widget/LinearLayout;C)V

    const/16 v1, 0x62

    .line 867
    invoke-direct {p0, v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->addEngineSection(Landroid/widget/LinearLayout;C)V

    .line 869
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 870
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 873
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5f15\u64ce\u8bbe\u7f6e"

    .line 874
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 875
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    const-string v2, "\u4fdd\u5b58\u5e76\u5e94\u7528"

    .line 876
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    .line 877
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 878
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    .line 879
    new-instance v1, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/pikafish/xiangqi/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 888
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static sideFolder(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "red"

    goto :goto_0

    :cond_0
    const-string p0, "black"

    :goto_0
    return-object p0
.end method

.method private static sideName(C)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x72

    if-ne p0, v0, :cond_0

    const-string p0, "\u7ea2\u65b9"

    goto :goto_0

    :cond_0
    const-string p0, "\u9ed1\u65b9"

    :goto_0
    return-object p0
.end method

.method private sizeLabelText(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private startAnalysis()V
    .locals 11

    .line 1450
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->opponentSide()C

    move-result v4

    .line 1451
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_2

    invoke-direct {p0, v4}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1454
    :cond_0
    invoke-direct {p0, v4}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v8

    if-nez v8, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 1458
    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    const/4 v0, 0x0

    .line 1459
    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 1460
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    .line 1461
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1462
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1463
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    const-string v0, "\u5206\u6790\u4e2d\u2026"

    .line 1464
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1465
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v9

    .line 1466
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v6, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 1467
    new-instance v10, Lcom/pikafish/xiangqi/MainActivity$6;

    move-object v0, v10

    move-object v1, p0

    move-object v5, v8

    move-object v7, v9

    invoke-direct/range {v0 .. v7}, Lcom/pikafish/xiangqi/MainActivity$6;-><init>(Lcom/pikafish/xiangqi/MainActivity;JCLcom/pikafish/xiangqi/UciEngine;CLjava/lang/String;)V

    const/16 v0, 0x9c4

    const/4 v1, 0x3

    invoke-virtual {v8, v9, v0, v1, v10}, Lcom/pikafish/xiangqi/UciEngine;->analyze(Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private startEngine(C)V
    .locals 8

    .line 626
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    .line 627
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->enginePathPref(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 628
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->enginePathPref(C)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 629
    :cond_0
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libpikafish.so"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v3, v1

    .line 631
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->netPathPref(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 632
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->netPathPref(C)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    :cond_2
    :goto_1
    move-object v4, v1

    goto :goto_2

    .line 636
    :cond_3
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->bundledNet:Ljava/io/File;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 638
    :goto_2
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    .line 639
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u627e\u4e0d\u5230\u5f15\u64ce\u6587\u4ef6\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->onEngineError(CLjava/lang/String;)V

    return-void

    :cond_4
    if-eqz v4, :cond_5

    .line 642
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_5

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u627e\u4e0d\u5230\u6743\u91cd\u6587\u4ef6\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->onEngineError(CLjava/lang/String;)V

    return-void

    .line 647
    :cond_5
    new-instance v2, Lcom/pikafish/xiangqi/UciEngine;

    invoke-direct {v2}, Lcom/pikafish/xiangqi/UciEngine;-><init>()V

    const/16 v0, 0x72

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    .line 649
    iput-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngine:Lcom/pikafish/xiangqi/UciEngine;

    .line 650
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redReady:Z

    .line 651
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redFailed:Z

    .line 652
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redErrorShown:Z

    goto :goto_3

    .line 654
    :cond_6
    iput-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngine:Lcom/pikafish/xiangqi/UciEngine;

    .line 655
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackReady:Z

    .line 656
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackFailed:Z

    .line 657
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackErrorShown:Z

    .line 659
    :goto_3
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateEngineInfoViews()V

    if-ne p1, v0, :cond_7

    .line 661
    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->redThreads:I

    goto :goto_4

    :cond_7
    iget v1, p0, Lcom/pikafish/xiangqi/MainActivity;->blackThreads:I

    :goto_4
    move v5, v1

    if-ne p1, v0, :cond_8

    .line 662
    iget v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redHash:I

    goto :goto_5

    :cond_8
    iget v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackHash:I

    :goto_5
    move v6, v0

    new-instance v7, Lcom/pikafish/xiangqi/MainActivity$4;

    invoke-direct {v7, p0, p1, v2}, Lcom/pikafish/xiangqi/MainActivity$4;-><init>(Lcom/pikafish/xiangqi/MainActivity;CLcom/pikafish/xiangqi/UciEngine;)V

    .line 660
    invoke-virtual/range {v2 .. v7}, Lcom/pikafish/xiangqi/UciEngine;->start(Ljava/lang/String;Ljava/lang/String;IILcom/pikafish/xiangqi/UciEngine$Listener;)V

    return-void
.end method

.method private startEngineTurn()V
    .locals 10

    .line 1272
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 1275
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v5, v0, Lcom/pikafish/xiangqi/Board;->side:C

    .line 1276
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_1

    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne v5, v0, :cond_1

    .line 1277
    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8f6e\u5230\u4f60\u8d70\u68cb\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void

    .line 1280
    :cond_1
    invoke-direct {p0, v5}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1281
    invoke-direct {p0, v5}, Lcom/pikafish/xiangqi/MainActivity;->isFailed(C)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v5}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5f15\u64ce\u4e0d\u53ef\u7528"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1282
    :cond_2
    invoke-static {v5}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7b49\u5f85"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u5f15\u64ce\u52a0\u8f7d\u2026"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1281
    :goto_0
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void

    .line 1285
    :cond_3
    invoke-direct {p0, v5}, Lcom/pikafish/xiangqi/MainActivity;->engineFor(C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    if-nez v0, :cond_4

    return-void

    .line 1289
    :cond_4
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->armClock()V

    const/4 v1, 0x1

    .line 1290
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    .line 1291
    iput-char v5, p0, Lcom/pikafish/xiangqi/MainActivity;->busySide:C

    .line 1292
    iget-wide v1, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    .line 1293
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1294
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1295
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1296
    invoke-static {v5}, Lcom/pikafish/xiangqi/MainActivity;->sideName(C)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u5f15\u64ce\u601d\u8003\u4e2d\u2026"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1298
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v1}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->difficultyMs()I

    move-result v8

    new-instance v9, Lcom/pikafish/xiangqi/MainActivity$5;

    move-object v1, v9

    move-object v2, p0

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/pikafish/xiangqi/MainActivity$5;-><init>(Lcom/pikafish/xiangqi/MainActivity;JCLcom/pikafish/xiangqi/UciEngine;)V

    invoke-virtual {v0, v7, v8, v9}, Lcom/pikafish/xiangqi/UciEngine;->search(Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private titleProbe(Ljava/lang/String;I)V
    .locals 3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pikafish\u8c61\u68cbv69 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->titleView:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private static toastShort(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private undo()V
    .locals 7

    .line 1423
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 1426
    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    .line 1427
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    iget-char v0, v0, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->side:C

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    .line 1428
    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_0
    const/4 v1, 0x0

    const/4 v3, 0x0

    move v4, v1

    move-object v5, v3

    :goto_1
    if-ge v4, v0, :cond_2

    .line 1431
    iget-object v5, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v2

    invoke-interface {v5, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    if-nez v5, :cond_3

    return-void

    .line 1436
    :cond_3
    new-instance v0, Lcom/pikafish/xiangqi/Board;

    invoke-direct {v0}, Lcom/pikafish/xiangqi/Board;-><init>()V

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    .line 1437
    iget-object v4, v5, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->fenBefore:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/pikafish/xiangqi/Board;->loadFen(Ljava/lang/String;)V

    .line 1438
    iput-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    const-string v0, ""

    .line 1439
    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    .line 1440
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    iget-object v3, v0, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->move:Lcom/pikafish/xiangqi/Board$Move;

    :goto_2
    iput-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    .line 1441
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1442
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->recomputeClock()V

    .line 1443
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 1444
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateMoveList()V

    .line 1445
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    .line 1446
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    :cond_5
    :goto_3
    return-void
.end method

.method private updateBoard()V
    .locals 6

    .line 1577
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    iget v3, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    iget-object v4, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    iget-object v5, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    invoke-virtual/range {v0 .. v5}, Lcom/pikafish/xiangqi/BoardView;->setState(Lcom/pikafish/xiangqi/Board;IILjava/util/List;Lcom/pikafish/xiangqi/Board$Move;)V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->hintTick()V

    return-void
.end method

.method private updateControls()V
    .locals 5

    .line 1598
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1599
    :goto_0
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->newButton:Landroid/widget/Button;

    iget-boolean v4, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    xor-int/2addr v4, v2

    invoke-direct {p0, v3, v4}, Lcom/pikafish/xiangqi/MainActivity;->setControlEnabled(Landroid/view/View;Z)V

    .line 1600
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->undoButton:Landroid/widget/Button;

    iget-boolean v4, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-direct {p0, v3, v4}, Lcom/pikafish/xiangqi/MainActivity;->setControlEnabled(Landroid/view/View;Z)V

    .line 1601
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->analyzeButton:Landroid/widget/Button;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->opponentSide()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->isReady(C)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    invoke-direct {p0, v3, v0}, Lcom/pikafish/xiangqi/MainActivity;->setControlEnabled(Landroid/view/View;Z)V

    .line 1602
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->settingsButton:Landroid/widget/Button;

    iget-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    xor-int/2addr v3, v2

    invoke-direct {p0, v0, v3}, Lcom/pikafish/xiangqi/MainActivity;->setControlEnabled(Landroid/view/View;Z)V

    .line 1603
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->customTimeButton:Landroid/widget/Button;

    iget-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    xor-int/2addr v3, v2

    invoke-direct {p0, v0, v3}, Lcom/pikafish/xiangqi/MainActivity;->setControlEnabled(Landroid/view/View;Z)V

    .line 1604
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    iget-boolean v3, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    xor-int/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1605
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_3

    move v1, v2

    .line 1606
    :cond_3
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 1607
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3ee66666    # 0.45f

    if-eqz v1, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v4

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAlpha(F)V

    .line 1608
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    iget-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 1609
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->strengthSpinner:Landroid/widget/Spinner;

    iget-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-eqz v1, :cond_5

    move v3, v4

    :cond_5
    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setAlpha(F)V

    return-void
.end method

.method private updateEngineInfoViews()V
    .locals 2

    .line 757
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->redEngineInfoView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/16 v1, 0x72

    .line 758
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->engineInfo(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 760
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->blackEngineInfoView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/16 v1, 0x62

    .line 761
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->engineInfo(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private updateMoveList()V
    .locals 9

    .line 1581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 1582
    :goto_0
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1583
    iget-object v3, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;

    .line 1584
    div-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    .line 1585
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%3d"

    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1586
    iget-char v4, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->side:C

    const/16 v5, 0x72

    if-ne v4, v5, :cond_0

    const-string v4, ". "

    goto :goto_1

    :cond_0
    const-string v4, "\u2026 "

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1587
    iget-char v4, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->side:C

    if-ne v4, v5, :cond_1

    const-string v4, "\u7ea2\u65b9 "

    goto :goto_2

    :cond_1
    const-string v4, "\u9ed1\u65b9 "

    :goto_2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v4, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->piece:C

    .line 1588
    invoke-static {v4}, Lcom/pikafish/xiangqi/Board;->pieceName(C)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->uci:Ljava/lang/String;

    const/4 v5, 0x2

    .line 1589
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->uci:Ljava/lang/String;

    const/4 v6, 0x4

    .line 1590
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v5, v3, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;->moveMs:J

    long-to-double v5, v5

    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double/2addr v5, v7

    .line 1591
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "  %.1fs"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    .line 1592
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1594
    :cond_2
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->movesView:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateTimerLabels()V
    .locals 17

    move-object/from16 v0, p0

    .line 1540
    iget-object v1, v0, Lcom/pikafish/xiangqi/MainActivity;->redTimerView:Landroid/widget/TextView;

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/pikafish/xiangqi/MainActivity;->blackTimerView:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 1543
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1546
    iget-char v3, v0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    const/16 v4, 0x62

    const/16 v5, 0x72

    const-wide/16 v6, 0x0

    if-ne v3, v5, :cond_1

    iget-wide v8, v0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    cmp-long v10, v8, v6

    if-lez v10, :cond_1

    sub-long/2addr v1, v8

    .line 1547
    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    move-wide v15, v1

    move-wide v1, v6

    move-wide v6, v15

    goto :goto_0

    :cond_1
    if-ne v3, v4, :cond_2

    .line 1548
    iget-wide v8, v0, Lcom/pikafish/xiangqi/MainActivity;->currentMoveStartMs:J

    cmp-long v3, v8, v6

    if-lez v3, :cond_2

    sub-long/2addr v1, v8

    .line 1549
    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_2
    move-wide v1, v6

    .line 1551
    :goto_0
    iget-char v3, v0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    if-ne v3, v5, :cond_3

    move-wide v8, v6

    goto :goto_1

    :cond_3
    iget-wide v8, v0, Lcom/pikafish/xiangqi/MainActivity;->redLastMoveMs:J

    :goto_1
    if-ne v3, v4, :cond_4

    move-wide v10, v1

    goto :goto_2

    .line 1552
    :cond_4
    iget-wide v10, v0, Lcom/pikafish/xiangqi/MainActivity;->blackLastMoveMs:J

    .line 1553
    :goto_2
    iget-wide v12, v0, Lcom/pikafish/xiangqi/MainActivity;->redTotalMs:J

    add-long/2addr v12, v6

    .line 1554
    iget-wide v6, v0, Lcom/pikafish/xiangqi/MainActivity;->blackTotalMs:J

    add-long/2addr v6, v1

    .line 1556
    iget-object v1, v0, Lcom/pikafish/xiangqi/MainActivity;->redTimerView:Landroid/widget/TextView;

    const-string v2, "\u672c\u6b65 "

    const-string v14, "\u4e0a\u6b65 "

    if-ne v3, v5, :cond_5

    move-object v3, v2

    goto :goto_3

    :cond_5
    move-object v3, v14

    .line 1557
    :goto_3
    invoke-static {v8, v9}, Lcom/pikafish/xiangqi/MainActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v13}, Lcom/pikafish/xiangqi/MainActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "\u7ea2\u65b9 "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\u603b "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1556
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1558
    iget-object v1, v0, Lcom/pikafish/xiangqi/MainActivity;->blackTimerView:Landroid/widget/TextView;

    iget-char v5, v0, Lcom/pikafish/xiangqi/MainActivity;->timingSide:C

    if-ne v5, v4, :cond_6

    goto :goto_4

    :cond_6
    move-object v2, v14

    .line 1559
    :goto_4
    invoke-static {v10, v11}, Lcom/pikafish/xiangqi/MainActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v7}, Lcom/pikafish/xiangqi/MainActivity;->formatTime(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u9ed1\u65b9 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1558
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    :goto_5
    return-void
.end method

.method private whiteCheckBox()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngineBox:Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

.method private whiteMarks()V
    .locals 3

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->whiteCheckBox()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->whiteSpinner()V

    return-void
.end method

.method private whiteSpinner()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sideSpinner:Landroid/widget/Spinner;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance v2, Lcom/pikafish/xiangqi/WhiteSelectedRunnable;

    invoke-direct {v2, v0}, Lcom/pikafish/xiangqi/WhiteSelectedRunnable;-><init>(Landroid/widget/Spinner;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method


# virtual methods
.method public applyRestoredDifficulty()V
    .locals 0

    return-void
.end method

.method public clearSandboxBoard()V
    .locals 6

    const/4 v0, 0x0

    const/16 v1, 0xa

    const/16 v5, 0x2e

    :goto_0
    if-ge v0, v1, :cond_1

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v2, v2, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v2, v2, v0

    const/4 v3, 0x0

    const/16 v4, 0x9

    :goto_1
    if-ge v3, v4, :cond_0

    aput-char v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    return-void
.end method

.method public makeSandboxButton()Landroid/widget/Button;
    .locals 2

    const-string v0, "\u6c99\u76d8"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxButton:Landroid/widget/Button;

    return-object v0
.end method

.method public maybeShowCustomTimeDialog()V
    .locals 1

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->skipRestoreDialog:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->skipRestoreDialog:Z

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->showCustomTimeDialog()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1036
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x7c

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-direct {p0, p3}, Lcom/pikafish/xiangqi/MainActivity;->importSkinPics(Landroid/content/Intent;)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    .line 1037
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_5

    :cond_2
    const/4 p2, 0x1

    const/4 v0, 0x0

    const/16 v1, 0x65

    if-eq p1, v1, :cond_7

    const/16 v2, 0x66

    if-ne p1, v2, :cond_3

    goto :goto_2

    :cond_3
    const/16 v1, 0xc9

    if-eq p1, v1, :cond_5

    const/16 v2, 0xca

    if-ne p1, v2, :cond_4

    goto :goto_0

    :cond_4
    return-void

    :cond_5
    :goto_0
    if-ne p1, v1, :cond_6

    goto :goto_1

    :cond_6
    move p2, v0

    :goto_1
    const/16 p1, 0x62

    goto :goto_4

    :cond_7
    :goto_2
    if-ne p1, v1, :cond_8

    goto :goto_3

    :cond_8
    move p2, v0

    :goto_3
    const/16 p1, 0x72

    .line 1051
    :goto_4
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/pikafish/xiangqi/MainActivity;->importFile(CZLandroid/net/Uri;)V

    :cond_9
    :goto_5
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 160
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->setCtx(Landroid/content/Context;)V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->mkAppDir()V

    .line 161
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const-string p1, "pikafish_engine_settings"

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p0, p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 164
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->loadEngineSettings()V

    .line 165
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "human_side"

    const-string v1, "r"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "b"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x62

    goto :goto_0

    :cond_0
    const/16 p1, 0x72

    :goto_0
    iput-char p1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    .line 166
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "custom_move_time_ms"

    const-wide/16 v1, 0x7d0

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v5, 0x64

    const-wide/32 v7, 0x927c0

    invoke-static/range {v3 .. v8}, Lcom/pikafish/xiangqi/MainActivity;->clampLong(JJJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->customMoveTimeMs:J

    .line 168
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->buildUi()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->applySavedScales()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->whiteMarks()V

    .line 169
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->initSound()V

    invoke-static {p0}, Lcom/pikafish/xiangqi/Audio;->load(Landroid/content/Context;)V

    .line 170
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->resetClock()V

    .line 171
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    .line 172
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateMoveList()V

    .line 173
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    const-string p1, "\u6b63\u5728\u51c6\u5907\u5f15\u64ce\u2026"

    .line 174
    invoke-direct {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 175
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->prepareEngines()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v11

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v10, -0x1

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v9}, Lcom/pikafish/xiangqi/MainActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .line 197
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity;->generation:J

    .line 198
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/16 v0, 0x72

    .line 199
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    const/16 v0, 0x62

    .line 200
    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->closeEngine(C)V

    .line 201
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    .line 203
    iput-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->soundPool:Landroid/media/SoundPool;

    .line 205
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 189
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timerRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 190
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 192
    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->saveTime()V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 v0, 0x7a

    if-ne p1, v0, :cond_1

    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->setCtx(Landroid/content/Context;)V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->reload()V

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->updateStatus()V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->status()Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->openAppSettings()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 180
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 181
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timerRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 182
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 183
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->timerHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->timerRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->restoreDifficultyOnResume()V

    :try_start_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->setCtx(Landroid/content/Context;)V

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->mkAppDir()V

    sget-boolean v0, Lcom/pikafish/xiangqi/MainActivity;->permAsked:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/pikafish/xiangqi/MainActivity;->permAsked:Z

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->requestStoragePermission()V

    :cond_1
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->reload()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method public onSizeSlider(II)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->prefs:Landroid/content/SharedPreferences;

    add-int/lit8 v2, p2, 0x41

    if-nez p1, :cond_0

    int-to-float v3, v2

    const v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->setBoardScale(F)V

    iget-object v6, p0, Lcom/pikafish/xiangqi/MainActivity;->sizeBoardLabel:Landroid/widget/TextView;

    const-string v4, "\u68cb\u76d8\u5927\u5c0f"

    const-string v5, "size_board_pct"

    goto :goto_0

    :cond_0
    int-to-float v3, v2

    const v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/pikafish/xiangqi/BoardView;->setPieceScale(F)V

    iget-object v6, p0, Lcom/pikafish/xiangqi/MainActivity;->sizePieceLabel:Landroid/widget/TextView;

    const-string v4, "\u68cb\u5b50\u5927\u5c0f"

    const-string v5, "size_piece_pct"

    :goto_0
    if-eqz v6, :cond_1

    invoke-direct {p0, v4, v2}, Lcom/pikafish/xiangqi/MainActivity;->sizeLabelText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    return-void
.end method

.method public onSquareTap(II)V
    .locals 3

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/pikafish/xiangqi/MainActivity;->onSandboxTap(II)V

    return-void

    .line 1210
    :cond_0
    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->importing:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->busy:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-char v0, v0, Lcom/pikafish/xiangqi/Board;->side:C

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 1213
    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    iget-object v0, v0, Lcom/pikafish/xiangqi/Board;->grid:[[C

    aget-object v0, v0, p1

    aget-char v0, v0, p2

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_4

    .line 1214
    invoke-static {v0}, Lcom/pikafish/xiangqi/Board;->colorOf(C)C

    move-result v0

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity;->humanSide:C

    if-ne v0, v1, :cond_4

    .line 1215
    iput p1, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    .line 1216
    iput p2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->playSelectSound()V

    .line 1217
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1218
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->legalMoves()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/pikafish/xiangqi/Board$Move;

    .line 1219
    iget v2, v1, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    if-ne v2, p1, :cond_2

    iget v2, v1, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    if-ne v2, p2, :cond_2

    .line 1220
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1223
    :cond_3
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    .line 1226
    :cond_4
    iget v0, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedR:I

    if-ltz v0, :cond_6

    .line 1227
    new-instance v1, Lcom/pikafish/xiangqi/Board$Move;

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->selectedC:I

    invoke-direct {v1, v0, v2, p1, p2}, Lcom/pikafish/xiangqi/Board$Move;-><init>(IIII)V

    .line 1228
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity;->legalForSelected:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1229
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1230
    invoke-direct {p0, v1}, Lcom/pikafish/xiangqi/MainActivity;->doHumanMove(Lcom/pikafish/xiangqi/Board$Move;)V

    return-void

    .line 1233
    :cond_5
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    .line 1234
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    :cond_6
    :goto_1
    return-void
.end method

.method public openAppSettings()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const-string v0, "\u5728\u300c\u6743\u9650\u300d\u91cc\u6253\u5f00\u300c\u5b58\u50a8\u300d\u5f00\u5173\uff0c\u7136\u540e\u8fd4\u56de"

    invoke-static {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->toastShort(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method public openSandboxEditor(I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSandboxBoard()V

    goto :goto_0

    :cond_0
    const/16 v0, 0x2e

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    :goto_0
    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->showEditor(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void
.end method

.method public playProbeBeep()V
    .locals 2

    :try_start_0
    const-string v0, "check.wav"

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->playAssetSound(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method public reloadSkin()V
    .locals 3

    invoke-static {p0}, Lcom/pikafish/xiangqi/CustomSkin;->setCtx(Landroid/content/Context;)V

    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->reload()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->refreshSkinUi()V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->pickSkinFiles()V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->refreshSkinUi()V

    return-void

    :catch_0
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->refreshSkinUi()V

    return-void
.end method

.method public sandboxEditorAction(I)V
    .locals 3

    const/16 v0, 0xe

    if-lt p1, v0, :cond_3

    if-eq p1, v0, :cond_0

    const/16 v0, 0xf

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_2

    const/4 v0, 0x0

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->hideEditor(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    const/16 v1, 0x72

    iput-char v1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    const/16 v1, 0x62

    iput-char v1, v0, Lcom/pikafish/xiangqi/Board;->side:C

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    return-void

    :cond_2
    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->hideEditor(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->sandboxExit()V

    return-void

    :cond_3
    const-string v0, "ABCKNPRabcknpr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    return-void
.end method

.method public sandboxEnter()V
    .locals 4

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    const/4 v0, 0x0

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/Board;->fen()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxFen:Ljava/lang/String;

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHist:I

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxLast:Lcom/pikafish/xiangqi/Board$Move;

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->engineVsEngine:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/pikafish/xiangqi/MainActivity;->setEngineVsEngine(Z)V

    :cond_1
    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->cancelEngines()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxButton:Landroid/widget/Button;

    if-eqz v0, :cond_2

    const-string v1, "\u9000\u51fa\u6c99\u76d8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public sandboxExit()V
    .locals 4

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    iput-char v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHeld:C

    :goto_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxHist:I

    if-le v1, v2, :cond_1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxFen:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity;->board:Lcom/pikafish/xiangqi/Board;

    invoke-virtual {v1, v0}, Lcom/pikafish/xiangqi/Board;->loadFen(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxLast:Lcom/pikafish/xiangqi/Board$Move;

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->lastMove:Lcom/pikafish/xiangqi/Board$Move;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->gameOver:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->resultText:Ljava/lang/String;

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->clearSelection()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateBoard()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateMoveList()V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->updateControls()V

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandboxButton:Landroid/widget/Button;

    if-eqz v0, :cond_3

    const-string v1, "\u6c99\u76d8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    invoke-static {p0}, Lcom/pikafish/xiangqi/SandboxUi;->hideEditor(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->maybeStartEngineTurn()V

    return-void
.end method

.method public sandboxPlace(I)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/pikafish/xiangqi/MainActivity;->openSandboxEditor(I)V

    return-void
.end method

.method public saveDifficultyFromSelection(I)V
    .locals 2

    return-void
.end method

.method public saveDifficultyIndex(I)V
    .locals 6

    :try_start_0
    if-ltz p1, :cond_2

    const/4 v0, 0x4

    if-le p1, v0, :cond_2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-boolean v1, p0, Lcom/pikafish/xiangqi/MainActivity;->userPickedDifficulty:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity;->readDifficultyIndex()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_0
    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    :cond_1
    const-string v2, "diff.cfg"

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    return-void
.end method

.method public showSandboxPalette()V
    .locals 5

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->sandboxEnter()V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7f16\u8f91\u68cb\u5c40"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x2

    new-array v1, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u64e6\u9664\u8fd9\u4e00\u683c"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\u6e05\u7a7a\u68cb\u76d8"

    aput-object v3, v1, v2

    new-instance v4, Lcom/pikafish/xiangqi/SandboxPieceListener;

    invoke-direct {v4, p0}, Lcom/pikafish/xiangqi/SandboxPieceListener;-><init>(Lcom/pikafish/xiangqi/MainActivity;)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public toggleSandbox()V
    .locals 3

    iget-boolean v0, p0, Lcom/pikafish/xiangqi/MainActivity;->sandbox:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->sandboxExit()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/pikafish/xiangqi/MainActivity;->sandboxEnter()V

    return-void
.end method

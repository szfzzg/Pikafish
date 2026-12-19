.class public final Lcom/pikafish/xiangqi/HintListener;
.super Ljava/lang/Object;
.source "HintListener.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;


# instance fields
.field private final gen:J

.field private final host:Lcom/pikafish/xiangqi/MainActivity;

.field private final red:Z

.field private final view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;JLcom/pikafish/xiangqi/BoardView;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/HintListener;->host:Lcom/pikafish/xiangqi/MainActivity;

    iput-wide p2, p0, Lcom/pikafish/xiangqi/HintListener;->gen:J

    iput-object p4, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    iput-boolean p5, p0, Lcom/pikafish/xiangqi/HintListener;->red:Z

    return-void
.end method


# virtual methods
.method public onDone(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 8

    const-string v0, "PKQ"

    const-string v1, "I"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    if-nez v0, :cond_pvok

    const-string v1, "PKQIV"

    const-string v2, "NULL"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_pvok
    const-string v1, "PKQIV"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Lcom/pikafish/xiangqi/Board$Move;->parse(Ljava/lang/String;)Lcom/pikafish/xiangqi/Board$Move;

    move-result-object v0

    const-string v1, "PKQ"

    const-string v2, "IO"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/pikafish/xiangqi/HintListener;->host:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    iget-wide v4, p0, Lcom/pikafish/xiangqi/HintListener;->gen:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    const-string v1, "PKQ"

    const-string v2, "IG"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_0
    const-string v1, "PKQ"

    const-string v2, "IX"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    iget v2, v0, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    iget v3, v0, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    iget v4, v0, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    iget v5, v0, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    iget-boolean v6, p0, Lcom/pikafish/xiangqi/HintListener;->red:Z

    invoke-virtual/range {v1 .. v6}, Lcom/pikafish/xiangqi/BoardView;->setHint(IIIIZ)V

    return-void
.end method

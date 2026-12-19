.class Lcom/pikafish/xiangqi/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/MainActivity;->startAnalysis()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pikafish/xiangqi/MainActivity;

.field final synthetic val$analysisSide:C

.field final synthetic val$engine:Lcom/pikafish/xiangqi/UciEngine;

.field final synthetic val$fen:Ljava/lang/String;

.field final synthetic val$gen:J

.field final synthetic val$side:C


# direct methods
.method constructor <init>(Lcom/pikafish/xiangqi/MainActivity;JCLcom/pikafish/xiangqi/UciEngine;CLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1467
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iput-wide p2, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$gen:J

    iput-char p4, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$analysisSide:C

    iput-object p5, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    iput-char p6, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$side:C

    iput-object p7, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$fen:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)V"
        }
    .end annotation

    .line 1479
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$analysisSide:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1482
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fputbusy(Lcom/pikafish/xiangqi/MainActivity;Z)V

    .line 1483
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fputbusySide(Lcom/pikafish/xiangqi/MainActivity;C)V

    .line 1484
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateControls(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 1485
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetanalysisView(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$fen:Ljava/lang/String;

    invoke-static {v1, v2, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mformatAnalysis(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1486
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgameOver(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1487
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetresultText(Lcom/pikafish/xiangqi/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$msetStatus(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 1489
    :cond_1
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 4

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-object v0, v0, Lcom/pikafish/xiangqi/MainActivity;->boardView:Lcom/pikafish/xiangqi/BoardView;

    iget-object v1, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/BoardView;->setHintUci(Ljava/lang/String;)V

    .line 1470
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$analysisSide:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1473
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$6;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetanalysisView(Lcom/pikafish/xiangqi/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    iget-char v2, p0, Lcom/pikafish/xiangqi/MainActivity$6;->val$side:C

    .line 1474
    invoke-static {p1, v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$smscoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5206\u6790\u4e2d\u2026\n\u6df1\u5ea6 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  \u8bc4\u5206 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1473
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

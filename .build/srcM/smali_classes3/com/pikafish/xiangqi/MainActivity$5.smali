.class Lcom/pikafish/xiangqi/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$MoveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/MainActivity;->startEngineTurn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pikafish/xiangqi/MainActivity;

.field final synthetic val$engine:Lcom/pikafish/xiangqi/UciEngine;

.field final synthetic val$gen:J

.field final synthetic val$side:C


# direct methods
.method constructor <init>(Lcom/pikafish/xiangqi/MainActivity;JCLcom/pikafish/xiangqi/UciEngine;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1298
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iput-wide p2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$gen:J

    iput-char p4, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    iput-object p5, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBest(Ljava/lang/String;)V
    .locals 12

    .line 1310
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 1313
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetboardView(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/BoardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/BoardView;->clearHint()V

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fputbusy(Lcom/pikafish/xiangqi/MainActivity;Z)V

    .line 1314
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fputbusySide(Lcom/pikafish/xiangqi/MainActivity;C)V

    .line 1315
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgameOver(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1316
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateControls(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void

    :cond_1
    const-string v0, "(none)"

    .line 1319
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "0000"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1327
    :cond_2
    :try_start_0
    invoke-static {p1}, Lcom/pikafish/xiangqi/Board$Move;->parse(Ljava/lang/String;)Lcom/pikafish/xiangqi/Board$Move;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1332
    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetboard(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/Board;

    move-result-object v1

    invoke-virtual {v1}, Lcom/pikafish/xiangqi/Board;->legalMoves()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1333
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5f15\u64ce\u8fd4\u56de\u4e86\u975e\u6cd5\u7740\u6cd5\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V

    return-void

    .line 1336
    :cond_3
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1, v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mrecordMove(Lcom/pikafish/xiangqi/MainActivity;Lcom/pikafish/xiangqi/Board$Move;)V

    .line 1337
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateBoard(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 1338
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mplayMoveSound(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 1339
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mcheckGameOver(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 1342
    :cond_4
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void

    .line 1329
    :catch_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u65e0\u6cd5\u89e3\u6790\u5f15\u64ce\u7740\u6cd5\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V

    return-void

    .line 1320
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mcheckGameOver(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 1321
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    const-string v1, "\u5f15\u64ce\u6ca1\u6709\u8fd4\u56de\u53ef\u8d70\u7684\u7740\u6cd5\u3002"

    invoke-static {p1, v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 12

    const-string v0, "PKQ"

    const-string v1, "5"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v4, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    const-string v0, "PKQ5V"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x4

    if-lt v5, v6, :cond_1

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :try_start_0
    invoke-static {v4}, Lcom/pikafish/xiangqi/Board$Move;->parse(Ljava/lang/String;)Lcom/pikafish/xiangqi/Board$Move;

    move-result-object v4

    const-string v0, "PKQ"

    const-string v1, "5O"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v5, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v5}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetboardView(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/BoardView;

    move-result-object v5

    iget v6, v4, Lcom/pikafish/xiangqi/Board$Move;->fc:I

    iget v7, v4, Lcom/pikafish/xiangqi/Board$Move;->fr:I

    iget v8, v4, Lcom/pikafish/xiangqi/Board$Move;->tc:I

    iget v9, v4, Lcom/pikafish/xiangqi/Board$Move;->tr:I

    iget-char v10, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    const/16 v11, 0x72

    if-ne v10, v11, :cond_0

    const/4 v10, 0x1

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    invoke-virtual/range {v5 .. v10}, Lcom/pikafish/xiangqi/BoardView;->setHint(IIIIZ)V

    goto :goto_1

    :catch_0
    const-string v0, "PKQ"

    const-string v1, "5X"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1301
    :cond_1
    :goto_1
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_2

    goto :goto_2

    .line 1304
    :cond_2
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-static {v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$smsideName(C)Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->depth:I

    iget-char v3, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    .line 1305
    invoke-static {p1, v3}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$smscoreText(Lcom/pikafish/xiangqi/UciEngine$Info;C)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u601d\u8003\u4e2d\u2026 \u6df1\u5ea6 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  \u8bc4\u5206 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1304
    invoke-static {v0, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$msetStatus(Lcom/pikafish/xiangqi/MainActivity;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method

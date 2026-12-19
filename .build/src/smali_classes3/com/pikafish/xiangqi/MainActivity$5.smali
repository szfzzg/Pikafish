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

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x4

    if-lt v9, v10, :cond_0

    const/4 v9, 0x0

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x61

    if-lt v9, v10, :cond_0

    const/16 v10, 0x69

    if-le v9, v10, :cond_1

    :cond_0
    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetboardView(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/BoardView;

    move-result-object v2

    iget-char v8, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    const/4 v9, 0x0

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v9, 0x61

    sub-int/2addr v3, v9

    const/4 v9, 0x1

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v9, 0x30

    sub-int/2addr v4, v9

    const/4 v9, 0x2

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v9, 0x61

    sub-int/2addr v5, v9

    const/4 v9, 0x3

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v9, 0x30

    sub-int/2addr v6, v9

    const/16 v9, 0x72

    if-ne v8, v9, :cond_2

    const/4 v7, 0x1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_0
    if-ne v3, v5, :cond_3

    if-ne v4, v6, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual/range {v2 .. v7}, Lcom/pikafish/xiangqi/BoardView;->setHint(IIIIZ)V

    .line 1310
    :goto_1
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_4

    goto/16 :goto_3

    .line 1313
    :cond_4
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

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

    if-eqz v0, :cond_5

    .line 1316
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateControls(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void

    :cond_5
    const-string v0, "(none)"

    .line 1319
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "0000"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    .line 1327
    :cond_6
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

    if-nez v1, :cond_7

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
    :cond_7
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

    if-eqz p1, :cond_8

    return-void

    .line 1342
    :cond_8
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
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mcheckGameOver(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 1321
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    const-string v1, "\u5f15\u64ce\u6ca1\u6709\u8fd4\u56de\u53ef\u8d70\u7684\u7740\u6cd5\u3002"

    invoke-static {p1, v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V

    :cond_a
    :goto_3
    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 12

    nop

    iget-object v4, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    iget-object v5, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v5}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetboardView(Lcom/pikafish/xiangqi/MainActivity;)Lcom/pikafish/xiangqi/BoardView;

    move-result-object v5

    iget-char v6, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-virtual {v5, v4, v6}, Lcom/pikafish/xiangqi/BoardView;->setHintUci(Ljava/lang/String;C)V

    .line 1301
    iget-wide v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$gen:J

    iget-object v2, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetgeneration(Lcom/pikafish/xiangqi/MainActivity;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$5;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$5;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1304
    :cond_0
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

    :cond_1
    :goto_0
    return-void
.end method

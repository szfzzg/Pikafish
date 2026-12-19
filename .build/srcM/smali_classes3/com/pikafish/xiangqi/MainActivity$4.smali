.class Lcom/pikafish/xiangqi/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/MainActivity;->startEngine(C)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pikafish/xiangqi/MainActivity;

.field final synthetic val$engine:Lcom/pikafish/xiangqi/UciEngine;

.field final synthetic val$side:C


# direct methods
.method constructor <init>(Lcom/pikafish/xiangqi/MainActivity;CLcom/pikafish/xiangqi/UciEngine;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iput-char p2, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    iput-object p3, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 3

    .line 678
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    return-void

    .line 681
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$msetReady(Lcom/pikafish/xiangqi/MainActivity;CZ)V

    .line 682
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    invoke-static {v0, v1, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$monEngineError(Lcom/pikafish/xiangqi/MainActivity;CLjava/lang/String;)V

    return-void
.end method

.method public onReady()V
    .locals 3

    .line 666
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mengineFor(Lcom/pikafish/xiangqi/MainActivity;C)Lcom/pikafish/xiangqi/UciEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$engine:Lcom/pikafish/xiangqi/UciEngine;

    if-eq v0, v1, :cond_0

    return-void

    .line 669
    :cond_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$msetReady(Lcom/pikafish/xiangqi/MainActivity;CZ)V

    .line 670
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    iget-char v1, p0, Lcom/pikafish/xiangqi/MainActivity$4;->val$side:C

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$msetFailed(Lcom/pikafish/xiangqi/MainActivity;CZ)V

    .line 671
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateEngineInfoViews(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 672
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateControls(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 673
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mmaybeStartEngineTurn(Lcom/pikafish/xiangqi/MainActivity;)V

    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$4;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mhintTick(Lcom/pikafish/xiangqi/MainActivity;)V

    return-void
.end method

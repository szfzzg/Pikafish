.class Lcom/pikafish/xiangqi/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/MainActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pikafish/xiangqi/MainActivity;


# direct methods
.method constructor <init>(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    .line 407
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$3;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 410
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$3;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mupdateTimerLabels(Lcom/pikafish/xiangqi/MainActivity;)V

    .line 411
    iget-object v0, p0, Lcom/pikafish/xiangqi/MainActivity$3;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {v0}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgettimerHandler(Lcom/pikafish/xiangqi/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

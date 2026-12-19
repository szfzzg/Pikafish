.class Lcom/pikafish/xiangqi/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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

    .line 313
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$1;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-nez p3, :cond_0

    const/16 p1, 0x72

    goto :goto_0

    :cond_0
    const/16 p1, 0x62

    .line 317
    :goto_0
    iget-object p2, p0, Lcom/pikafish/xiangqi/MainActivity$1;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgethumanSide(Lcom/pikafish/xiangqi/MainActivity;)C

    move-result p2

    if-eq p1, p2, :cond_1

    iget-object p2, p0, Lcom/pikafish/xiangqi/MainActivity$1;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetengineVsEngine(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/pikafish/xiangqi/MainActivity$1;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p2}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetimporting(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 318
    iget-object p2, p0, Lcom/pikafish/xiangqi/MainActivity$1;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p2, p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mrequestHumanSide(Lcom/pikafish/xiangqi/MainActivity;C)V

    :cond_1
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

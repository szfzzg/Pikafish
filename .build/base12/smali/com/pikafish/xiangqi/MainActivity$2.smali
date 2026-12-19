.class Lcom/pikafish/xiangqi/MainActivity$2;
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

    .line 351
    iput-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$2;->this$0:Lcom/pikafish/xiangqi/MainActivity;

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

    .line 354
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$2;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fgetsuppressDifficultyDialog(Lcom/pikafish/xiangqi/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x4

    if-ne p3, p1, :cond_1

    .line 358
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$2;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$mshowCustomTimeDialog(Lcom/pikafish/xiangqi/MainActivity;)V

    goto :goto_0

    .line 360
    :cond_1
    iget-object p1, p0, Lcom/pikafish/xiangqi/MainActivity$2;->this$0:Lcom/pikafish/xiangqi/MainActivity;

    invoke-static {p1, p3}, Lcom/pikafish/xiangqi/MainActivity;->-$$Nest$fputlastDifficultyIndex(Lcom/pikafish/xiangqi/MainActivity;I)V

    :goto_0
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

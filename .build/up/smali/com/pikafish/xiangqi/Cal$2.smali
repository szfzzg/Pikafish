.class Lcom/pikafish/xiangqi/Cal$2;
.super Ljava/lang/Object;
.source "Cal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/Cal;->scrollToBoard(Landroid/widget/LinearLayout;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$board:Landroid/view/View;

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/widget/ScrollView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 318
    iput-object p1, p0, Lcom/pikafish/xiangqi/Cal$2;->val$board:Landroid/view/View;

    iput-object p2, p0, Lcom/pikafish/xiangqi/Cal$2;->val$sv:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 321
    const/4 v0, 0x2

    :try_start_0
    new-array v1, v0, [I

    .line 322
    new-array v0, v0, [I

    .line 323
    iget-object v2, p0, Lcom/pikafish/xiangqi/Cal$2;->val$board:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 324
    iget-object v2, p0, Lcom/pikafish/xiangqi/Cal$2;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->getLocationInWindow([I)V

    .line 325
    const/4 v2, 0x1

    aget v1, v1, v2

    aget v0, v0, v2

    sub-int/2addr v1, v0

    .line 326
    iget-object v0, p0, Lcom/pikafish/xiangqi/Cal$2;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v1, p0, Lcom/pikafish/xiangqi/Cal$2;->val$sv:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/pikafish/xiangqi/Cal;->access$000(Landroid/content/Context;I)I

    move-result v1

    sub-int/2addr v2, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->smoothScrollTo(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    goto :goto_0

    .line 327
    :catchall_0
    move-exception v0

    .line 329
    :goto_0
    return-void
.end method

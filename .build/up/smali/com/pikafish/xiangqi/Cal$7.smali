.class Lcom/pikafish/xiangqi/Cal$7;
.super Ljava/lang/Object;
.source "Cal.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/Cal;->build(Landroid/content/Context;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 435
    iput-object p1, p0, Lcom/pikafish/xiangqi/Cal$7;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 437
    iget-object p1, p0, Lcom/pikafish/xiangqi/Cal$7;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/pikafish/xiangqi/Cal;->reset(Landroid/content/Context;)V

    .line 438
    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {p1}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    .line 439
    :cond_0
    return-void
.end method

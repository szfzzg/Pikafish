.class Lcom/pikafish/xiangqi/Cal$3;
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

.field final synthetic val$part:I


# direct methods
.method constructor <init>(ILandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 378
    iput p1, p0, Lcom/pikafish/xiangqi/Cal$3;->val$part:I

    iput-object p2, p0, Lcom/pikafish/xiangqi/Cal$3;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 380
    iget p1, p0, Lcom/pikafish/xiangqi/Cal$3;->val$part:I

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/pikafish/xiangqi/Cal$3;->val$c:Landroid/content/Context;

    invoke-static {p1, v0, v1}, Lcom/pikafish/xiangqi/Cal;->nudge(IILandroid/content/Context;)V

    .line 381
    return-void
.end method

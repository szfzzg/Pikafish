.class Lcom/pikafish/xiangqi/Cal$6;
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

    .line 420
    iput-object p1, p0, Lcom/pikafish/xiangqi/Cal$6;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 422
    sget-boolean p1, Lcom/pikafish/xiangqi/Cal;->grid:Z

    xor-int/lit8 p1, p1, 0x1

    sput-boolean p1, Lcom/pikafish/xiangqi/Cal;->grid:Z

    .line 423
    iget-object p1, p0, Lcom/pikafish/xiangqi/Cal$6;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/pikafish/xiangqi/Cal;->save(Landroid/content/Context;)V

    .line 424
    invoke-static {}, Lcom/pikafish/xiangqi/Cal;->access$100()V

    .line 426
    :try_start_0
    invoke-static {}, Lcom/pikafish/xiangqi/CustomSkin;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 428
    goto :goto_0

    .line 427
    :catchall_0
    move-exception p1

    .line 429
    :goto_0
    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/pikafish/xiangqi/CustomSkin;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {p1}, Lcom/pikafish/xiangqi/BoardView;->invalidate()V

    .line 430
    :cond_0
    return-void
.end method

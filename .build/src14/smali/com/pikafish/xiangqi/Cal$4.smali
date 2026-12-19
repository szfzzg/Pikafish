.class Lcom/pikafish/xiangqi/Cal$4;
.super Ljava/lang/Object;
.source "Cal.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 389
    iput p1, p0, Lcom/pikafish/xiangqi/Cal$4;->val$part:I

    iput-object p2, p0, Lcom/pikafish/xiangqi/Cal$4;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 391
    if-nez p3, :cond_0

    return-void

    .line 392
    :cond_0
    iget p1, p0, Lcom/pikafish/xiangqi/Cal$4;->val$part:I

    invoke-static {p1, p2}, Lcom/pikafish/xiangqi/Cal;->valueOf(II)F

    move-result p2

    iget-object p3, p0, Lcom/pikafish/xiangqi/Cal$4;->val$c:Landroid/content/Context;

    invoke-static {p1, p2, p3}, Lcom/pikafish/xiangqi/Cal;->set(IFLandroid/content/Context;)V

    .line 393
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 396
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 399
    return-void
.end method

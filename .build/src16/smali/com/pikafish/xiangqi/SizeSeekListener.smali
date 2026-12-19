.class public Lcom/pikafish/xiangqi/SizeSeekListener;
.super Ljava/lang/Object;
.source "SizeSeekListener.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private final a:Lcom/pikafish/xiangqi/MainActivity;

.field private final w:I


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/SizeSeekListener;->a:Lcom/pikafish/xiangqi/MainActivity;

    iput p2, p0, Lcom/pikafish/xiangqi/SizeSeekListener;->w:I

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/pikafish/xiangqi/SizeSeekListener;->a:Lcom/pikafish/xiangqi/MainActivity;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/pikafish/xiangqi/SizeSeekListener;->w:I

    invoke-virtual {v0, v1, p2}, Lcom/pikafish/xiangqi/MainActivity;->onSizeSlider(II)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

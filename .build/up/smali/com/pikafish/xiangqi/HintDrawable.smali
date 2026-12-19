.class public Lcom/pikafish/xiangqi/HintDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HintDrawable.java"


# instance fields
.field private final view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/BoardView;)V
    .locals 0

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/HintDrawable;->view:Lcom/pikafish/xiangqi/BoardView;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    const-string v0, "PKQ"

    const-string v1, "G"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v1, -0xff0100

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/pikafish/xiangqi/HintDrawable;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v0, p1}, Lcom/pikafish/xiangqi/BoardView;->drawHintOverlay(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

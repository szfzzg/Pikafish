.class public Lcom/pikafish/xiangqi/FlipButtonClick;
.super Ljava/lang/Object;
.source "FlipButtonClick.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final b:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/BoardView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/FlipButtonClick;->b:Lcom/pikafish/xiangqi/BoardView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/pikafish/xiangqi/FlipButtonClick;->b:Lcom/pikafish/xiangqi/BoardView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/BoardView;->toggleFlipped()V

    :cond_0
    return-void
.end method

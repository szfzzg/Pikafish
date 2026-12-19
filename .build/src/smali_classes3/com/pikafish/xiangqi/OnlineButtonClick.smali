.class public final Lcom/pikafish/xiangqi/OnlineButtonClick;
.super Ljava/lang/Object;
.source "OnlineButtonClick.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Lcom/pikafish/xiangqi/MainActivity;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/OnlineButtonClick;->activity:Lcom/pikafish/xiangqi/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/pikafish/xiangqi/OnlineButtonClick;->activity:Lcom/pikafish/xiangqi/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/feisha/chesshelper/MainActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

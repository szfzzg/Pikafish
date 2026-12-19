.class public final Lcom/pikafish/xiangqi/SandboxButtonListener;
.super Ljava/lang/Object;
.source "SandboxButtonListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private final activity:Lcom/pikafish/xiangqi/MainActivity;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/SandboxButtonListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/pikafish/xiangqi/SandboxButtonListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/MainActivity;->toggleSandbox()V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    iget-object v0, p0, Lcom/pikafish/xiangqi/SandboxButtonListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/MainActivity;->showSandboxPalette()V

    const/4 v0, 0x1

    return v0
.end method

.class public final Lcom/pikafish/xiangqi/SandboxEditorListener;
.super Ljava/lang/Object;
.source "SandboxEditorListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Lcom/pikafish/xiangqi/MainActivity;

.field private final code:I


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/SandboxEditorListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    iput p2, p0, Lcom/pikafish/xiangqi/SandboxEditorListener;->code:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/pikafish/xiangqi/SandboxEditorListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    iget v1, p0, Lcom/pikafish/xiangqi/SandboxEditorListener;->code:I

    invoke-virtual {v0, v1}, Lcom/pikafish/xiangqi/MainActivity;->sandboxEditorAction(I)V

    return-void
.end method

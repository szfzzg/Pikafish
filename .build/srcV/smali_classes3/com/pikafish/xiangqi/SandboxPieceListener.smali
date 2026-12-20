.class public final Lcom/pikafish/xiangqi/SandboxPieceListener;
.super Ljava/lang/Object;
.source "SandboxPieceListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final activity:Lcom/pikafish/xiangqi/MainActivity;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/SandboxPieceListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object v0, p0, Lcom/pikafish/xiangqi/SandboxPieceListener;->activity:Lcom/pikafish/xiangqi/MainActivity;

    invoke-virtual {v0, p2}, Lcom/pikafish/xiangqi/MainActivity;->sandboxPlace(I)V

    return-void
.end method

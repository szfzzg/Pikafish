.class Lcom/pikafish/xiangqi/Audio$1;
.super Ljava/lang/Object;
.source "Audio.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/Audio;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V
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

    .line 193
    iput-object p1, p0, Lcom/pikafish/xiangqi/Audio$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 195
    iget-object p1, p0, Lcom/pikafish/xiangqi/Audio$1;->val$c:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/pikafish/xiangqi/Audio;->setExt(Landroid/content/Context;Z)V

    .line 196
    return-void
.end method

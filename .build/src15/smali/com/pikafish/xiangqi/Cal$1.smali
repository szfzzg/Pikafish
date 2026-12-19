.class Lcom/pikafish/xiangqi/Cal$1;
.super Ljava/lang/Object;
.source "Cal.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/Cal;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)V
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

    .line 241
    iput-object p1, p0, Lcom/pikafish/xiangqi/Cal$1;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 243
    iget-object p1, p0, Lcom/pikafish/xiangqi/Cal$1;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/pikafish/xiangqi/Cal;->openPanel(Landroid/content/Context;)V

    .line 244
    return-void
.end method

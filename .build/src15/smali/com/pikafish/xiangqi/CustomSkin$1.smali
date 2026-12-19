.class Lcom/pikafish/xiangqi/CustomSkin$1;
.super Ljava/lang/Object;
.source "CustomSkin.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pikafish/xiangqi/CustomSkin;->showPicker(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 273
    invoke-static {p2}, Lcom/pikafish/xiangqi/CustomSkin;->selectSetIndex(I)V

    .line 274
    return-void
.end method

.class public final Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;
.super Ljava/lang/Object;
.source "SettingsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/feisha/chesshelper/ui/SettingsActivity;->editLoopPlan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Row"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000bR\u001a\u0010\u0010\u001a\u00020\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u0016"
    }
    d2 = {
        "com/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row",
        "",
        "kw",
        "Landroid/widget/EditText;",
        "bClick",
        "Landroid/widget/TextView;",
        "bBack",
        "delay",
        "<init>",
        "(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V",
        "getKw",
        "()Landroid/widget/EditText;",
        "getBClick",
        "()Landroid/widget/TextView;",
        "getBBack",
        "getDelay",
        "back",
        "",
        "getBack",
        "()Z",
        "setBack",
        "(Z)V",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final bBack:Landroid/widget/TextView;

.field private final bClick:Landroid/widget/TextView;

.field private back:Z

.field private final delay:Landroid/widget/EditText;

.field private final kw:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V
    .locals 1

    const-string v0, "kw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bBack"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "delay"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 426
    iput-object p1, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->kw:Landroid/widget/EditText;

    .line 427
    iput-object p2, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->bClick:Landroid/widget/TextView;

    .line 428
    iput-object p3, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->bBack:Landroid/widget/TextView;

    .line 429
    iput-object p4, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->delay:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final getBBack()Landroid/widget/TextView;
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->bBack:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getBClick()Landroid/widget/TextView;
    .locals 1

    .line 427
    iget-object v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->bClick:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getBack()Z
    .locals 1

    .line 431
    iget-boolean v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->back:Z

    return v0
.end method

.method public final getDelay()Landroid/widget/EditText;
    .locals 1

    .line 429
    iget-object v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->delay:Landroid/widget/EditText;

    return-object v0
.end method

.method public final getKw()Landroid/widget/EditText;
    .locals 1

    .line 426
    iget-object v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->kw:Landroid/widget/EditText;

    return-object v0
.end method

.method public final setBack(Z)V
    .locals 0

    .line 431
    iput-boolean p1, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$editLoopPlan$Row;->back:Z

    return-void
.end method

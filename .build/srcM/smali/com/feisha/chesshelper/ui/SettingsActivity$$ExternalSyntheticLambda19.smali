.class public final synthetic Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$0:Landroid/widget/TextView;

    iput-boolean p2, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$1:Z

    iput p3, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$0:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$1:Z

    iget v2, p0, Lcom/feisha/chesshelper/ui/SettingsActivity$$ExternalSyntheticLambda19;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/feisha/chesshelper/ui/SettingsActivity;->$r8$lambda$pbjpc3B_Yx0ZsMiMS9Q0FWnUhNA(Landroid/widget/TextView;ZI)V

    return-void
.end method

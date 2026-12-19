.class public final synthetic Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/pikafish/xiangqi/UciEngine;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/pikafish/xiangqi/UciEngine$MoveListener;


# direct methods
.method public synthetic constructor <init>(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$0:Lcom/pikafish/xiangqi/UciEngine;

    iput-object p2, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$2:I

    iput-object p4, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$3:Lcom/pikafish/xiangqi/UciEngine$MoveListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$0:Lcom/pikafish/xiangqi/UciEngine;

    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$2:I

    iget-object v3, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda9;->f$3:Lcom/pikafish/xiangqi/UciEngine$MoveListener;

    invoke-static {v0, v1, v2, v3}, Lcom/pikafish/xiangqi/UciEngine;->$r8$lambda$edQmkpOgaFH1_D55Xy3rqVNlWA4(Lcom/pikafish/xiangqi/UciEngine;Ljava/lang/String;ILcom/pikafish/xiangqi/UciEngine$MoveListener;)V

    return-void
.end method

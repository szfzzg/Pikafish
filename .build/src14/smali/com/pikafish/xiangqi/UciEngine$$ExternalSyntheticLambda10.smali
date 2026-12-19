.class public final synthetic Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;

.field public final synthetic f$1:Lcom/pikafish/xiangqi/UciEngine$Info;


# direct methods
.method public synthetic constructor <init>(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;->f$0:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;

    iput-object p2, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;->f$1:Lcom/pikafish/xiangqi/UciEngine$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;->f$0:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;

    iget-object v1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda10;->f$1:Lcom/pikafish/xiangqi/UciEngine$Info;

    invoke-static {v0, v1}, Lcom/pikafish/xiangqi/UciEngine;->lambda$analyze$5(Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;Lcom/pikafish/xiangqi/UciEngine$Info;)V

    return-void
.end method

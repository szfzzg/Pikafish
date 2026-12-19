.class public final synthetic Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/pikafish/xiangqi/UciEngine;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;


# direct methods
.method public synthetic constructor <init>(Lcom/pikafish/xiangqi/UciEngine;ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$0:Lcom/pikafish/xiangqi/UciEngine;

    iput p2, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$4:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$0:Lcom/pikafish/xiangqi/UciEngine;

    iget v1, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/pikafish/xiangqi/UciEngine$$ExternalSyntheticLambda0;->f$4:Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/pikafish/xiangqi/UciEngine;->$r8$lambda$pfgGXn9a19azVS_o6svkrjnpKxE(Lcom/pikafish/xiangqi/UciEngine;ILjava/lang/String;ILcom/pikafish/xiangqi/UciEngine$AnalysisListener;)V

    return-void
.end method

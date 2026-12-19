.class public Lcom/pikafish/xiangqi/HintListener;
.super Ljava/lang/Object;
.source "HintListener.java"

# interfaces
.implements Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;


# instance fields
.field private final view:Lcom/pikafish/xiangqi/BoardView;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/BoardView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    return-void
.end method


# virtual methods
.method public onDone(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
    .locals 2

    if-eqz p1, :cond_end

    iget-object v0, p1, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    if-eqz v0, :cond_end

    iget-object v1, p0, Lcom/pikafish/xiangqi/HintListener;->view:Lcom/pikafish/xiangqi/BoardView;

    invoke-virtual {v1, v0}, Lcom/pikafish/xiangqi/BoardView;->setHintUci(Ljava/lang/String;)V

    :cond_end
    return-void
.end method

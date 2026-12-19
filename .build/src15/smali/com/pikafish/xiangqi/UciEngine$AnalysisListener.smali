.class public interface abstract Lcom/pikafish/xiangqi/UciEngine$AnalysisListener;
.super Ljava/lang/Object;
.source "UciEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pikafish/xiangqi/UciEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AnalysisListener"
.end annotation


# virtual methods
.method public abstract onDone(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/pikafish/xiangqi/UciEngine$Info;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
.end method

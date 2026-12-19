.class public interface abstract Lcom/pikafish/xiangqi/UciEngine$MoveListener;
.super Ljava/lang/Object;
.source "UciEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pikafish/xiangqi/UciEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MoveListener"
.end annotation


# virtual methods
.method public abstract onBest(Ljava/lang/String;)V
.end method

.method public abstract onInfo(Lcom/pikafish/xiangqi/UciEngine$Info;)V
.end method

.class public Lcom/pikafish/xiangqi/UciEngine$Info;
.super Ljava/lang/Object;
.source "UciEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pikafish/xiangqi/UciEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public depth:I

.field public multipv:I

.field public pv:Ljava/lang/String;

.field public scoreType:Ljava/lang/String;

.field public scoreValue:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 48
    iput v0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->multipv:I

    const-string v0, ""

    .line 51
    iput-object v0, p0, Lcom/pikafish/xiangqi/UciEngine$Info;->pv:Ljava/lang/String;

    return-void
.end method

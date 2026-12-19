.class public final Lcom/feisha/chesshelper/chess/ChessUtil$Piece;
.super Ljava/lang/Object;
.source "ChessUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/chess/ChessUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Piece"
.end annotation


# instance fields
.field public camp:Ljava/lang/String;

.field public col:I

.field public name:Ljava/lang/String;

.field public row:I

.field public x:D

.field public y:D


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;DDII)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->camp:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->name:Ljava/lang/String;

    .line 27
    iput-wide p3, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->x:D

    .line 28
    iput-wide p5, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->y:D

    .line 29
    iput p7, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->row:I

    .line 30
    iput p8, p0, Lcom/feisha/chesshelper/chess/ChessUtil$Piece;->col:I

    return-void
.end method

.class public final Lcom/feisha/chesshelper/vision/Calibrator$Geo;
.super Ljava/lang/Object;
.source "Calibrator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/vision/Calibrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Geo"
.end annotation


# instance fields
.field public avgr:I

.field public maxRadius:I

.field public maxX:I

.field public maxY:I

.field public minDst:I

.field public minRadius:I

.field public minX:I

.field public minY:I

.field public param1:I

.field public param2:I

.field public rscale:D

.field public similarity:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x3fd999999999999aL    # 0.4

    .line 47
    iput-wide v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->rscale:D

    const-wide v0, 0x3fe6666666666666L    # 0.7

    .line 48
    iput-wide v0, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarity:D

    return-void
.end method

.method public static decode(Ljava/lang/String;)Lcom/feisha/chesshelper/vision/Calibrator$Geo;
    .locals 4

    const/4 v0, 0x0

    .line 71
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 72
    array-length v1, p0

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    return-object v0

    .line 73
    :cond_0
    new-instance v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;

    invoke-direct {v1}, Lcom/feisha/chesshelper/vision/Calibrator$Geo;-><init>()V

    const/4 v2, 0x0

    .line 74
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    const/4 v2, 0x1

    .line 75
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    const/4 v2, 0x2

    .line 76
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    const/4 v2, 0x3

    .line 77
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    const/4 v2, 0x4

    .line 78
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    const/4 v2, 0x5

    .line 79
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minDst:I

    const/4 v2, 0x6

    .line 80
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param1:I

    const/4 v2, 0x7

    .line 81
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param2:I

    const/16 v2, 0x8

    .line 82
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minRadius:I

    const/16 v2, 0x9

    .line 83
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxRadius:I

    const/16 v2, 0xa

    .line 84
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    iput-wide v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->rscale:D

    const/16 v2, 0xb

    .line 85
    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    iput-wide v2, v1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarity:D
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object v0
.end method


# virtual methods
.method public encode()Ljava/lang/String;
    .locals 4

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minDst:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->param2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minRadius:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxRadius:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->rscale:D

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->similarity:D

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public similarTo(Lcom/feisha/chesshelper/vision/Calibrator$Geo;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 52
    :cond_0
    iget v1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    div-int/lit8 v1, v1, 0x3

    const/16 v2, 0xa

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 54
    iget v2, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    div-int/lit8 v2, v2, 0x5

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 55
    iget v3, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    iget v4, p1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minX:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_1

    iget v3, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    iget v4, p1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxX:I

    sub-int/2addr v3, v4

    .line 56
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_1

    iget v3, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    iget v4, p1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->minY:I

    sub-int/2addr v3, v4

    .line 57
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_1

    iget v3, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    iget v4, p1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->maxY:I

    sub-int/2addr v3, v4

    .line 58
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_1

    iget v1, p0, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    iget p1, p1, Lcom/feisha/chesshelper/vision/Calibrator$Geo;->avgr:I

    sub-int/2addr v1, p1

    .line 59
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.class Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pikafish/xiangqi/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HistoryEntry"
.end annotation


# instance fields
.field captured:C

.field fenBefore:Ljava/lang/String;

.field move:Lcom/pikafish/xiangqi/Board$Move;

.field moveMs:J

.field piece:C

.field side:C

.field uci:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/pikafish/xiangqi/MainActivity$HistoryEntry-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/pikafish/xiangqi/MainActivity$HistoryEntry;-><init>()V

    return-void
.end method

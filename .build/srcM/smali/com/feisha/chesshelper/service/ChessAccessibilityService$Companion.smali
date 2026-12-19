.class public final Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;
.super Ljava/lang/Object;
.source "ChessAccessibilityService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/service/ChessAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\"\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;",
        "",
        "<init>",
        "()V",
        "value",
        "Lcom/feisha/chesshelper/service/ChessAccessibilityService;",
        "instance",
        "getInstance",
        "()Lcom/feisha/chesshelper/service/ChessAccessibilityService;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getInstance()Lcom/feisha/chesshelper/service/ChessAccessibilityService;
    .locals 1

    .line 14
    invoke-static {}, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->access$getInstance$cp()Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    move-result-object v0

    return-object v0
.end method

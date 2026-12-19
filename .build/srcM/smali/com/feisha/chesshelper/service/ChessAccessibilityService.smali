.class public final Lcom/feisha/chesshelper/service/ChessAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "ChessAccessibilityService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0014J\u0012\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0005H\u0016J\u0012\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016J\u0008\u0010\u000e\u001a\u00020\u0005H\u0016\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/feisha/chesshelper/service/ChessAccessibilityService;",
        "Landroid/accessibilityservice/AccessibilityService;",
        "<init>",
        "()V",
        "onServiceConnected",
        "",
        "onAccessibilityEvent",
        "event",
        "Landroid/view/accessibility/AccessibilityEvent;",
        "onInterrupt",
        "onUnbind",
        "",
        "intent",
        "Landroid/content/Intent;",
        "onDestroy",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;

.field private static volatile instance:Lcom/feisha/chesshelper/service/ChessAccessibilityService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->Companion:Lcom/feisha/chesshelper/service/ChessAccessibilityService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/feisha/chesshelper/service/ChessAccessibilityService;
    .locals 1

    .line 10
    sget-object v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->instance:Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    return-object v0
.end method


# virtual methods
.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 38
    sput-object v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->instance:Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    .line 39
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    return-void
.end method

.method protected onServiceConnected()V
    .locals 2

    .line 19
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 20
    sput-object p0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->instance:Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    .line 21
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u65e0\u969c\u788d\u670d\u52a1\u5df2\u8fde\u63a5"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    const/4 v0, 0x0

    .line 32
    sput-object v0, Lcom/feisha/chesshelper/service/ChessAccessibilityService;->instance:Lcom/feisha/chesshelper/service/ChessAccessibilityService;

    .line 33
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v1, "\u65e0\u969c\u788d\u670d\u52a1\u5df2\u65ad\u5f00"

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 34
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

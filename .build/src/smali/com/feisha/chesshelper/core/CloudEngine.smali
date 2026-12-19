.class public final Lcom/feisha/chesshelper/core/CloudEngine;
.super Ljava/lang/Object;
.source "CloudEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;,
        Lcom/feisha/chesshelper/core/CloudEngine$Session;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloudEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloudEngine.kt\ncom/feisha/chesshelper/core/CloudEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,277:1\n1#2:278\n1563#3:279\n1634#3,3:280\n*S KotlinDebug\n*F\n+ 1 CloudEngine.kt\ncom/feisha/chesshelper/core/CloudEngine\n*L\n71#1:279\n71#1:280,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000b\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002./B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0002J\u0006\u0010\u001d\u001a\u00020\u0005J\u0006\u0010\u001e\u001a\u00020\u001fJ\u0006\u0010$\u001a\u00020%J\u0012\u0010&\u001a\u0004\u0018\u00010#2\u0006\u0010\'\u001a\u00020\u0005H\u0002J\n\u0010(\u001a\u0004\u0018\u00010#H\u0002J\u0006\u0010)\u001a\u00020\u001fJ\"\u0010*\u001a\u0004\u0018\u00010\t2\u0006\u0010+\u001a\u00020\t2\u0006\u0010,\u001a\u00020\t2\u0008\u0008\u0002\u0010-\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000e\u001a\u00020\t8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R!\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0016\u0010\u0012\u001a\u0004\u0008\u0014\u0010\u0015R\u000e\u0010\u0017\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0019\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\t@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0010R\u001e\u0010\u001b\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\t@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0010R\u000e\u0010 \u001a\u00020!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010#X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00060"
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/CloudEngine;",
        "",
        "<init>",
        "()V",
        "K",
        "",
        "CONNECT_TIMEOUT_MS",
        "",
        "unseal",
        "",
        "payload",
        "BUILTIN",
        "",
        "Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;",
        "RELAY_DEFAULT",
        "getRELAY_DEFAULT",
        "()Ljava/lang/String;",
        "RELAY_DEFAULT$delegate",
        "Lkotlin/Lazy;",
        "ENTRIES",
        "getENTRIES",
        "()Ljava/util/List;",
        "ENTRIES$delegate",
        "preferred",
        "value",
        "lastInfo",
        "getLastInfo",
        "lastError",
        "getLastError",
        "nodeCount",
        "isConnected",
        "",
        "http",
        "Lokhttp3/OkHttpClient;",
        "session",
        "Lcom/feisha/chesshelper/core/CloudEngine$Session;",
        "close",
        "",
        "connectOne",
        "index",
        "ensureSession",
        "connect",
        "analyze",
        "fen",
        "goCmd",
        "timeoutMs",
        "NodeRef",
        "Session",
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
.field private static final BUILTIN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONNECT_TIMEOUT_MS:J = 0x1f40L

.field private static final ENTRIES$delegate:Lkotlin/Lazy;

.field public static final INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

.field private static final K:I = 0x5a

.field private static final RELAY_DEFAULT$delegate:Lkotlin/Lazy;

.field private static final http:Lokhttp3/OkHttpClient;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile lastInfo:Ljava/lang/String;

.field private static volatile preferred:I

.field private static volatile session:Lcom/feisha/chesshelper/core/CloudEngine$Session;


# direct methods
.method public static synthetic $r8$lambda$28B-Y_LoiKp-9qISS_onW20lzxg()Ljava/util/List;
    .locals 1

    invoke-static {}, Lcom/feisha/chesshelper/core/CloudEngine;->ENTRIES_delegate$lambda$0()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$xedW-8TW3EksevgVfws6EopXybo()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/feisha/chesshelper/core/CloudEngine;->RELAY_DEFAULT_delegate$lambda$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/CloudEngine;-><init>()V

    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    const/4 v1, 0x6

    .line 45
    new-array v1, v1, [Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQUiOA=="

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Ijg="

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "a2hpbm9s"

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-direct {v2, v3, v4, v6, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 46
    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQUKGRJ3HhxtEHdjDg0JdxBpFwp3DR8NHg=="

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ChkSdx4cbRB3Yw4NCXcQaRcKdw0fDR4="

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v6, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 47
    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQUiOCI4"

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "IjgiOA=="

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v6, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 48
    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQUiOCI4Ijg="

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "IjgiOCI4"

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v6, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 49
    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQU9MjIwMDAxMQ=="

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "PTIyMDAwMTE="

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v6, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 50
    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    const-string v3, "Oy8uNQUKGRJ3HhxtEHdjDg0JdxBpFwp3DR8NCQ=="

    invoke-direct {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ChkSdx4cbRB3Yw4NCXcQaRcKdw0fDQk="

    invoke-direct {v0, v4}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v4, v0, v7}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x5

    aput-object v2, v1, v0

    .line 44
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->BUILTIN:Ljava/util/List;

    .line 54
    new-instance v0, Lcom/feisha/chesshelper/core/CloudEngine$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/CloudEngine$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->RELAY_DEFAULT$delegate:Lkotlin/Lazy;

    .line 63
    new-instance v0, Lcom/feisha/chesshelper/core/CloudEngine$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/feisha/chesshelper/core/CloudEngine$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->ENTRIES$delegate:Lkotlin/Lazy;

    .line 81
    sput-object v7, Lcom/feisha/chesshelper/core/CloudEngine;->lastInfo:Ljava/lang/String;

    .line 83
    sput-object v7, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    .line 111
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const-wide/16 v1, 0xa

    .line 112
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 113
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->http:Lokhttp3/OkHttpClient;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final ENTRIES_delegate$lambda$0()Ljava/util/List;
    .locals 7

    .line 65
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/RemoteConfig;->INSTANCE:Lcom/feisha/chesshelper/core/RemoteConfig;

    sget-object v1, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v1}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/feisha/chesshelper/core/RemoteConfig;->nodes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 67
    :catchall_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 69
    :goto_0
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 70
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sget-object v3, Lcom/feisha/chesshelper/core/RemoteConfig;->INSTANCE:Lcom/feisha/chesshelper/core/RemoteConfig;

    sget-object v4, Lcom/feisha/chesshelper/App;->Companion:Lcom/feisha/chesshelper/App$Companion;

    invoke-virtual {v4}, Lcom/feisha/chesshelper/App$Companion;->getCtx()Lcom/feisha/chesshelper/App;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/feisha/chesshelper/core/RemoteConfig;->updated(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u4e91\u5f15\u64ce\u8282\u70b9\uff1a\u4e91\u7aef\u4e0b\u53d1 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u4e2a\uff08"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 71
    check-cast v0, Ljava/lang/Iterable;

    .line 279
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 280
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 281
    check-cast v2, Lcom/feisha/chesshelper/core/RemoteConfig$NodeCfg;

    .line 71
    new-instance v3, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/RemoteConfig$NodeCfg;->getNodeId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/RemoteConfig$NodeCfg;->getChannel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/RemoteConfig$NodeCfg;->getToken()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/feisha/chesshelper/core/RemoteConfig$NodeCfg;->getRelay()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v5, v6, v2}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 282
    :cond_0
    check-cast v1, Ljava/util/List;

    goto :goto_2

    .line 73
    :cond_1
    sget-object v0, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v1, Lcom/feisha/chesshelper/core/CloudEngine;->BUILTIN:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u4e91\u5f15\u64ce\u8282\u70b9\uff1a\u4f7f\u7528\u5185\u7f6e\u515c\u5e95 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    :goto_2
    return-object v1
.end method

.method private static final RELAY_DEFAULT_delegate$lambda$0()Ljava/lang/String;
    .locals 2

    .line 54
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    const-string v1, "LSlgdXVidGtpbnRianRoa25gYm1sbw=="

    invoke-direct {v0, v1}, Lcom/feisha/chesshelper/core/CloudEngine;->unseal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic analyze$default(Lcom/feisha/chesshelper/core/CloudEngine;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const-wide/16 p3, 0x61a8

    .line 231
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/feisha/chesshelper/core/CloudEngine;->analyze(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final connectOne(I)Lcom/feisha/chesshelper/core/CloudEngine$Session;
    .locals 11

    .line 126
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->getENTRIES()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;

    .line 127
    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->getNodeId()Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->getChannel()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->getToken()Ljava/lang/String;

    move-result-object v2

    .line 130
    invoke-virtual {p1}, Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;->getRelay()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_0

    sget-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->INSTANCE:Lcom/feisha/chesshelper/core/CloudEngine;

    invoke-direct {p1}, Lcom/feisha/chesshelper/core/CloudEngine;->getRELAY_DEFAULT()Ljava/lang/String;

    move-result-object p1

    :cond_0
    check-cast p1, Ljava/lang/String;

    const/4 v3, 0x1

    .line 131
    new-array v4, v3, [C

    const/16 v5, 0x2f

    const/4 v6, 0x0

    aput-char v5, v4, v6

    invoke-static {p1, v4}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 132
    const-string v4, "UTF-8"

    invoke-static {v1, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 133
    invoke-static {v2, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 134
    invoke-static {v0, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "/?channel="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "&token="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "&nodeId="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 136
    new-array v0, v3, [Lcom/feisha/chesshelper/core/CloudEngine$Session;

    .line 137
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 138
    sget-object v1, Lcom/feisha/chesshelper/core/CloudEngine;->http:Lokhttp3/OkHttpClient;

    new-instance v2, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;

    invoke-direct {v2, v0}, Lcom/feisha/chesshelper/core/CloudEngine$connectOne$ws$1;-><init>([Lcom/feisha/chesshelper/core/CloudEngine$Session;)V

    check-cast v2, Lokhttp3/WebSocketListener;

    invoke-virtual {v1, p1, v2}, Lokhttp3/OkHttpClient;->newWebSocket(Lokhttp3/Request;Lokhttp3/WebSocketListener;)Lokhttp3/WebSocket;

    move-result-object p1

    .line 152
    new-instance v1, Lcom/feisha/chesshelper/core/CloudEngine$Session;

    invoke-direct {v1, p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;-><init>(Lokhttp3/WebSocket;)V

    .line 153
    aput-object v1, v0, v6

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x1f40

    add-long/2addr v2, v4

    .line 156
    :catchall_0
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long p1, v4, v2

    const/4 v0, 0x0

    if-gez p1, :cond_8

    .line 157
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    const-wide/16 v4, 0xc8

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v4, v5, v7}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_2

    goto :goto_0

    .line 158
    :cond_2
    const-string v4, "__fail__"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 159
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    .line 160
    const-string p1, "\u8fde\u63a5\u5931\u8d25"

    sput-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    return-object v0

    .line 163
    :cond_3
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 164
    const-string v4, "{"

    const/4 v5, 0x2

    invoke-static {p1, v4, v6, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 166
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 167
    const-string p1, "type"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v7, "auth_result"

    invoke-static {p1, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 168
    const-string p1, "ok"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 169
    const-string p1, "message"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8282\u70b9\u62d2\u7edd\u8fde\u63a5\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    .line 170
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    return-object v0

    .line 174
    :cond_4
    const-string p1, "uci"

    invoke-virtual {v1, p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 175
    const-string p1, "isready"

    invoke-virtual {v1, p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/16 p1, 0x5dc

    int-to-long v9, p1

    add-long/2addr v7, v9

    .line 177
    :cond_5
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long p1, v9, v7

    if-gez p1, :cond_7

    .line 178
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x64

    invoke-virtual {p1, v9, v10, v4}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_6

    goto :goto_1

    .line 179
    :cond_6
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    const-string v9, "uciok"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v4, v9, v6, v5, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    check-cast p1, Ljava/lang/CharSequence;

    const-string v4, "readyok"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4, v6, v5, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 181
    :cond_7
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v0, "\u4e91\u5f15\u64ce\u5df2\u8fde\u63a5"

    invoke-virtual {p1, v0}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 186
    :cond_8
    const-string p1, "\u8fde\u63a5\u8d85\u65f6"

    sput-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    .line 187
    invoke-virtual {v1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    return-object v0
.end method

.method private final declared-synchronized ensureSession()Lcom/feisha/chesshelper/core/CloudEngine$Session;
    .locals 7

    monitor-enter p0

    .line 199
    :try_start_0
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getAlive()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit p0

    return-object v0

    .line 200
    :cond_0
    :try_start_1
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    :cond_1
    const/4 v0, 0x0

    .line 201
    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    .line 202
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->getENTRIES()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 203
    const-string v1, "\u6ca1\u6709\u914d\u7f6e\u8282\u70b9"

    sput-object v1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    monitor-exit p0

    return-object v0

    .line 206
    :cond_2
    :try_start_2
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->getENTRIES()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 208
    sget v3, Lcom/feisha/chesshelper/core/CloudEngine;->preferred:I

    add-int/2addr v3, v2

    rem-int/2addr v3, v1

    .line 209
    invoke-direct {p0, v3}, Lcom/feisha/chesshelper/core/CloudEngine;->connectOne(I)Lcom/feisha/chesshelper/core/CloudEngine$Session;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 211
    sput v3, Lcom/feisha/chesshelper/core/CloudEngine;->preferred:I

    .line 212
    sput-object v4, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 213
    monitor-exit p0

    return-object v4

    .line 215
    :cond_3
    :try_start_3
    sget-object v3, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object v4, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4e91\u5f15\u64ce\u6362\u4e0b\u4e00\u4e2a\u8282\u70b9\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 217
    :cond_4
    sget-object v1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    const-string v2, "\u4e91\u5f15\u64ce\u8fde\u63a5\u5931\u8d25\uff1a\u6240\u6709\u8282\u70b9\u90fd\u4e0d\u901a"

    invoke-virtual {v1, v2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 218
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private final getENTRIES()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/feisha/chesshelper/core/CloudEngine$NodeRef;",
            ">;"
        }
    .end annotation

    .line 63
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->ENTRIES$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final getRELAY_DEFAULT()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->RELAY_DEFAULT$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final unseal(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 31
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 32
    array-length v0, p1

    new-array v0, v0, [B

    .line 33
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p1, v2

    xor-int/lit8 v3, v3, 0x5a

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/String;

    .line 34
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method


# virtual methods
.method public final analyze(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 11

    const/4 v0, 0x0

    return-object v0

    const-string v0, "fen"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "goCmd"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->ensureSession()Lcom/feisha/chesshelper/core/CloudEngine$Session;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 233
    :cond_0
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getLock()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 237
    :try_start_0
    const-string v3, "ucinewgame"

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 238
    const-string v3, "isready"

    invoke-virtual {v0, v3}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 239
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/16 v5, 0x7d0

    int-to-long v5, v5

    add-long/2addr v3, v5

    .line 240
    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v5, v5, v3

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-gez v5, :cond_3

    .line 241
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v5

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x64

    invoke-virtual {v5, v9, v10, v8}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_0

    .line 242
    :cond_2
    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, "readyok"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v5, v8, v7, v6, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 244
    :cond_3
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 245
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "position fen "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 246
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->send(Ljava/lang/String;)V

    .line 247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    add-long/2addr p1, p3

    .line 250
    const-string p3, ""

    .line 251
    :cond_4
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p4, v3, p1

    if-gez p4, :cond_8

    .line 252
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getQueue()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p4

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xc8

    invoke-virtual {p4, v4, v5, v3}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    if-nez p4, :cond_5

    goto :goto_1

    .line 253
    :cond_5
    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    .line 255
    const-string v3, "bestmove"

    invoke-static {p4, v3, v7, v6, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 257
    move-object p1, p3

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_6

    sput-object p3, Lcom/feisha/chesshelper/core/CloudEngine;->lastInfo:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    :cond_6
    monitor-exit v2

    return-object p4

    .line 260
    :cond_7
    :try_start_1
    const-string v3, "info"

    invoke-static {p4, v3, v7, v6, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v3, p4

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, " score "

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v7, v6, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object p3, p4

    goto :goto_1

    .line 263
    :cond_8
    const-string p1, "\u4e91\u5f15\u64ce\u8d85\u65f6\uff08\u672a\u8fd4\u56de bestmove\uff09"

    sput-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    .line 264
    sget-object p1, Lcom/feisha/chesshelper/core/Logs;->INSTANCE:Lcom/feisha/chesshelper/core/Logs;

    sget-object p2, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/feisha/chesshelper/core/Logs;->d(Ljava/lang/String;)V

    .line 265
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    .line 266
    sput-object v1, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 233
    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception p1

    .line 269
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u4e91\u5f15\u64ce\u5f02\u5e38: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    .line 270
    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    .line 271
    sput-object v1, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 233
    monitor-exit v2

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit v2

    throw p1
.end method

.method public final close()V
    .locals 1

    .line 119
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->close()V

    :cond_0
    const/4 v0, 0x0

    .line 120
    sput-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    return-void
.end method

.method public final connect()Z
    .locals 1

    .line 222
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->ensureSession()Lcom/feisha/chesshelper/core/CloudEngine$Session;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getLastError()Ljava/lang/String;
    .locals 1

    .line 83
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastInfo()Ljava/lang/String;
    .locals 1

    .line 81
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->lastInfo:Ljava/lang/String;

    return-object v0
.end method

.method public final isConnected()Z
    .locals 3

    .line 88
    sget-object v0, Lcom/feisha/chesshelper/core/CloudEngine;->session:Lcom/feisha/chesshelper/core/CloudEngine$Session;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/feisha/chesshelper/core/CloudEngine$Session;->getAlive()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    return v1
.end method

.method public final nodeCount()I
    .locals 1

    .line 86
    invoke-direct {p0}, Lcom/feisha/chesshelper/core/CloudEngine;->getENTRIES()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

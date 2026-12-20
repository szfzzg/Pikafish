.class public final Lcom/feisha/chesshelper/core/RemoteConfig$Notice;
.super Ljava/lang/Object;
.source "RemoteConfig.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/feisha/chesshelper/core/RemoteConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Notice"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\u0008\u0086\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\nH\u00c6\u0003J;\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u00082\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\nH\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006 "
    }
    d2 = {
        "Lcom/feisha/chesshelper/core/RemoteConfig$Notice;",
        "",
        "title",
        "",
        "content",
        "ts",
        "",
        "force",
        "",
        "minVersionCode",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;JZI)V",
        "getTitle",
        "()Ljava/lang/String;",
        "getContent",
        "getTs",
        "()J",
        "getForce",
        "()Z",
        "getMinVersionCode",
        "()I",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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


# instance fields
.field private final content:Ljava/lang/String;

.field private final force:Z

.field private final minVersionCode:I

.field private final title:Ljava/lang/String;

.field private final ts:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JZI)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    .line 58
    iput-wide p3, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    .line 59
    iput-boolean p5, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    .line 60
    iput p6, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/feisha/chesshelper/core/RemoteConfig$Notice;Ljava/lang/String;Ljava/lang/String;JZIILjava/lang/Object;)Lcom/feisha/chesshelper/core/RemoteConfig$Notice;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget-wide p3, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget-boolean p5, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    :cond_3
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_4

    iget p6, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    :cond_4
    move p7, p5

    move p8, p6

    move-wide p5, p3

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->copy(Ljava/lang/String;Ljava/lang/String;JZI)Lcom/feisha/chesshelper/core/RemoteConfig$Notice;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    return-wide v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JZI)Lcom/feisha/chesshelper/core/RemoteConfig$Notice;
    .locals 8

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;-><init>(Ljava/lang/String;Ljava/lang/String;JZI)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;

    iget-object v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    iget-object v3, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    iget-wide v5, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    iget-boolean v3, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    iget p1, p1, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    if-eq v1, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final getForce()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    return v0
.end method

.method public final getMinVersionCode()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    return v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTs()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->content:Ljava/lang/String;

    iget-wide v2, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->ts:J

    iget-boolean v4, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->force:Z

    iget v5, p0, Lcom/feisha/chesshelper/core/RemoteConfig$Notice;->minVersionCode:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Notice(title="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", content="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", force="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minVersionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

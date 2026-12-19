.class public Lcom/pikafish/xiangqi/ModRestoreRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/pikafish/xiangqi/MainActivity;


# direct methods
.method public constructor <init>(Lcom/pikafish/xiangqi/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pikafish/xiangqi/ModRestoreRunnable;->a:Lcom/pikafish/xiangqi/MainActivity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/pikafish/xiangqi/ModRestoreRunnable;->a:Lcom/pikafish/xiangqi/MainActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/pikafish/xiangqi/MainActivity;->applyRestoredDifficulty()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    return-void
.end method

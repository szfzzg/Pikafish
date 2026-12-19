.class public final Lcom/pikafish/xiangqi/EngineFileChecker;
.super Ljava/lang/Object;
.source "EngineFileChecker.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static u16([BI)I
    .locals 1

    .line 70
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)I
    .locals 2

    .line 74
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static u64([BI)J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    :goto_0
    if-ltz v2, :cond_0

    const/16 v3, 0x8

    shl-long/2addr v0, v3

    add-int v3, p1, v2

    .line 81
    aget-byte v3, p0, v3

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static validate(Ljava/io/File;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_c

    .line 17
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x40

    new-array v0, v0, [B

    .line 21
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 22
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v3, 0x34

    if-lt v2, v3, :cond_b

    .line 25
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x7f

    if-ne v2, v3, :cond_a

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    const/16 v4, 0x45

    if-ne v3, v4, :cond_a

    const/4 v3, 0x2

    aget-byte v4, v0, v3

    const/16 v5, 0x4c

    if-ne v4, v5, :cond_a

    const/4 v4, 0x3

    aget-byte v5, v0, v4

    const/16 v6, 0x46

    if-ne v5, v6, :cond_a

    const/4 v5, 0x4

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    if-ne v5, v3, :cond_9

    const/4 v5, 0x5

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    if-ne v5, v2, :cond_8

    const/16 v5, 0x10

    .line 36
    invoke-static {v0, v5}, Lcom/pikafish/xiangqi/EngineFileChecker;->u16([BI)I

    move-result v5

    const/16 v6, 0x12

    .line 37
    invoke-static {v0, v6}, Lcom/pikafish/xiangqi/EngineFileChecker;->u16([BI)I

    move-result v6

    const/16 v7, 0xb7

    if-ne v6, v7, :cond_7

    if-eq v5, v3, :cond_1

    if-ne v5, v4, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u4e0d\u662f\u53ef\u6267\u884c\u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-ne v5, v4, :cond_6

    const/16 v3, 0x20

    .line 45
    invoke-static {v0, v3}, Lcom/pikafish/xiangqi/EngineFileChecker;->u64([BI)J

    move-result-wide v5

    const/16 v3, 0x36

    .line 46
    invoke-static {v0, v3}, Lcom/pikafish/xiangqi/EngineFileChecker;->u16([BI)I

    move-result v3

    const/16 v7, 0x38

    .line 47
    invoke-static {v0, v7}, Lcom/pikafish/xiangqi/EngineFileChecker;->u16([BI)I

    move-result v0

    const-wide/16 v8, 0x0

    cmp-long v8, v5, v8

    if-lez v8, :cond_5

    if-lt v3, v7, :cond_5

    if-lez v0, :cond_5

    const/16 v7, 0x200

    if-gt v0, v7, :cond_5

    .line 52
    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v8, "r"

    invoke-direct {v7, p0, v8}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    :try_start_1
    invoke-virtual {v7, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 54
    new-array p0, v3, [B

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_3

    .line 56
    invoke-virtual {v7, p0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 57
    invoke-static {p0, v1}, Lcom/pikafish/xiangqi/EngineFileChecker;->u32([BI)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v5, v4, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 62
    :cond_3
    :goto_2
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V

    if-eqz v1, :cond_4

    goto :goto_4

    .line 64
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u8fd9\u662f\u52a8\u6001\u5e93\uff0c\u4e0d\u80fd\u76f4\u63a5\u8fd0\u884c\uff1b\u8bf7\u9009\u62e9 ARM64 \u53ef\u6267\u884c\u5f15\u64ce\u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    .line 52
    :try_start_2
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 49
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "ELF \u7a0b\u5e8f\u5934\u4fe1\u606f\u5f02\u5e38"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_4
    return-void

    .line 39
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u4e0d\u662f ARM64 \u5f15\u64ce\uff08\u4ec5\u652f\u6301 arm64-v8a\uff09"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 34
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u53ea\u652f\u6301\u5c0f\u7aef ELF \u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u4e0d\u662f 64 \u4f4d ELF \u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 28
    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u4e0d\u662f ELF \u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_b
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u4e0d\u662f\u6709\u6548\u7684 ELF \u6587\u4ef6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p0

    .line 21
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0

    .line 18
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.class public Lcom/qiniu/pili/droid/crash/f;
.super Ljava/lang/Object;
.source "FileManager.java"


# static fields
.field private static g:Lcom/qiniu/pili/droid/crash/f;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "placeholder"

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->b:Ljava/lang/String;

    const-string v0, ".clean.xcrash"

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->c:Ljava/lang/String;

    const-string v0, ".dirty.xcrash"

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->d:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/crash/f;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/crash/f;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/crash/f;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/crash/f;->c:Ljava/lang/String;

    return-object p0
.end method

.method private b(Ljava/io/File;)Z
    .locals 16

    move-object/from16 v1, p0

    const/16 v0, 0x400

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    new-array v0, v0, [B

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([BB)V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v6, 0x2800

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x400

    cmp-long v12, v4, v6

    if-lez v12, :cond_0

    :try_start_1
    div-long v6, v4, v10

    rem-long v12, v4, v10
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    cmp-long v14, v12, v8

    if-eqz v14, :cond_1

    const-wide/16 v12, 0x1

    add-long/2addr v6, v12

    goto :goto_0

    :catch_0
    nop

    move-object/from16 v0, p1

    goto/16 :goto_4

    :cond_0
    const-wide/16 v6, 0xa

    :cond_1
    :goto_0
    :try_start_2
    new-instance v12, Ljava/io/FileOutputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v13

    invoke-direct {v12, v13, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v2, 0x0

    :goto_1
    int-to-long v13, v2

    cmp-long v15, v13, v6

    if-gez v15, :cond_3

    add-int/lit8 v2, v2, 0x1

    int-to-long v13, v2

    cmp-long v15, v13, v6

    if-nez v15, :cond_2

    :try_start_3
    rem-long v13, v4, v10

    cmp-long v15, v13, v8

    if-eqz v15, :cond_2

    rem-long v13, v4, v10

    long-to-int v14, v13

    invoke-virtual {v12, v0, v3, v14}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    invoke-virtual {v12, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    nop

    move-object/from16 v0, p1

    goto :goto_2

    :cond_3
    :try_start_4
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->flush()V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v2, "%s/%s_%020d%s"

    const/4 v4, 0x4

    :try_start_5
    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, v1, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    aput-object v5, v4, v3

    iget-object v5, v1, Lcom/qiniu/pili/droid/crash/f;->b:Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    invoke-direct/range {p0 .. p0}, Lcom/qiniu/pili/droid/crash/f;->g()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v4, v6

    iget-object v5, v1, Lcom/qiniu/pili/droid/crash/f;->c:Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v5, v4, v6

    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v0, p1

    :try_start_6
    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v2, v12

    goto :goto_3

    :catch_2
    move-object/from16 v0, p1

    :catch_3
    nop

    :goto_2
    move-object v2, v12

    goto :goto_4

    :catchall_1
    move-exception v0

    :goto_3
    if-eqz v2, :cond_4

    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    :catch_4
    :cond_4
    throw v0

    :catch_5
    move-object/from16 v0, p1

    nop

    :goto_4
    if-eqz v2, :cond_5

    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_5

    :catch_6
    nop

    :cond_5
    :goto_5
    if-nez v3, :cond_6

    :try_start_a
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_7

    :catch_7
    :cond_6
    return v3
.end method

.method private e()[Ljava/io/File;
    .locals 1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/crash/f;->d()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static f()Lcom/qiniu/pili/droid/crash/f;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/crash/f;->g:Lcom/qiniu/pili/droid/crash/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/pili/droid/crash/f;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/crash/f;-><init>()V

    sput-object v0, Lcom/qiniu/pili/droid/crash/f;->g:Lcom/qiniu/pili/droid/crash/f;

    :cond_0
    sget-object v0, Lcom/qiniu/pili/droid/crash/f;->g:Lcom/qiniu/pili/droid/crash/f;

    return-object v0
.end method

.method private g()I
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    const/16 v1, 0x3e7

    if-lt v0, v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/f;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_0
    return v0
.end method


# virtual methods
.method a()V
    .locals 5

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/crash/f;->b()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/crash/f;->e()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method a(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/f;->a:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/crash/f;->d()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    return-void
.end method

.method a(Ljava/io/File;Lcom/qiniu/pili/droid/crash/i;)V
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, p1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p2}, Lcom/qiniu/pili/droid/crash/i;->d()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->a(Ljava/io/Closeable;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {v0}, Lcom/qiniu/pili/droid/crash/k;->a(Ljava/io/Closeable;)V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method a(Ljava/io/File;)Z
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    if-eqz v1, :cond_3

    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/qiniu/pili/droid/crash/f$a;

    invoke-direct {v2, p0}, Lcom/qiniu/pili/droid/crash/f$a;-><init>(Lcom/qiniu/pili/droid/crash/f;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    array-length v1, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/16 v2, 0xa

    if-lt v1, v2, :cond_1

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :catch_0
    return v0

    :cond_1
    :try_start_2
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v2, "%s/%s_%020d%s"

    const/4 v3, 0x4

    :try_start_3
    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/qiniu/pili/droid/crash/f;->e:Ljava/lang/String;

    aput-object v4, v3, v0

    iget-object v4, p0, Lcom/qiniu/pili/droid/crash/f;->b:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    invoke-direct {p0}, Lcom/qiniu/pili/droid/crash/f;->g()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/qiniu/pili/droid/crash/f;->d:Ljava/lang/String;

    const/4 v5, 0x3

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-nez v1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    return p1

    :catch_1
    return v0

    :cond_2
    :try_start_5
    invoke-direct {p0, v2}, Lcom/qiniu/pili/droid/crash/f;->b(Ljava/io/File;)Z

    move-result p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    return p1

    :catch_2
    :try_start_6
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    return p1

    :catch_3
    return v0

    :cond_3
    :try_start_7
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    return p1

    :catch_4
    return v0
.end method

.method b()[Ljava/io/File;
    .locals 1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/crash/f;->c()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method c()Ljava/io/File;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->a:Landroid/content/Context;

    const-string v1, "plcrash_approved"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method d()Ljava/io/File;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/f;->a:Landroid/content/Context;

    const-string v1, "plcrash_unapproved"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

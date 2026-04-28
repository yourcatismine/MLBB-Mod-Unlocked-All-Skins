.class public Lcom/bytedance/apm6/consumer/slardar/header/c;
.super Ljava/lang/Object;
.source "HeaderStoreManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/consumer/slardar/header/c$a;
    }
.end annotation


# static fields
.field private static final c:Ljava/lang/String; = ".bin"

.field private static final d:J = 0x240c8400L


# instance fields
.field private volatile a:Z

.field private b:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".bin"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private declared-synchronized b()V
    .locals 4

    const-string v0, "header store init error "

    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getWorkingDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "header"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "APM"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->a:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/header/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/c$a;->a()Lcom/bytedance/apm6/consumer/slardar/header/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method a(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/header/a;
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/header/c;->b()V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/header/c;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/apm6/util/d;->readFileToByteArray(Ljava/io/File;)[B

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/bytedance/apm6/consumer/slardar/header/d;->deserialize([B)Lcom/bytedance/apm6/consumer/slardar/header/a;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method

.method a()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/header/c;->b()V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/header/c$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/header/c$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/header/c;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    return-void
.end method

.method a(Ljava/lang/String;Lcom/bytedance/apm6/consumer/slardar/header/a;)V
    .locals 3

    const-string v0, "header couldn\'t write file"

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/header/c;->b()V

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {p2}, Lcom/bytedance/apm6/consumer/slardar/header/d;->serialize(Lcom/bytedance/apm6/consumer/slardar/header/a;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/header/c;->b:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/header/c;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-static {p1}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_0
    move-exception p2

    :try_start_1
    const-string v1, "APM"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    return-void

    :catchall_1
    move-exception p2

    invoke-static {p1}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_3

    :goto_2
    throw p2

    :goto_3
    goto :goto_2
.end method

.class Lcom/bytedance/crash/anr/k$2$1;
.super Ljava/lang/Object;
.source "AnrManagerNew.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/k$2;->onEvent(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/crash/anr/k$2;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/k$2;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/k$2$1;->b:Lcom/bytedance/crash/anr/k$2;

    iput-object p2, p0, Lcom/bytedance/crash/anr/k$2$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->isWorker()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/k$2$1;->a:Ljava/lang/String;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    :try_start_0
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :goto_0
    move-wide v5, v0

    :try_start_1
    const-string v0, "find anr by fileObserver"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    iget-object v0, p0, Lcom/bytedance/crash/anr/k$2$1;->b:Lcom/bytedance/crash/anr/k$2;

    iget-object v0, v0, Lcom/bytedance/crash/anr/k$2;->a:Ljava/io/File;

    iget-object v1, p0, Lcom/bytedance/crash/anr/k$2$1;->a:Ljava/lang/String;

    invoke-direct {v3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/k$2$1;->b:Lcom/bytedance/crash/anr/k$2;

    iget-object v2, v0, Lcom/bytedance/crash/anr/k$2;->a:Ljava/io/File;

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;JZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void
.end method

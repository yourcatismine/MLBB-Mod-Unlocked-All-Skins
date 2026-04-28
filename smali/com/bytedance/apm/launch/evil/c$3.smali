.class final Lcom/bytedance/apm/launch/evil/c$3;
.super Ljava/lang/Object;
.source "LaunchLockDetector.java"

# interfaces
.implements Lcom/bytedance/monitor/collector/o$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/launch/evil/c;->reportLockInfo(Lcom/bytedance/apm/trace/f$a;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/apm/trace/f$a;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/apm/trace/f$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/launch/evil/c$3;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/launch/evil/c$3;->b:Lcom/bytedance/apm/trace/f$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onData(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "parse lock info failed: "

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-wide/16 v1, -0x1

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-wide v3, v1

    :goto_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v5}, Lcom/bytedance/apm/launch/evil/c$a;->parse(Ljava/lang/String;)Lcom/bytedance/apm/launch/evil/c$a;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    cmp-long v7, v3, v1

    if-nez v7, :cond_2

    const-wide/16 v3, 0x0

    :cond_2
    invoke-static {v6}, Lcom/bytedance/apm/launch/evil/c$a;->a(Lcom/bytedance/apm/launch/evil/c$a;)J

    move-result-wide v7

    add-long/2addr v3, v7

    iget-object v7, p0, Lcom/bytedance/apm/launch/evil/c$3;->a:Ljava/lang/String;

    invoke-static {v6, v5, v7}, Lcom/bytedance/apm/launch/evil/c;->a(Lcom/bytedance/apm/launch/evil/c$a;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "lock report json: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/launch/b;->logD(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v6

    new-instance v7, Lcom/bytedance/apm/data/type/d;

    const-string v8, "block_monitor"

    invoke-direct {v7, v8, v5}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_3
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-wide v1, v3

    goto :goto_1

    :catchall_2
    move-exception p1

    :goto_1
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V

    move-wide v3, v1

    :cond_4
    iget-object p1, p0, Lcom/bytedance/apm/launch/evil/c$3;->b:Lcom/bytedance/apm/trace/f$a;

    invoke-interface {p1, v3, v4}, Lcom/bytedance/apm/trace/f$a;->lockTime(J)V

    return-void
.end method

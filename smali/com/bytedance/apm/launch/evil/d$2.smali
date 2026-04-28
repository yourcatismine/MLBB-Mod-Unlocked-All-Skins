.class final Lcom/bytedance/apm/launch/evil/d$2;
.super Ljava/lang/Object;
.source "LaunchSleepDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/launch/evil/d;->startDetect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/launch/evil/d$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    :catchall_0
    :cond_0
    :goto_0
    const-wide/16 v0, 0xa

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    :goto_1
    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->a()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    iget-object v5, p0, Lcom/bytedance/apm/launch/evil/d$2;->a:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x64

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    sget-object v2, Lcom/bytedance/apm/launch/evil/d$a;->NONE:Lcom/bytedance/apm/launch/evil/d$a;

    const-wide/16 v4, 0x0

    move-wide v6, v4

    :cond_2
    :goto_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    if-eqz v8, :cond_7

    const-string v10, "State:"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_5

    const-string v2, "sleeping"

    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/bytedance/apm/launch/evil/d$a;->SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    goto :goto_2

    :cond_3
    const-string v2, "disk"

    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/bytedance/apm/launch/evil/d$a;->DISK_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    goto :goto_2

    :cond_4
    sget-object v2, Lcom/bytedance/apm/launch/evil/d$a;->NOT_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    goto :goto_2

    :cond_5
    const-string v10, "nonvoluntary_ctxt_switches"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v11, "\t"

    if-eqz v10, :cond_6

    :try_start_3
    invoke-virtual {v8, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v10, v9

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    add-long/2addr v6, v10

    goto :goto_3

    :cond_6
    const-string/jumbo v10, "voluntary_ctxt_switches"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v8, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v10, v9

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    add-long/2addr v6, v8

    goto :goto_2

    :cond_7
    :goto_3
    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->b()Lcom/bytedance/apm/launch/evil/d$a;

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v10, ""

    if-ne v2, v8, :cond_a

    :try_start_4
    sget-object v8, Lcom/bytedance/apm/launch/evil/d$a;->SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    if-ne v2, v8, :cond_a

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->c()J

    move-result-wide v11

    cmp-long v8, v6, v11

    if-nez v8, :cond_a

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->d()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/apm/util/ag;->getStackTraces([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/apm/launch/evil/d;->a(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v9}, Lcom/bytedance/apm/launch/evil/d;->a(Z)Z

    :cond_8
    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->e()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MessageQueue.nativePollOnce"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-static {v10}, Lcom/bytedance/apm/launch/evil/d;->a(Ljava/lang/String;)Ljava/lang/String;

    :cond_9
    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->f()J

    move-result-wide v4

    add-long/2addr v4, v0

    invoke-static {v4, v5}, Lcom/bytedance/apm/launch/evil/d;->a(J)J

    goto :goto_4

    :cond_a
    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->d()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->f()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->e()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v1, v8}, Lcom/bytedance/apm/launch/evil/d;->a(JLjava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->g()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/d;->f()J

    move-result-wide v8

    add-long/2addr v0, v8

    invoke-static {v0, v1}, Lcom/bytedance/apm/launch/evil/d;->b(J)J

    invoke-static {v4, v5}, Lcom/bytedance/apm/launch/evil/d;->a(J)J

    invoke-static {v10}, Lcom/bytedance/apm/launch/evil/d;->a(Ljava/lang/String;)Ljava/lang/String;

    :cond_b
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/apm/launch/evil/d;->a(Z)Z

    :goto_4
    invoke-static {v2}, Lcom/bytedance/apm/launch/evil/d;->a(Lcom/bytedance/apm/launch/evil/d$a;)Lcom/bytedance/apm/launch/evil/d$a;

    invoke-static {v6, v7}, Lcom/bytedance/apm/launch/evil/d;->c(J)J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_0

    :catchall_2
    move-exception v0

    move-object v2, v3

    goto :goto_5

    :catchall_3
    move-exception v0

    :goto_5
    :try_start_6
    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "error to parse /proc/stats file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/apm/launch/b;->logE(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v2, :cond_0

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_0

    :catchall_4
    move-exception v0

    if-eqz v2, :cond_c

    :try_start_8
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :catchall_5
    :cond_c
    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

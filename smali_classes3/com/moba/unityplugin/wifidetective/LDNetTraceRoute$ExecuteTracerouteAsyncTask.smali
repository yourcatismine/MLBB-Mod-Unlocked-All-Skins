.class Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;
.super Landroid/os/AsyncTask;
.source "LDNetTraceRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExecuteTracerouteAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final MATCH_PING_IP:Ljava/lang/String; = "(?<=from ).*(?=: icmp_seq=1 ttl=)"

.field private static final MATCH_PING_TIME:Ljava/lang/String; = "(?<=time=).*?ms"

.field private static final MATCH_TRACE_IP:Ljava/lang/String; = "(?<=From )(?:[0-9]{1,3}\\.){3}[0-9]{1,3}"


# instance fields
.field private isTaskStop:Z

.field private maxTtl:I

.field private myCallBackName:Ljava/lang/String;

.field private myObjectName:Ljava/lang/String;

.field final synthetic this$0:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, ""

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myObjectName:Ljava/lang/String;

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myCallBackName:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    iput p2, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    iput-object p3, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    return-void
.end method

.method private execPing(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;)Ljava/lang/String;
    .locals 7

    const-string v0, "LDNetTraceRoute"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ping -c 1 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;->getHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_1
    :try_start_3
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6

    goto/16 :goto_4

    :cond_1
    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catch_0
    move-exception v2

    goto :goto_2

    :catch_1
    move-exception v2

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v3

    move-object v6, v3

    move-object v3, v2

    move-object v2, v6

    goto :goto_2

    :catch_3
    move-exception v3

    move-object v6, v3

    move-object v3, v2

    move-object v2, v6

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p1, v2

    goto :goto_5

    :catch_4
    move-exception p1

    move-object v3, v2

    move-object v2, p1

    move-object p1, v3

    :goto_2
    :try_start_5
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz v3, :cond_0

    goto :goto_1

    :catch_5
    move-exception p1

    move-object v3, v2

    move-object v2, p1

    move-object p1, v3

    :goto_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_3
    if-eqz v3, :cond_0

    goto :goto_1

    :catch_6
    :goto_4
    return-object v1

    :catchall_2
    move-exception v0

    move-object v2, v3

    :goto_5
    if-eqz v2, :cond_4

    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    :catch_7
    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method private execTrace(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;)V
    .locals 14

    const-string v0, "(?<=From )(?:[0-9]{1,3}\\.){3}[0-9]{1,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "(?<=from ).*(?=: icmp_seq=1 ttl=)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const-string v2, "(?<=time=).*?ms"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v3

    const-string v4, "LDNetTraceRoute"

    if-eqz v3, :cond_0

    const-string v3, "execTrace:"

    invoke-static {v4, v3}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v5, v3

    const/4 v6, 0x0

    :goto_0
    if-nez v6, :cond_d

    :try_start_0
    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v7

    const/16 v8, 0x1e

    if-lt v7, v8, :cond_1

    goto/16 :goto_a

    :cond_1
    const-string v7, ""

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "ping -c 1 -t "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHost()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3

    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_1
    :try_start_1
    invoke-virtual {v8}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_8

    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    invoke-virtual {v0, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    const/16 v10, 0x100

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v10
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string/jumbo v11, "|\t"

    const/4 v12, 0x1

    const-string/jumbo v13, "|"

    if-eqz v10, :cond_4

    :try_start_2
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;

    invoke-direct {v7, p0, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;-><init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;Ljava/lang/String;)V

    invoke-direct {p0, v7}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->execPing(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask$PingTask;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_2

    const-string/jumbo v5, "unknown host or network error\n"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_2
    invoke-virtual {v2, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "3000 ms"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->OnNetTraceUpdated(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v5

    add-int/2addr v5, v12

    invoke-virtual {p1, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->setHop(I)V

    goto :goto_5

    :cond_4
    invoke-virtual {v1, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->OnNetTraceUpdated(Ljava/lang/String;)V

    :cond_5
    :goto_3
    move-object v5, v8

    const/4 v6, 0x1

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_7

    const-string/jumbo v5, "unknown host or network error\t"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    goto :goto_4

    :cond_7
    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\t\t timeout \t"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->getHop()I

    move-result v5

    add-int/2addr v5, v12

    invoke-virtual {p1, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;->setHop(I)V

    :goto_4
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->OnNetTraceUpdated(Ljava/lang/String;)V

    :goto_5
    move-object v5, v8

    goto/16 :goto_0

    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception p1

    move-object v5, v8

    goto :goto_9

    :catch_0
    move-exception p1

    move-object v5, v8

    goto :goto_6

    :catch_1
    move-exception p1

    move-object v5, v8

    goto :goto_8

    :catchall_1
    move-exception p1

    goto :goto_9

    :catch_2
    move-exception p1

    :goto_6
    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_9
    if-eqz v5, :cond_a

    :goto_7
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    :cond_a
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_b

    :catch_3
    move-exception p1

    :goto_8
    :try_start_5
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_b
    if-eqz v5, :cond_a

    goto :goto_7

    :goto_9
    if-eqz v5, :cond_c

    :try_start_6
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    :cond_c
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    throw p1

    :cond_d
    :goto_a
    if-eqz v5, :cond_a

    goto :goto_7

    :catch_5
    :goto_b
    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->OnNetTraceFinished()V

    return-void
.end method


# virtual methods
.method public OnNetTraceFinished()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LDNetTraceRoute"

    const-string v1, "OnNetTraceFinished:"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myObjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myCallBackName:Ljava/lang/String;

    const-string v2, "finish"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public OnNetTraceUpdated(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnNetTraceUpdated:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LDNetTraceRoute"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myObjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myCallBackName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public SetUnityObject(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myObjectName:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->myCallBackName:Ljava/lang/String;

    return-void
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance p1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-direct {p1, v0, v1, v2}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;-><init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;Ljava/lang/String;I)V

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->execTrace(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-string p1, ""

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public stopTask(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->cancel(Z)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    return-void
.end method

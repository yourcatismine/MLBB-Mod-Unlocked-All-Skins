.class Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;
.super Landroid/os/AsyncTask;
.source "TracRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/TracRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExecuteTracerouteAsyncTask"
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


# instance fields
.field private isTaskStop:Z

.field private maxTtl:I

.field final synthetic this$0:Lcom/moba/unityplugin/TracRoute;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/TracRoute;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    iput p2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    iput-object p3, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    return-void
.end method

.method private launchPing(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ping -c 3 -t "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v4}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "From"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "from"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    :cond_0
    const-string/jumbo v7, "time="

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    long-to-float v6, v6

    const v7, 0x49742400    # 1000000.0f

    div-float/2addr v6, v7

    const-string v7, " time="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    :try_start_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "launchPing, close BufferedReader Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "launchPing, destroy InputStreamReader Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "launchPing, destroy process Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {p1}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$smparseIpToPingFromPing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fputipToPing(Lcom/moba/unityplugin/TracRoute;Ljava/lang/String;)V

    :cond_6
    return-object p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 5

    const-string p1, "OnTraceRtInfo"

    const-string v0, ""

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->launchPing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/moba/unityplugin/TracerouteContainer;

    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v2}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v2

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$smparseIpFromPing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$smparseTimeFromPing(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/moba/unityplugin/TracerouteContainer;-><init>(ILjava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v1}, Lcom/moba/unityplugin/TracerouteContainer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    iget-object v3, v3, Lcom/moba/unityplugin/TracRoute;->UnityMessageObj:Ljava/lang/String;

    invoke-static {v3, p1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgettraces()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doInBackground, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    iget-object v2, v2, Lcom/moba/unityplugin/TracRoute;->UnityMessageObj:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, p1, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {p1}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$mshowResultInLog(Lcom/moba/unityplugin/TracRoute;)V

    :goto_0
    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgettraces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgettraces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgettraces()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/TracerouteContainer;

    invoke-virtual {v2}, Lcom/moba/unityplugin/TracerouteContainer;->getIp()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v3}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetipToPing(Lcom/moba/unityplugin/TracRoute;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v2}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v2

    iget v4, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    if-ge v2, v4, :cond_2

    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v2, v4}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fputttl(Lcom/moba/unityplugin/TracRoute;I)V

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgettraces()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-boolean v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    if-nez v0, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetisStopAllTask()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;

    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    iget v4, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    iget-object v5, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    invoke-direct {v0, v2, v4, v5}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;-><init>(Lcom/moba/unityplugin/TracRoute;ILjava/lang/String;)V

    :try_start_0
    new-array v2, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetlistTask()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$mshowResultInLog(Lcom/moba/unityplugin/TracRoute;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v0

    iget v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    if-ge v0, v2, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    invoke-static {v0}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I

    move-result v2

    add-int/2addr v2, v1

    invoke-static {v0, v2}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$fputttl(Lcom/moba/unityplugin/TracRoute;I)V

    iget-boolean v0, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    if-nez v0, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetisStopAllTask()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;

    iget-object v2, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->this$0:Lcom/moba/unityplugin/TracRoute;

    iget v4, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->maxTtl:I

    iget-object v5, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->url:Ljava/lang/String;

    invoke-direct {v0, v2, v4, v5}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;-><init>(Lcom/moba/unityplugin/TracRoute;ILjava/lang/String;)V

    :try_start_1
    new-array v2, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetlistTask()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    invoke-static {}, Lcom/moba/unityplugin/TracRoute;->-$$Nest$sfgetlistTask()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    return-void
.end method

.method public stopTask(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->cancel(Z)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->isTaskStop:Z

    return-void
.end method

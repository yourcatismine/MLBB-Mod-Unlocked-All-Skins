.class public final Lcom/bytedance/crash/upload/j;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/upload/j$a;
    }
.end annotation


# static fields
.field private static final a:I = 0x1e

.field private static final b:I = 0x7530

.field private static final c:I = 0x64

.field private static final d:J = 0x2bf20L

.field private static final e:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Lcom/bytedance/crash/upload/j$a;",
            "Lcom/bytedance/crash/entity/d;",
            ">;"
        }
    .end annotation
.end field

.field private static final f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/bytedance/crash/upload/j$a;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/crash/entity/d;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static volatile g:Lcom/bytedance/crash/upload/j;

.field private static final k:Ljava/lang/Object;


# instance fields
.field private final h:Lcom/bytedance/crash/runtime/s;

.field private volatile i:Z

.field private final j:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/upload/j$1;

    invoke-direct {v0}, Lcom/bytedance/crash/upload/j$1;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/j;->e:Lcom/bytedance/crash/util/t;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/j;->f:Ljava/util/HashMap;

    sget-object v0, Lcom/bytedance/crash/entity/c;->DEFAULT_TOKEN:Ljava/lang/Object;

    sput-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/crash/upload/j$2;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/j$2;-><init>(Lcom/bytedance/crash/upload/j;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/j;->j:Ljava/lang/Runnable;

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    return-void
.end method

.method static synthetic a()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/upload/j;->c()V

    return-void
.end method

.method public static a(Lcom/bytedance/crash/entity/d;Ljava/lang/Object;JLjava/io/File;)V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    sget-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/bytedance/crash/entity/c;->getAllAidOnlyDataByToken(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    new-instance v0, Lcom/bytedance/crash/upload/j$8;

    invoke-direct {v0, p4, p2, p3}, Lcom/bytedance/crash/upload/j$8;-><init>(Ljava/io/File;J)V

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/upload/e;->upload(Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/bytedance/crash/entity/a$a;)Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/j;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/j;->e()V

    return-void
.end method

.method private static a(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/j;->e:Lcom/bytedance/crash/util/t;

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j$a;->get(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)Lcom/bytedance/crash/upload/j$a;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/t;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x1e

    if-lt p0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[enqueue] size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/upload/j;->d()V

    :cond_1
    return-void
.end method

.method static synthetic b()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/crash/upload/j;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/upload/j;->j:Ljava/lang/Runnable;

    return-object p0
.end method

.method private static b(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
    .locals 3

    :try_start_0
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "log_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/upload/j;->f:Ljava/util/HashMap;

    monitor-enter v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j$a;->get(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)Lcom/bytedance/crash/upload/j$a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j$a;->get(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)Lcom/bytedance/crash/upload/j$a;

    move-result-object p0

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/LinkedList;

    if-nez p0, :cond_1

    new-instance p0, Ljava/util/LinkedList;

    invoke-direct {p0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v2, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 v0, 0x64

    if-le p1, v0, :cond_2

    invoke-virtual {p0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/bytedance/crash/upload/j;)Lcom/bytedance/crash/runtime/s;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    return-object p0
.end method

.method private static c()V
    .locals 6

    sget-object v0, Lcom/bytedance/crash/upload/j;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->isInited()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2bf20

    cmp-long v5, v1, v3

    if-gez v5, :cond_1

    goto :goto_2

    :cond_1
    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/LinkedList;

    :goto_1
    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    :try_start_1
    invoke-virtual {v3}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/entity/d;

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/crash/upload/j$a;

    iget-object v5, v5, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    invoke-static {v5, v4}, Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    goto :goto_0

    :cond_4
    return-void

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    :cond_5
    :goto_2
    return-void
.end method

.method private static d()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/j$5;

    invoke-direct {v1}, Lcom/bytedance/crash/upload/j$5;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private e()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/crash/upload/j;->i:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/crash/upload/j;->i:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sget-object v1, Lcom/bytedance/crash/upload/j;->e:Lcom/bytedance/crash/util/t;

    invoke-virtual {v1}, Lcom/bytedance/crash/util/t;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/crash/upload/j$a;

    iget-object v5, v5, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/upload/j$a;

    iget v2, v2, Lcom/bytedance/crash/upload/j$a;->d:I

    :goto_1
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    const/4 v6, 0x0

    :goto_2
    const/16 v7, 0x1e

    if-ge v6, v7, :cond_3

    :try_start_1
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    :cond_2
    invoke-interface {v4, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v6

    invoke-virtual {v6, v0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    move-result-object v6

    if-eqz v6, :cond_7

    const-string v7, "upload events"

    invoke-static {v7}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    sget-object v7, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    if-ne v5, v7, :cond_5

    const/4 v7, 0x0

    goto :goto_4

    :cond_5
    if-nez v2, :cond_6

    invoke-static {v5}, Lcom/bytedance/crash/entity/c;->getAllAidOnlyDataByToken(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v7

    goto :goto_4

    :cond_6
    invoke-static {v5}, Lcom/bytedance/crash/entity/c;->getAllDataByToken(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v7

    :goto_4
    invoke-virtual {v6}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v6

    new-instance v8, Lcom/bytedance/crash/upload/j$6;

    invoke-direct {v8, p0, v2}, Lcom/bytedance/crash/upload/j$6;-><init>(Lcom/bytedance/crash/upload/j;I)V

    invoke-static {v6, v7, v8}, Lcom/bytedance/crash/upload/e;->upload(Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/bytedance/crash/entity/a$a;)Z

    :cond_7
    invoke-static {}, Lcom/bytedance/crash/runtime/g;->get()Lcom/bytedance/crash/runtime/g;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/crash/runtime/g;->writeCrashTimesFile()V

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v6

    invoke-static {v6}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_8
    iput-boolean v3, p0, Lcom/bytedance/crash/upload/j;->i:Z

    return-void

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :goto_5
    throw v1

    :goto_6
    goto :goto_5
.end method

.method public static enqueue(Lcom/bytedance/crash/entity/d;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    invoke-static {v0, p0}, Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/j$3;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/upload/j$3;-><init>(Lcom/bytedance/crash/entity/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method public static enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V
    .locals 10

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopEnsure()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-nez p0, :cond_2

    sget-object p0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->a()Lcom/bytedance/crash/CrashType;

    move-result-object v0

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_4

    goto/16 :goto_3

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    if-ne p0, v0, :cond_5

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->isInited()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2bf20

    cmp-long v5, v1, v3

    if-gez v5, :cond_5

    goto/16 :goto_2

    :cond_5
    if-eq p0, v0, :cond_7

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/config/a;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/upload/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    invoke-static {p0}, Lcom/bytedance/crash/upload/a;->fetchAidSync(Ljava/lang/Object;)V

    :cond_7
    invoke-static {}, Lcom/bytedance/crash/upload/j;->c()V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "log_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "service_monitor"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, " enqueue success"

    const-string v3, " not sampled"

    const-string v4, "EventUploadQueue"

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "service"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v5, "serviceName "

    if-nez v1, :cond_8

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getServiceNameSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j;->a(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    goto/16 :goto_1

    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_9
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v5, "message"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    const/4 v5, 0x0

    goto :goto_0

    :cond_a
    invoke-static {v1}, Lcom/bytedance/crash/util/h;->getMd5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_0
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "crash_md5"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/crash/runtime/g;->get()Lcom/bytedance/crash/runtime/g;

    move-result-object v7

    invoke-virtual {v7, v6, v5}, Lcom/bytedance/crash/runtime/g;->checkEnableExceptionBeforeSampled(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    const-string v8, "exception has been discard (enqueue) due to exceed limit: "

    if-nez v7, :cond_b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return-void

    :cond_b
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v9, "logType "

    if-nez v7, :cond_e

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getLogTypeSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-static {p0, v1}, Lcom/bytedance/crash/runtime/b;->getExceptionMessageSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "exception has been discard (enqueue) due to message not sampled: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_c
    invoke-static {}, Lcom/bytedance/crash/runtime/g;->get()Lcom/bytedance/crash/runtime/g;

    move-result-object v3

    invoke-virtual {v3, v6, v5}, Lcom/bytedance/crash/runtime/g;->checkEnableExceptionAfterSampled(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return-void

    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " message "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j;->a(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    goto :goto_1

    :cond_e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_1
    return-void

    :cond_f
    :goto_2
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j;->b(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    return-void

    :cond_10
    :goto_3
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/j$4;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/crash/upload/j$4;-><init>(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static getInstance()Lcom/bytedance/crash/upload/j;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/j;->g:Lcom/bytedance/crash/upload/j;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/upload/j;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/upload/j;->g:Lcom/bytedance/crash/upload/j;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/upload/j;

    invoke-direct {v1}, Lcom/bytedance/crash/upload/j;-><init>()V

    sput-object v1, Lcom/bytedance/crash/upload/j;->g:Lcom/bytedance/crash/upload/j;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/upload/j;->g:Lcom/bytedance/crash/upload/j;

    return-object v0
.end method

.method public static uploadOne(Lcom/bytedance/crash/entity/d;Ljava/lang/Object;)V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    sget-object v0, Lcom/bytedance/crash/upload/j;->k:Ljava/lang/Object;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/bytedance/crash/entity/c;->getAllAidOnlyDataByToken(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    new-instance v0, Lcom/bytedance/crash/upload/j$7;

    invoke-direct {v0}, Lcom/bytedance/crash/upload/j$7;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/upload/e;->upload(Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/bytedance/crash/entity/a$a;)Z

    return-void
.end method


# virtual methods
.method public end()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    iget-object v1, p0, Lcom/bytedance/crash/upload/j;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public start()V
    .locals 4

    sget-object v0, Lcom/bytedance/crash/upload/j;->e:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0}, Lcom/bytedance/crash/util/t;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    iget-object v1, p0, Lcom/bytedance/crash/upload/j;->j:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/j;->h:Lcom/bytedance/crash/runtime/s;

    iget-object v1, p0, Lcom/bytedance/crash/upload/j;->j:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

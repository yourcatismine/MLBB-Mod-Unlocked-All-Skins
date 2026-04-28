.class public Lcom/ss/android/common/applog/TaskSessionDao;
.super Ljava/lang/Object;
.source "TaskSessionDao.java"


# static fields
.field private static volatile inst:Lcom/ss/android/common/applog/TaskSessionDao;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/android/common/applog/TaskSessionDao;->context:Landroid/content/Context;

    return-void
.end method

.method public static genSessionId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->genSession()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static genTeaEventIndex()J
    .locals 2

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->genEventIndex()J

    move-result-wide v0

    return-wide v0
.end method

.method public static inst(Landroid/content/Context;)Lcom/ss/android/common/applog/TaskSessionDao;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/TaskSessionDao;->inst:Lcom/ss/android/common/applog/TaskSessionDao;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/TaskSessionDao;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/TaskSessionDao;->inst:Lcom/ss/android/common/applog/TaskSessionDao;

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/TaskSessionDao;

    invoke-direct {v1, p0}, Lcom/ss/android/common/applog/TaskSessionDao;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/ss/android/common/applog/TaskSessionDao;->inst:Lcom/ss/android/common/applog/TaskSessionDao;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/ss/android/common/applog/TaskSessionDao;->inst:Lcom/ss/android/common/applog/TaskSessionDao;

    return-object p0
.end method


# virtual methods
.method public saveTaskSession(Lcom/ss/android/common/applog/task/d;Lorg/json/JSONObject;)Landroid/util/Pair;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ss/android/common/applog/task/d;",
            "Lorg/json/JSONObject;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "save task session to db : "

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "magic_tag"

    const-string/jumbo v4, "ss_app_log"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "header"

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "datetime"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getStartTime()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "local_time_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v4, "session_id"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "bg_session"

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->hasFrontSession()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "from_session"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getFrontSessionId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->hasEndSession()Z

    move-result v4

    if-eqz v4, :cond_2

    const-string/jumbo v4, "to_session"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getEndSessionId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string v4, "duration"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getDurationInSecond()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v4, "session_type"

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->getSessionType()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "is_background"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/ss/android/common/applog/AppLog;->tryPutEventIndex(Lorg/json/JSONObject;)V

    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string/jumbo v3, "terminate"

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/util/ConcurrentModificationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object p2, p0, Lcom/ss/android/common/applog/TaskSessionDao;->context:Landroid/content/Context;

    invoke-static {p2}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object p2

    invoke-virtual {p2, p1, v5}, Lcom/ss/android/common/applog/DBHelper;->insertLog(Ljava/lang/String;I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v1
.end method

.method public saveTaskSession(Lcom/ss/android/common/applog/task/d;)V
    .locals 1

    invoke-static {p1}, Lcom/ss/android/common/applog/task/d;->copyOf(Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;

    invoke-direct {v0}, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;-><init>()V

    iput-object p1, v0, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;->taskSession:Lcom/ss/android/common/applog/task/d;

    iget-object p1, p0, Lcom/ss/android/common/applog/TaskSessionDao;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/common/applog/AppLog;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/AppLog;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V

    :cond_0
    return-void
.end method

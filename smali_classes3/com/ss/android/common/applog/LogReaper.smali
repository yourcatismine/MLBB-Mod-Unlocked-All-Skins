.class Lcom/ss/android/common/applog/LogReaper;
.super Ljava/lang/Thread;
.source "LogReaper.java"


# static fields
.field static final CONTENT_TYPE:Ljava/lang/String; = "application/octet-stream;tt-data=b"

.field static final NOT_ALLOW_SEND:I = -0x1

.field static final SEND_ERROR:I = 0x0

.field static final SEND_SUCCESS:I = 0xc8


# instance fields
.field private mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

.field private final mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mDateFormat:Ljava/text/SimpleDateFormat;

.field private final mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

.field private volatile mExternalBatchEventInterval:J

.field private final mHeader:Lorg/json/JSONObject;

.field private mLastBatchEventTime:J

.field private volatile mLatestForgroundSessionTime:J

.field private mMinLog:J

.field private final mQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/LogQueueItem;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mScanInterval:J

.field private mScanTime:J

.field private mSendLaunchTimely:I

.field private mSession:Lcom/ss/android/common/applog/LogSession;

.field private final mSessionHookList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;"
        }
    .end annotation
.end field

.field private final mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile mTimeSync:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/LinkedList;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/List;Lcom/ss/android/common/applog/LogSession;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/LogQueueItem;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;",
            "Lcom/ss/android/common/applog/LogSession;",
            "Ljava/util/concurrent/ConcurrentHashMap;",
            "Ljava/util/concurrent/ConcurrentHashMap;",
            ")V"
        }
    .end annotation

    const-string v0, "LogReaper"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mDateFormat:Ljava/text/SimpleDateFormat;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mScanTime:J

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mExternalBatchEventInterval:J

    const/4 v0, 0x1

    iput v0, p0, Lcom/ss/android/common/applog/LogReaper;->mSendLaunchTimely:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mTimeSync:Lorg/json/JSONObject;

    const-wide/32 v0, 0x1d4c0

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mScanInterval:J

    iput-object p1, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    iput-object p4, p0, Lcom/ss/android/common/applog/LogReaper;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p5, p0, Lcom/ss/android/common/applog/LogReaper;->mSessionHookList:Ljava/util/List;

    invoke-direct {p0, p6}, Lcom/ss/android/common/applog/LogReaper;->updateSession(Lcom/ss/android/common/applog/LogSession;)V

    iput-object p7, p0, Lcom/ss/android/common/applog/LogReaper;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p8, p0, Lcom/ss/android/common/applog/LogReaper;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance p2, Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-direct {p2, p1}, Lcom/ss/android/common/applog/DisasterRecovery;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_URL()[Ljava/lang/String;

    move-result-object p1

    array-length p2, p1

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_0

    aget-object p4, p1, p3

    iget-object p5, p0, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-virtual {p5, p4}, Lcom/ss/android/common/applog/DisasterRecovery;->registerUrl(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private batchSession(J)V
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "try to batch session  id < "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ss/android/common/applog/DBHelper;->getSession(J)Lcom/ss/android/common/applog/LogSession;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/ss/android/common/applog/LogReaper;->switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJ)V

    new-instance p2, Lcom/ss/android/common/applog/LogQueueCleanSession;

    invoke-direct {p2}, Lcom/ss/android/common/applog/LogQueueCleanSession;-><init>()V

    iget-wide v0, p1, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v0, p2, Lcom/ss/android/common/applog/LogQueueCleanSession;->max_session:J

    iget-object p1, p0, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_1
    :goto_0
    return-void
.end method

.method private checkHistoryTerminate(Lcom/ss/android/common/applog/LogItem;)Z
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "_gen_time"

    const-string v4, "header"

    const-string v5, "checkHistoryTerminate"

    const-string/jumbo v6, "time_sync"

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mDateFormat:Ljava/text/SimpleDateFormat;

    new-instance v7, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mDateFormat:Ljava/text/SimpleDateFormat;

    iget-wide v8, v1, Lcom/ss/android/common/applog/LogReaper;->mLatestForgroundSessionTime:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_0

    return v8

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v9, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-direct {v0, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    move-object v9, v0

    if-eqz v9, :cond_a

    const-string/jumbo v10, "terminate"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_5

    :cond_1
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-eqz v11, :cond_9

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-gtz v0, :cond_2

    goto/16 :goto_4

    :cond_2
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3

    return v8

    :cond_3
    const-string v13, "datetime"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_8

    invoke-virtual {v13, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_4

    goto/16 :goto_3

    :cond_4
    const-string v14, "duration"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    :try_start_1
    sget-object v14, Lcom/ss/android/common/applog/AppLog;->sDateFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {v14, v13}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/Date;->getTime()J

    move-result-wide v13
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v15, v9

    int-to-long v8, v0

    const-wide/16 v16, 0x3e8

    mul-long v8, v8, v16

    add-long/2addr v13, v8

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v15, v9

    invoke-static {v5, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-wide/16 v13, 0x0

    :goto_1
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mDateFormat:Ljava/text/SimpleDateFormat;

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v7, 0x1

    return v7

    :cond_5
    const-string v0, "event"

    move-object v7, v15

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "event_v3"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "log_data"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "item_impression"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "launch"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_filter_terminate:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return v12

    :cond_6
    :try_start_2
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    iget-wide v13, v2, Lcom/ss/android/common/applog/LogItem;->id:J

    invoke-virtual {v0, v13, v14, v8}, Lcom/ss/android/common/applog/DBHelper;->updateLogData(JLjava/lang/String;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "magic_tag"

    const-string/jumbo v9, "ss_app_log"

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v2, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_7
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v12}, Lcom/ss/android/common/applog/DBHelper;->insertLog(Ljava/lang/String;I)J

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_split_terminate:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {v5, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    const/4 v2, 0x1

    return v2

    :cond_8
    :goto_3
    const/4 v2, 0x1

    return v2

    :cond_9
    :goto_4
    const/4 v2, 0x1

    return v2

    :cond_a
    :goto_5
    const/4 v2, 0x1

    return v2
.end method

.method private cleanLog()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/DBHelper;->cleanExpireLog()V

    return-void
.end method

.method private existDid()Z
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    const-string v1, "device_id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method static getTeaEventIndexFromData(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "event_v3"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v2, "tea_event_index"

    const/4 v3, 0x0

    if-eqz p0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-string p0, "event"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_1
    if-ge v3, v1, :cond_1

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method static getTerminateSessionIdFromData(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p0, "terminate"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string/jumbo v4, "session_id"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method private printScanLogInfo(Lcom/ss/android/common/applog/LogItem;)V
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "scan log: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "null"

    if-nez p1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_0
    iget-wide v2, p1, Lcom/ss/android/common/applog/LogItem;->id:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/ss/android/common/applog/LogItem;->timestamp:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/ss/android/common/applog/LogItem;->retry_count:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/ss/android/common/applog/LogItem;->retry_time:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ";"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_2
    const-string/jumbo p1, "terminate"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "local_time_ms"

    const-string v6, "datetime"

    const-string/jumbo v7, "session_id"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_4

    const/4 v8, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_4

    invoke-virtual {p1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_3

    const-string/jumbo v10, "terminate: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "duration"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_4
    const-string p1, "event"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_5

    const-string v8, "event: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const-string p1, "event_v3"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_6

    const-string v8, "eventV3: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    const-string p1, "launch"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_8

    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v5, v8, :cond_8

    invoke-virtual {p1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_7

    const-string v9, "launch: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "is_background"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_8
    const-string p1, "log_data"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_9

    const-string v1, "misc: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    const-string p1, "item_impression"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_a

    const-string v1, "impr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized processItem(Lcom/ss/android/common/applog/LogQueueItem;)V
    .locals 9

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isTouristMode()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isEnableEventInTouristMode()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    instance-of v0, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    if-eqz v0, :cond_3

    check-cast p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    iget-boolean v0, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->isFlush:Z

    if-eqz v0, :cond_2

    iget-object v2, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-wide v5, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->min_event:J

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/ss/android/common/applog/LogReaper;->switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJZZ)V

    invoke-direct {p0}, Lcom/ss/android/common/applog/LogReaper;->trimLogDb()V

    goto :goto_0

    :cond_2
    iget-object v1, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    iget-object v2, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->launch_session:Lcom/ss/android/common/applog/LogSession;

    iget-boolean v3, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->event_only:Z

    iget-wide v4, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->min_event:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/ss/android/common/applog/LogReaper;->switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJ)V

    iget-object p1, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->launch_session:Lcom/ss/android/common/applog/LogSession;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/LogReaper;->updateSession(Lcom/ss/android/common/applog/LogSession;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/ss/android/common/applog/LogQueueCleanSession;

    if-eqz v0, :cond_4

    check-cast p1, Lcom/ss/android/common/applog/LogQueueCleanSession;

    iget-wide v0, p1, Lcom/ss/android/common/applog/LogQueueCleanSession;->max_session:J

    invoke-direct {p0, v0, v1}, Lcom/ss/android/common/applog/LogReaper;->batchSession(J)V

    goto :goto_0

    :cond_4
    instance-of v0, p1, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;

    if-eqz v0, :cond_5

    check-cast p1, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;

    iget-object p1, p1, Lcom/ss/android/common/applog/LogQueueSaveAndSendTaskSession;->taskSession:Lcom/ss/android/common/applog/task/d;

    if-eqz p1, :cond_5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-static {v1, v0}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    iget-object v1, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/common/applog/TaskSessionDao;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/TaskSessionDao;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/ss/android/common/applog/TaskSessionDao;->saveTaskSession(Lcom/ss/android/common/applog/task/d;Lorg/json/JSONObject;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_5

    invoke-direct {p0, p1, v0, v1}, Lcom/ss/android/common/applog/LogReaper;->trySendLog(Ljava/lang/String;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_5
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private scanLog()Z
    .locals 10

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isTouristMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isEnableEventInTouristMode()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-wide v2, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v6, p0, Lcom/ss/android/common/applog/LogReaper;->mScanTime:J

    sub-long/2addr v2, v6

    iget-wide v6, p0, Lcom/ss/android/common/applog/LogReaper;->mScanInterval:J

    cmp-long v0, v2, v6

    if-lez v0, :cond_2

    iput-wide v4, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    invoke-direct {p0}, Lcom/ss/android/common/applog/LogReaper;->cleanLog()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/ss/android/common/applog/LogReaper;->mScanTime:J

    :cond_2
    iget-wide v2, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_3

    return v1

    :cond_3
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    iget-wide v2, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    invoke-virtual {v0, v2, v3}, Lcom/ss/android/common/applog/DBHelper;->getLog(J)Lcom/ss/android/common/applog/LogItem;

    move-result-object v2

    const-wide/16 v3, -0x1

    if-nez v2, :cond_4

    iput-wide v3, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    return v1

    :cond_4
    iget-wide v5, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    iget-wide v7, v2, Lcom/ss/android/common/applog/LogItem;->id:J

    cmp-long v9, v5, v7

    if-gez v9, :cond_5

    iget-wide v5, v2, Lcom/ss/android/common/applog/LogItem;->id:J

    iput-wide v5, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    goto :goto_0

    :cond_5
    iget-wide v5, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, p0, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    :goto_0
    iget-object v5, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    const/4 v6, 0x1

    if-eqz v5, :cond_12

    iget-object v5, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_6

    :cond_6
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAdjustTerminate()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-direct {p0, v2}, Lcom/ss/android/common/applog/LogReaper;->checkHistoryTerminate(Lcom/ss/android/common/applog/LogItem;)Z

    move-result v5

    if-nez v5, :cond_7

    return v6

    :cond_7
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getWaitDid()J

    move-result-wide v7

    cmp-long v5, v7, v3

    if-eqz v5, :cond_b

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "header"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    const-string v7, "device_id"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v4, :cond_9

    invoke-static {v5}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v5, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-static {v5, v4}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v5, "header"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v3

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v3

    :cond_8
    return v1

    :cond_9
    const-string v7, "device_id"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-static {v5}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_a

    const-string v7, "device_id"

    invoke-virtual {v4, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "header"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :cond_a
    return v1

    :catchall_1
    :cond_b
    :goto_1
    :try_start_5
    iget v3, v2, Lcom/ss/android/common/applog/LogItem;->type:I

    const/16 v4, 0xc8

    if-nez v3, :cond_c

    invoke-direct {p0, v2}, Lcom/ss/android/common/applog/LogReaper;->printScanLogInfo(Lcom/ss/android/common/applog/LogItem;)V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_URL()[Ljava/lang/String;

    move-result-object v3

    iget-object v5, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-direct {p0, v3, v5, v6}, Lcom/ss/android/common/applog/LogReaper;->sendBatchLog([Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :cond_c
    const/16 v3, 0xc8

    :goto_2
    if-ne v3, v4, :cond_d

    const/4 v4, 0x1

    goto :goto_3

    :catchall_2
    move-exception v3

    const-string/jumbo v4, "scanLog send exception: "

    invoke-static {v4, v3}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v3, 0x0

    :cond_d
    const/4 v4, 0x0

    :goto_3
    const/4 v5, -0x1

    if-ne v3, v5, :cond_e

    return v6

    :cond_e
    iget-object v3, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    if-eqz v4, :cond_f

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    goto :goto_4

    :cond_f
    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    :goto_4
    invoke-static {v3, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    iget v3, v2, Lcom/ss/android/common/applog/LogItem;->type:I

    if-nez v3, :cond_10

    iget-object v3, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    invoke-static {v3}, Lcom/ss/android/common/applog/LogReaper;->getTeaEventIndexFromData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    goto :goto_5

    :cond_10
    const/4 v3, 0x0

    :goto_5
    iget-object v5, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    iget-wide v7, v2, Lcom/ss/android/common/applog/LogItem;->id:J

    invoke-virtual {v0, v7, v8, v4}, Lcom/ss/android/common/applog/DBHelper;->onLogSent(JZ)Z

    move-result v0

    if-nez v4, :cond_12

    if-eqz v0, :cond_12

    iget v0, v2, Lcom/ss/android/common/applog/LogItem;->type:I

    if-nez v0, :cond_12

    if-eqz v3, :cond_11

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v3, v0, v1

    const/4 v2, 0x3

    invoke-static {v2, v1, v0}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    :cond_11
    invoke-static {v5}, Lcom/ss/android/common/applog/LogReaper;->getTerminateSessionIdFromData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const/4 v0, 0x4

    invoke-static {v0, v1, v2}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_expire:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v5, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_12
    :goto_6
    return v6
.end method

.method private sendBatchLog([Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 5

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInterceptAppLog:Z

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    if-eqz v0, :cond_1

    iget-object v3, p0, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/ss/android/common/applog/DisasterRecovery;->checkRatioDowngrade(J)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-ne v1, v0, :cond_2

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_backoff_ratio:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return v1

    :cond_2
    if-eqz p1, :cond_4

    array-length v1, p1

    if-lez v1, :cond_4

    :goto_1
    array-length v1, p1

    if-ge v2, v1, :cond_4

    invoke-direct {p0, v2, p1, p2, p3}, Lcom/ss/android/common/applog/LogReaper;->sendLog(I[Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return v0
.end method

.method private sendLog(I[Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 26

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    const-string/jumbo v13, "server_time"

    const-string v14, "blocklist"

    const-string v15, "app_log response: "

    aget-object v4, v3, v2

    :try_start_0
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, v1, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    if-eqz v5, :cond_1

    invoke-virtual {v5, v4}, Lcom/ss/android/common/applog/DisasterRecovery;->isCanSend(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sCustomInfo:Lcom/ss/android/common/applog/AppLog$ICustomInfo;

    if-eqz v0, :cond_0

    sget-object v4, Lcom/ss/android/common/applog/AppLog;->sCustomInfo:Lcom/ss/android/common/applog/AppLog$ICustomInfo;

    const-string/jumbo v5, "service_monitor"

    const-string v6, "applog_send_tuibi"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-interface/range {v4 .. v9}, Lcom/ss/android/common/applog/AppLog$ICustomInfo;->monitorEvent(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    :cond_0
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->f_congestion_control:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const/4 v0, -0x1

    return v0

    :cond_1
    const/4 v12, 0x1

    invoke-static {v4, v12}, Lcom/ss/android/common/applog/NetUtil;->addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/ss/android/common/applog/NetUtil;->KEYS_REPORT_QUERY:[Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/ss/android/common/applog/NetUtil;->filterQuery(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v4, "UTF-8"

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, [B

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogHttpHeader()Ljava/util/Map;

    move-result-object v21

    invoke-static/range {v16 .. v16}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    const/16 v24, 0x0

    if-nez v4, :cond_3

    if-eqz p4, :cond_3

    iget-object v4, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogEncryptSwitch()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v4, :cond_3

    const/4 v4, 0x0

    :try_start_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v7, "key"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "iv"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    aput-object v7, v8, v24

    aput-object v6, v8, v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v8}, Lcom/ss/android/deviceregister/core/cache/internal/c;->isValidKeyIv([Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v6, :cond_2

    goto :goto_0

    :catchall_0
    :cond_2
    move-object v4, v8

    :catchall_1
    :goto_0
    move-object v8, v4

    :try_start_3
    iget-object v6, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/4 v7, 0x0

    const/4 v11, 0x0

    const/16 v18, 0x1

    move-object/from16 v4, v16

    move-object/from16 v9, p3

    move-object/from16 v10, v21

    const/16 v25, 0x1

    move/from16 v12, v18

    :try_start_4
    invoke-static/range {v4 .. v12}, Lcom/ss/android/common/applog/NetUtil;->sendEncryptLog(Ljava/lang/String;[BLandroid/content/Context;Z[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catch_0
    const/16 v25, 0x1

    :catch_1
    :try_start_5
    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    const/16 v18, 0x1

    const-string v19, "application/octet-stream;tt-data=b"

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    invoke-static/range {v16 .. v23}, Lcom/ss/android/common/applog/NetUtil;->sendRawLog(Ljava/lang/String;[BZLjava/lang/String;ZLjava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const/16 v25, 0x1

    const/16 v18, 0x1

    const-string v19, "application/octet-stream;tt-data=b"

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    invoke-static/range {v16 .. v23}, Lcom/ss/android/common/applog/NetUtil;->sendRawLog(Ljava/lang/String;[BZLjava/lang/String;ZLjava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_6

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "ss_app_log"

    const-string v5, "magic_tag"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string/jumbo v0, "success"

    const-string v5, "message"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v0, :cond_5

    const/4 v12, 0x1

    goto :goto_2

    :cond_5
    const/4 v12, 0x0

    :goto_2
    const-wide/16 v5, 0x3e8

    const-wide/16 v7, 0x0

    if-eqz v12, :cond_6

    :try_start_6
    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v0, v9, v7

    if-lez v0, :cond_6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v13, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    div-long/2addr v9, v5

    const-string v11, "local_time"

    invoke-virtual {v0, v11, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iput-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mTimeSync:Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catch_2
    :cond_6
    :try_start_7
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getEnableEventUserId()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string/jumbo v0, "user_id"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    sput-wide v9, Lcom/ss/android/common/applog/AppLog;->sUserIdFromResp:J

    const-string/jumbo v0, "user_type"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserTypeFromResp:I

    const-string/jumbo v0, "user_is_login"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserIsLoginFromResp:I

    const-string/jumbo v0, "user_is_auth"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserIsAuthFromResp:I

    :cond_7
    const-string v0, "batch_event_interval"

    invoke-virtual {v4, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    mul-long v7, v7, v5

    invoke-static {v7, v8}, Lcom/ss/android/common/applog/AppLog;->checkValidInterval(J)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v7, v8}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    goto :goto_3

    :cond_8
    iget-wide v5, v1, Lcom/ss/android/common/applog/LogReaper;->mExternalBatchEventInterval:J

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    cmp-long v0, v5, v7

    if-eqz v0, :cond_9

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v5, v1, Lcom/ss/android/common/applog/LogReaper;->mExternalBatchEventInterval:J

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_9
    :goto_3
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    if-eqz v0, :cond_a

    invoke-virtual {v0, v4}, Lcom/ss/android/common/applog/DisasterRecovery;->updateRatioDowngradeParams(Lorg/json/JSONObject;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :cond_a
    :try_start_8
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v5, "v1"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    const-string v5, "block"

    if-eqz v0, :cond_c

    :try_start_9
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_c

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_c

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_b

    iget-object v9, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v9, v8, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_c
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v4, "v3"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_10

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v6, 0x0

    :goto_5
    if-ge v6, v4, :cond_10

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_d

    iget-object v8, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v8, v7, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_e
    const-string v0, "block list is empty"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_f
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    :cond_10
    :try_start_a
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    if-eqz v0, :cond_11

    invoke-virtual {v0, v2, v3}, Lcom/ss/android/common/applog/DisasterRecovery;->handleSuccess(I[Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :cond_11
    if-eqz v12, :cond_12

    const/16 v24, 0xc8

    :cond_12
    :goto_6
    return v24

    :catchall_3
    move-exception v0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v4

    if-eqz v4, :cond_13

    iget-object v4, v1, Lcom/ss/android/common/applog/LogReaper;->mDisasterRecovery:Lcom/ss/android/common/applog/DisasterRecovery;

    if-eqz v4, :cond_13

    invoke-virtual {v4, v2, v3, v0}, Lcom/ss/android/common/applog/DisasterRecovery;->handleException(I[Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_13
    goto :goto_8

    :goto_7
    throw v0

    :goto_8
    goto :goto_7
.end method

.method private switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJ)V
    .locals 8

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v7}, Lcom/ss/android/common/applog/LogReaper;->switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJZZ)V

    return-void
.end method

.method private switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJZZ)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v12, p2

    move/from16 v13, p7

    const-string/jumbo v2, "send launch: "

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isTouristMode()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->isEnableEventInTouristMode()Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getWaitDid()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_1

    iget-object v5, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v5, v3, v4}, Lcom/ss/android/deviceregister/core/e;->tryWaitDeviceInit(Landroid/content/Context;J)V

    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->existDid()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v4, v1, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    const-string v5, "device_id"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    :goto_0
    :try_start_1
    monitor-exit p0

    goto :goto_2

    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_1
    :goto_2
    iget-object v3, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v14

    if-nez v0, :cond_2

    if-nez v12, :cond_2

    return-void

    :cond_2
    const/4 v11, 0x1

    if-eqz v0, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->existDid()Z

    move-result v2

    if-nez v2, :cond_3

    return-void

    :cond_3
    new-array v10, v11, [J

    const-wide/16 v16, 0x0

    const/4 v9, 0x0

    if-eqz p3, :cond_4

    aput-wide p4, v10, v9

    goto :goto_3

    :cond_4
    aput-wide v16, v10, v9

    :goto_3
    iget-object v8, v1, Lcom/ss/android/common/applog/LogReaper;->mSessionHookList:Ljava/util/List;

    new-array v7, v11, [Ljava/lang/String;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    monitor-enter p0

    :try_start_2
    iget-object v2, v1, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-static {v2, v5}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getIHeaderCustomTimelyCallback()Lcom/service/middleware/applog/b;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-interface {v2, v5}, Lcom/service/middleware/applog/b;->updateHeader(Lorg/json/JSONObject;)V

    :cond_5
    iget-object v6, v1, Lcom/ss/android/common/applog/LogReaper;->mTimeSync:Lorg/json/JSONObject;

    move-object v2, v14

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v18, v6

    move/from16 v6, p3

    move-object/from16 v19, v7

    move-object v7, v10

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    const/4 v15, 0x0

    move-object/from16 v9, v20

    move-object/from16 v20, v10

    move/from16 v10, p6

    move-object/from16 v11, v18

    invoke-virtual/range {v2 .. v11}, Lcom/ss/android/common/applog/DBHelper;->batchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;Lorg/json/JSONObject;Z[J[Ljava/lang/String;Ljava/util/List;ZLorg/json/JSONObject;)J

    move-result-wide v2

    cmp-long v4, v2, v16

    if-lez v4, :cond_15

    aget-object v4, v19, v15

    aget-wide v5, v20, v15

    cmp-long v7, v5, p4

    if-lez v7, :cond_7

    if-nez p6, :cond_6

    if-eqz v13, :cond_7

    :cond_6
    new-instance v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    invoke-direct {v5}, Lcom/ss/android/common/applog/LogQueueSwitchSession;-><init>()V

    iput-object v0, v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    iput-object v12, v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;->launch_session:Lcom/ss/android/common/applog/LogSession;

    const/4 v6, 0x1

    iput-boolean v6, v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;->event_only:Z

    aget-wide v7, v20, v15

    iput-wide v7, v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;->min_event:J

    iput-boolean v13, v5, Lcom/ss/android/common/applog/LogQueueSwitchSession;->isFlush:Z

    iget-object v7, v1, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    monitor-enter v7

    :try_start_3
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v0, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v7

    goto :goto_4

    :catchall_1
    move-exception v0

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :cond_7
    const/4 v6, 0x1

    :goto_4
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAdjustTerminate()Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, Lcom/ss/android/common/applog/LogItem;

    invoke-direct {v0}, Lcom/ss/android/common/applog/LogItem;-><init>()V

    iput-wide v2, v0, Lcom/ss/android/common/applog/LogItem;->id:J

    iput-object v4, v0, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    iput v15, v0, Lcom/ss/android/common/applog/LogItem;->type:I

    invoke-direct {v1, v0}, Lcom/ss/android/common/applog/LogReaper;->checkHistoryTerminate(Lcom/ss/android/common/applog/LogItem;)Z

    move-result v4

    iget-object v0, v0, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    if-nez v4, :cond_8

    return-void

    :cond_8
    move-object v4, v0

    :cond_9
    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    :try_start_4
    const-string/jumbo v0, "switchSession begin to send batch logs"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_URL()[Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v4, v6}, Lcom/ss/android/common/applog/LogReaper;->sendBatchLog([Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const/4 v5, -0x1

    if-ne v0, v5, :cond_a

    return-void

    :cond_a
    const/16 v5, 0xc8

    if-ne v0, v5, :cond_b

    const/4 v11, 0x1

    goto :goto_5

    :cond_b
    const/4 v11, 0x0

    :goto_5
    if-eqz v11, :cond_c

    if-eqz v12, :cond_c

    :try_start_5
    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->existDid()Z

    move-result v0

    if-eqz v0, :cond_c

    iput-boolean v6, v12, Lcom/ss/android/common/applog/LogSession;->launch_sent:Z

    iget-wide v7, v12, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-virtual {v14, v7, v8}, Lcom/ss/android/common/applog/DBHelper;->setSessionLaunchSent(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    move v9, v11

    goto :goto_6

    :catchall_3
    move-exception v0

    const/4 v9, 0x0

    :goto_6
    const-string/jumbo v5, "switchSession send batch logs exception: "

    invoke-static {v5, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v11, v9

    :cond_c
    :goto_7
    invoke-static {v4}, Lcom/ss/android/common/applog/LogReaper;->getTeaEventIndexFromData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v11, :cond_d

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    goto :goto_8

    :cond_d
    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    :goto_8
    invoke-static {v4, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    invoke-virtual {v14, v2, v3, v11}, Lcom/ss/android/common/applog/DBHelper;->onLogSent(JZ)Z

    move-result v5

    if-nez v11, :cond_e

    if-eqz v5, :cond_e

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v0, v5, v15

    const/4 v0, 0x3

    invoke-static {v0, v15, v5}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    invoke-static {v4}, Lcom/ss/android/common/applog/LogReaper;->getTerminateSessionIdFromData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v0, v5, v15

    const/4 v0, 0x4

    invoke-static {v0, v15, v5}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_expire:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v4, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_e
    if-nez v11, :cond_15

    iget-wide v4, v1, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    cmp-long v0, v4, v16

    if-gez v0, :cond_15

    iput-wide v2, v1, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    goto/16 :goto_a

    :catchall_4
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw v0

    :cond_f
    const/4 v6, 0x1

    if-eqz v12, :cond_15

    iget-object v0, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, v1, Lcom/ss/android/common/applog/LogReaper;->mSendLaunchTimely:I

    if-lez v0, :cond_15

    iget-boolean v0, v12, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez v0, :cond_15

    :try_start_7
    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->existDid()Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    :cond_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "magic_tag"

    const-string/jumbo v4, "ss_app_log"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    monitor-enter p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :try_start_8
    iget-object v4, v1, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-static {v4, v3}, Lcom/ss/android/deviceregister/base/e;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :try_start_9
    iget-object v4, v1, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/ss/android/common/applog/ApplogHeaderUtils;->updateAppLogHeader(Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getIHeaderCustomTimelyCallback()Lcom/service/middleware/applog/b;

    move-result-object v4

    if-eqz v4, :cond_11

    invoke-interface {v4, v3}, Lcom/service/middleware/applog/b;->updateHeader(Lorg/json/JSONObject;)V

    :cond_11
    const-string v4, "header"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "datetime"

    iget-wide v7, v12, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {v7, v8}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v5, "session_id"

    iget-object v7, v12, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "local_time_ms"

    iget-wide v7, v12, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v4, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v5, "tea_event_index"

    iget-wide v7, v12, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    invoke-virtual {v4, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-boolean v5, v12, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-eqz v5, :cond_12

    const-string v5, "is_background"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_12
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_13

    const-string v5, "ab_sdk_version"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_13
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v4, "launch"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0, v6}, Lcom/ss/android/common/applog/AppLog;->fillKeyIvForEncryptResp(Lorg/json/JSONObject;Z)[Ljava/lang/String;

    sget-object v4, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v4, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/ss/android/common/applog/LogSession;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_URL()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0, v6}, Lcom/ss/android/common/applog/LogReaper;->sendBatchLog([Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    const/16 v2, 0xc8

    if-ne v2, v0, :cond_14

    iput-boolean v6, v12, Lcom/ss/android/common/applog/LogSession;->launch_sent:Z

    iget-wide v4, v12, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-virtual {v14, v4, v5}, Lcom/ss/android/common/applog/DBHelper;->setSessionLaunchSent(J)V

    iget-object v0, v14, Lcom/ss/android/common/applog/DBHelper;->mSendTimelySuccessLaunchSet:Ljava/util/Set;

    iget-wide v4, v12, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_9

    :cond_14
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :goto_9
    iget-object v0, v14, Lcom/ss/android/common/applog/DBHelper;->mSendTimelyLaunchSet:Ljava/util/Set;

    iget-wide v4, v12, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->is_first_launch:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/EventVerify;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v0

    const-string v2, "launch"

    invoke-virtual {v0, v2, v3}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Lorg/json/JSONArray;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_a

    :catchall_5
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :try_start_b
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    move-exception v0

    sget-object v2, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string/jumbo v2, "send launch exception: "

    invoke-static {v2, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_15
    :goto_a
    return-void
.end method

.method private trimLogDb()V
    .locals 8

    invoke-direct {p0}, Lcom/ss/android/common/applog/LogReaper;->cleanLog()V

    sget-wide v0, Lcom/ss/android/common/applog/AppLog;->sLogDbSizeLimit:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/DBHelper;->getDbSize()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-lez v1, :cond_1

    sget-wide v6, Lcom/ss/android/common/applog/AppLog;->sLogDbSizeLimit:J

    cmp-long v1, v4, v6

    if-lez v1, :cond_1

    const-wide/32 v4, 0x5265c00

    invoke-virtual {v0, v4, v5}, Lcom/ss/android/common/applog/DBHelper;->cleanExpireLog(J)V

    :cond_1
    invoke-virtual {v0}, Lcom/ss/android/common/applog/DBHelper;->getDbSize()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-lez v1, :cond_2

    sget-wide v1, Lcom/ss/android/common/applog/AppLog;->sLogDbSizeLimit:J

    const-wide/16 v6, 0x2

    mul-long v1, v1, v6

    cmp-long v3, v4, v1

    if-lez v3, :cond_2

    invoke-virtual {v0}, Lcom/ss/android/common/applog/DBHelper;->clearAllEvents()V

    :cond_2
    return-void
.end method

.method private trySendLog(Ljava/lang/String;J)V
    .locals 5

    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "begin to trySendLog"

    invoke-static {v2}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_URL()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v2, p1, v3}, Lcom/ss/android/common/applog/LogReaper;->sendBatchLog([Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, -0x1

    if-ne v2, v4, :cond_0

    return-void

    :cond_0
    const/16 v4, 0xc8

    if-ne v2, v4, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    const-string/jumbo v3, "trySendLog exception: "

    invoke-static {v3, v2}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    :goto_1
    invoke-static {p1, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    const-wide/16 v2, 0x1

    sub-long v2, p2, v2

    invoke-virtual {v0, v2, v3}, Lcom/ss/android/common/applog/DBHelper;->getLog(J)Lcom/ss/android/common/applog/LogItem;

    move-result-object p1

    invoke-virtual {v0, p2, p3, v1}, Lcom/ss/android/common/applog/DBHelper;->onLogSent(JZ)Z

    move-result p2

    if-nez v1, :cond_3

    if-eqz p2, :cond_3

    iget-object p1, p1, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_expire:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_3
    return-void
.end method

.method private updateSession(Lcom/ss/android/common/applog/LogSession;)V
    .locals 6

    iput-object p1, p0, Lcom/ss/android/common/applog/LogReaper;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide/16 v1, 0x0

    const-string v3, "latest_forground_session_time"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ss/android/common/applog/LogReaper;->mLatestForgroundSessionTime:J

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updateSession last session time: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/ss/android/common/applog/LogReaper;->mLatestForgroundSessionTime:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    const-string v2, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/ss/android/common/applog/LogSession;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    iget-boolean v1, p1, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez v1, :cond_1

    iget-wide v1, p1, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    iput-wide v1, p0, Lcom/ss/android/common/applog/LogReaper;->mLatestForgroundSessionTime:J

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-wide v0, p0, Lcom/ss/android/common/applog/LogReaper;->mLatestForgroundSessionTime:J

    invoke-interface {p1, v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    return-void
.end method


# virtual methods
.method declared-synchronized filterHeader()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->filterHeader(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 19

    move-object/from16 v9, p0

    const-string v0, "LogReaper start"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->cleanLog()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/ss/android/common/applog/LogReaper;->mScanTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    const/4 v0, 0x0

    const/4 v10, 0x0

    move-object v1, v0

    :goto_0
    const/4 v11, 0x0

    :goto_1
    if-nez v1, :cond_2

    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    monitor-enter v2

    :try_start_0
    iget-object v3, v9, Lcom/ss/android/common/applog/LogReaper;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_0

    monitor-exit v2

    goto/16 :goto_c

    :cond_0
    iget-object v3, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v1, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/LogQueueItem;

    :cond_1
    monitor-exit v2

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_2
    move-object v12, v1

    if-eqz v12, :cond_3

    invoke-direct {v9, v12}, Lcom/ss/android/common/applog/LogReaper;->processItem(Lcom/ss/android/common/applog/LogQueueItem;)V

    move-object v1, v0

    goto :goto_1

    :cond_3
    iget-object v1, v9, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    const-wide/16 v3, 0x2710

    const-wide/16 v13, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_5

    cmp-long v5, v1, v13

    if-gtz v5, :cond_4

    move-wide v7, v13

    goto :goto_3

    :cond_4
    move-wide v7, v3

    goto :goto_3

    :cond_5
    move-wide v7, v1

    :goto_3
    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz v2, :cond_6

    iget-boolean v1, v2, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez v1, :cond_6

    iget-wide v3, v2, Lcom/ss/android/common/applog/LogSession;->id:J

    goto :goto_4

    :cond_6
    move-wide v3, v13

    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v1, v7, v13

    if-lez v1, :cond_9

    cmp-long v1, v3, v13

    if-gtz v1, :cond_7

    goto :goto_6

    :cond_7
    iget-wide v3, v9, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    sub-long v3, v5, v3

    cmp-long v1, v3, v7

    if-lez v1, :cond_8

    iget-object v1, v9, Lcom/ss/android/common/applog/LogReaper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_9

    iput-wide v5, v9, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "batch event by interval: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v17, v7

    move v7, v15

    move/from16 v8, v16

    invoke-direct/range {v1 .. v8}, Lcom/ss/android/common/applog/LogReaper;->switchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;ZJZZ)V

    goto :goto_5

    :cond_8
    move-wide/from16 v17, v7

    :goto_5
    move-wide/from16 v7, v17

    goto :goto_7

    :cond_9
    :goto_6
    move-wide v7, v13

    :goto_7
    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/LogReaper;->scanLog()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v1

    if-eqz v1, :cond_b

    add-int/lit8 v11, v11, 0x1

    const/4 v1, 0x4

    if-gt v11, v1, :cond_a

    goto :goto_8

    :cond_a
    const-wide/16 v1, -0x1

    iput-wide v1, v9, Lcom/ss/android/common/applog/LogReaper;->mMinLog:J

    goto :goto_9

    :cond_b
    :goto_8
    move-object v1, v12

    goto/16 :goto_1

    :cond_c
    :goto_9
    iget-object v1, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    monitor-enter v1

    :try_start_1
    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_13

    cmp-long v2, v7, v13

    if-lez v2, :cond_10

    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v9, Lcom/ss/android/common/applog/LogReaper;->mLastBatchEventTime:J

    sub-long/2addr v2, v4

    cmp-long v6, v4, v13

    if-nez v6, :cond_d

    goto :goto_a

    :cond_d
    cmp-long v4, v2, v7

    if-gez v4, :cond_f

    cmp-long v4, v2, v13

    if-gez v4, :cond_e

    goto :goto_a

    :cond_e
    sub-long/2addr v7, v2

    goto :goto_a

    :cond_f
    move-wide v7, v13

    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "wait for batch event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->v(Ljava/lang/String;)V

    cmp-long v2, v7, v13

    if-eqz v2, :cond_11

    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v2, v7, v8}, Ljava/lang/Object;->wait(J)V

    goto :goto_b

    :cond_10
    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catch_0
    :cond_11
    :goto_b
    :try_start_3
    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_12

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_c
    const-string v0, "LogReaper quit"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void

    :cond_12
    move-object v2, v12

    goto :goto_d

    :cond_13
    :try_start_4
    iget-object v2, v9, Lcom/ss/android/common/applog/LogReaper;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/common/applog/LogQueueItem;

    :goto_d
    monitor-exit v1

    move-object v1, v2

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_f

    :goto_e
    throw v0

    :goto_f
    goto :goto_e
.end method

.method setBatchEventInterval(J)V
    .locals 1

    iput-wide p1, p0, Lcom/ss/android/common/applog/LogReaper;->mExternalBatchEventInterval:J

    iget-object v0, p0, Lcom/ss/android/common/applog/LogReaper;->mBatchEventInterval:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method setSendLaunchTimely(I)V
    .locals 0

    iput p1, p0, Lcom/ss/android/common/applog/LogReaper;->mSendLaunchTimely:I

    return-void
.end method

.method setTimeSync(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/LogReaper;->mTimeSync:Lorg/json/JSONObject;

    return-void
.end method

.method declared-synchronized updateHeader(Lorg/json/JSONObject;)V
    .locals 6

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/ss/android/common/applog/LogReaper;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    const-string/jumbo v0, "updateHeader exception: "

    invoke-static {v0, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

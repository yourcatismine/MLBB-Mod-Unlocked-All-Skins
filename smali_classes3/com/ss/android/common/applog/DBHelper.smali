.class Lcom/ss/android/common/applog/DBHelper;
.super Ljava/lang/Object;
.source "DBHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/DBHelper$OpenHelper;
    }
.end annotation


# static fields
.field private static final ALL_TABLE:[Ljava/lang/String;

.field static final COL_APP_VERSION:Ljava/lang/String; = "app_version"

.field static final COL_CATEGORY:Ljava/lang/String; = "category"

.field static final COL_DURATION:Ljava/lang/String; = "duration"

.field static final COL_EVENT_DATE:Ljava/lang/String; = "event_date"

.field static final COL_EVENT_FAIL_CNT:Ljava/lang/String; = "event_fail_cnt"

.field static final COL_EVENT_INDEX:Ljava/lang/String; = "event_index"

.field static final COL_EVENT_NAME:Ljava/lang/String; = "event_name"

.field static final COL_EXT_JSON:Ljava/lang/String; = "ext_json"

.field static final COL_EXT_VALUE:Ljava/lang/String; = "ext_value"

.field static final COL_FAIL_REASON:Ljava/lang/String; = "event_fail_reason"

.field static final COL_ID:Ljava/lang/String; = "_id"

.field static final COL_IS_CRASH:Ljava/lang/String; = "is_crash"

.field static final COL_LABEL:Ljava/lang/String; = "label"

.field static final COL_LAUNCH_SENT:Ljava/lang/String; = "launch_sent"

.field static final COL_LOG_TYPE:Ljava/lang/String; = "log_type"

.field static final COL_NAME:Ljava/lang/String; = "name"

.field static final COL_NON_PAGE:Ljava/lang/String; = "non_page"

.field static final COL_PAUSETIME:Ljava/lang/String; = "pausetime"

.field static final COL_RETRY_COUNT:Ljava/lang/String; = "retry_count"

.field static final COL_RETRY_TIME:Ljava/lang/String; = "retry_time"

.field static final COL_SESSION_ID:Ljava/lang/String; = "session_id"

.field static final COL_TAG:Ljava/lang/String; = "tag"

.field static final COL_TIMESTAMP:Ljava/lang/String; = "timestamp"

.field static final COL_USER_ID:Ljava/lang/String; = "user_id"

.field static final COL_USER_IS_AUTH:Ljava/lang/String; = "user_is_auth"

.field static final COL_USER_IS_LOGIN:Ljava/lang/String; = "user_is_login"

.field static final COL_USER_TYPE:Ljava/lang/String; = "user_type"

.field static final COL_VALUE:Ljava/lang/String; = "value"

.field static final COL_VERSION_CODE:Ljava/lang/String; = "version_code"

.field private static final CREATE_TABLE:Ljava/lang/String; = "CREATE TABLE IF NOT EXISTS "

.field static volatile DB_NAME:Ljava/lang/String; = "ss_app_log.db"

.field static final DB_VERSION:I = 0xb

.field static final EVENT_COLS:[Ljava/lang/String;

.field static final MAX_EVENT_PER_REQUEST:I = 0xc8

.field static final MAX_LOG_PER_REQUEST:I = 0x64

.field static final MAX_PAGES:I = 0x1f4

.field static final MISC_LOG_COLS:[Ljava/lang/String;

.field static final MON_LOG_COLS:[Ljava/lang/String;

.field static final PAGE_COLS:[Ljava/lang/String;

.field static final QUEUE_COLS:[Ljava/lang/String;

.field static final SESSION_COLS:[Ljava/lang/String;

.field static final TABLE_EVENT:Ljava/lang/String; = "event"

.field static final TABLE_MISC_LOG:Ljava/lang/String; = "misc_log"

.field static final TABLE_PAGE:Ljava/lang/String; = "page"

.field static final TABLE_QUEUE:Ljava/lang/String; = "queue"

.field static final TABLE_SESSION:Ljava/lang/String; = "session"

.field static final TABLE_SUCC_RATE:Ljava/lang/String; = "succ_rate"

.field private static mInstance:Lcom/ss/android/common/applog/DBHelper; = null

.field private static final mLock:Ljava/lang/Object;

.field private static final whereId:Ljava/lang/String; = "_id = ?"

.field private static final whereSession:Ljava/lang/String; = "session_id = ?"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mDb:Landroid/database/sqlite/SQLiteDatabase;

.field final mSendTimelyLaunchSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final mSendTimelySuccessLaunchSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const-string v0, "event"

    const-string v1, "page"

    const-string/jumbo v2, "session"

    const-string v3, "misc_log"

    const-string/jumbo v4, "succ_rate"

    const-string v5, "queue"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/DBHelper;->ALL_TABLE:[Ljava/lang/String;

    const-string v0, "_id"

    const-string v1, "name"

    const-string v2, "duration"

    const-string/jumbo v3, "session_id"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/DBHelper;->PAGE_COLS:[Ljava/lang/String;

    const-string v4, "_id"

    const-string/jumbo v5, "value"

    const-string v6, "is_crash"

    const-string/jumbo v7, "timestamp"

    const-string/jumbo v8, "retry_count"

    const-string/jumbo v9, "retry_time"

    const-string v10, "log_type"

    filled-new-array/range {v4 .. v10}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/DBHelper;->QUEUE_COLS:[Ljava/lang/String;

    const-string v4, "_id"

    const-string/jumbo v5, "value"

    const-string/jumbo v6, "timestamp"

    const-string v7, "duration"

    const-string v8, "non_page"

    const-string v9, "app_version"

    const-string/jumbo v10, "version_code"

    const-string v11, "pausetime"

    const-string v12, "launch_sent"

    const-string v13, "event_index"

    filled-new-array/range {v4 .. v13}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/DBHelper;->SESSION_COLS:[Ljava/lang/String;

    const-string v4, "_id"

    const-string v5, "category"

    const-string/jumbo v6, "tag"

    const-string v7, "label"

    const-string/jumbo v8, "value"

    const-string v9, "ext_value"

    const-string v10, "ext_json"

    const-string/jumbo v11, "user_id"

    const-string/jumbo v12, "timestamp"

    const-string/jumbo v13, "session_id"

    const-string v14, "event_index"

    const-string/jumbo v15, "user_type"

    const-string/jumbo v16, "user_is_login"

    const-string/jumbo v17, "user_is_auth"

    filled-new-array/range {v4 .. v17}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/DBHelper;->EVENT_COLS:[Ljava/lang/String;

    const-string v1, "log_type"

    const-string/jumbo v2, "value"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/ss/android/common/applog/DBHelper;->MISC_LOG_COLS:[Ljava/lang/String;

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/DBHelper;->MON_LOG_COLS:[Ljava/lang/String;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/common/applog/DBHelper;->mLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mSendTimelyLaunchSet:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mSendTimelySuccessLaunchSet:Ljava/util/Set;

    new-instance v0, Lcom/ss/android/common/applog/DBHelper$OpenHelper;

    invoke-direct {v0, p1}, Lcom/ss/android/common/applog/DBHelper$OpenHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/ss/android/common/applog/DBHelper$OpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    iput-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/DBHelper;->ALL_TABLE:[Ljava/lang/String;

    return-object v0
.end method

.method public static closeDB()V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/DBHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/DBHelper;->mInstance:Lcom/ss/android/common/applog/DBHelper;

    if-eqz v1, :cond_0

    invoke-direct {v1}, Lcom/ss/android/common/applog/DBHelper;->closeDatabase()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private declared-synchronized closeDatabase()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    const-string v1, "closeDatabase error: "

    invoke-static {v1, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/DBHelper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/DBHelper;->mInstance:Lcom/ss/android/common/applog/DBHelper;

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/DBHelper;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/ss/android/common/applog/DBHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/ss/android/common/applog/DBHelper;->mInstance:Lcom/ss/android/common/applog/DBHelper;

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p0, Lcom/ss/android/common/applog/DBHelper;->mInstance:Lcom/ss/android/common/applog/DBHelper;

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private insertLog(Ljava/lang/String;)J
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ss/android/common/applog/DBHelper;->insertLog(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method private notifySessionBatchEvent(Ljava/util/List;JLjava/lang/String;Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;J",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    monitor-enter p1

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v1, p2, p3, p4, p5}, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;->onLogSessionBatchEvent(JLjava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "onLogSessionBatchEvent exception: "

    invoke-static {v2, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method

.method private notifySessionTerminate(Ljava/util/List;JLjava/lang/String;Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;J",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    monitor-enter p1

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v1, p2, p3, p4, p5}, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;->onLogSessionTerminate(JLjava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "onLogSessionTerminate exception: "

    invoke-static {v2, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method

.method private packMiscLog(ZJLjava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 28

    move-object/from16 v1, p0

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    const-string v13, "_id > ? AND session_id=?"

    const/4 v14, 0x2

    new-array v15, v14, [Ljava/lang/String;

    const/4 v12, 0x0

    const-string v0, "0"

    aput-object v0, v15, v12

    invoke-static/range {p2 .. p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x1

    aput-object v4, v15, v11

    const-string v10, "_id<= ? "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v9

    const-string v16, "100"

    const-string v17, "_id ASC"

    const/4 v0, 0x0

    const-wide/16 v18, 0x0

    move-object/from16 v20, v0

    move-object/from16 v21, v20

    move-wide/from16 v22, v18

    :goto_0
    :try_start_0
    invoke-static/range {v22 .. v23}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v15, v12

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v4, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "misc_log"

    sget-object v6, Lcom/ss/android/common/applog/DBHelper;->MISC_LOG_COLS:[Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v7, v13

    move-object v8, v15

    move-object/from16 v26, v9

    move-object/from16 v9, v24

    move-object/from16 v27, v10

    move-object/from16 v10, v25

    const/4 v14, 0x1

    move-object/from16 v11, v17

    const/4 v14, 0x0

    move-object/from16 v12, v16

    :try_start_1
    invoke-virtual/range {v4 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-wide/from16 v5, v18

    :cond_0
    :goto_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_5

    :try_start_3
    invoke-interface {v4, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    cmp-long v9, v7, v18

    if-gtz v9, :cond_1

    goto :goto_1

    :cond_1
    cmp-long v9, v7, v5

    if-lez v9, :cond_2

    move-wide v5, v7

    :cond_2
    const/4 v9, 0x1

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v21

    if-nez v21, :cond_0

    invoke-static {v10}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v21
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v21, :cond_3

    goto :goto_1

    :cond_3
    :try_start_4
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v12, "log_id"

    invoke-virtual {v9, v12, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v10}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "log_type"

    invoke-virtual {v9, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_0
    :try_start_5
    sget-object v7, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object v8, Lcom/bytedance/applog/monitor/c$c;->f_to_pack:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v7, v8}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v0

    move-object/from16 v21, v4

    goto/16 :goto_5

    :cond_5
    const/4 v11, 0x2

    cmp-long v7, v22, v18

    if-nez v7, :cond_6

    move-object/from16 v20, v0

    const/4 v12, 0x0

    goto :goto_2

    :cond_6
    const/4 v12, 0x1

    :goto_2
    cmp-long v7, v22, v5

    if-ltz v7, :cond_7

    invoke-static {v4}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    goto/16 :goto_8

    :cond_7
    :try_start_6
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object/from16 v8, v26

    :try_start_7
    aput-object v7, v8, v14

    iget-object v7, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v9, "misc_log"
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v10, v27

    :try_start_8
    invoke-virtual {v7, v9, v10, v8}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    if-eqz v12, :cond_a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_a

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "magic_tag"

    const-string/jumbo v12, "ss_app_log"

    invoke-virtual {v7, v9, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v3, :cond_8

    const-string/jumbo v9, "time_sync"

    invoke-virtual {v7, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_8
    const-string v9, "log_data"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_9

    const-string v9, "header"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    const-string v9, "_gen_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v7, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Lcom/ss/android/common/applog/DBHelper;->insertLog(Ljava/lang/String;)J

    move-result-wide v11

    cmp-long v7, v11, v18

    if-gez v7, :cond_a

    sget-object v7, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object v9, Lcom/bytedance/applog/monitor/c$c;->f_db_insert:Lcom/bytedance/applog/monitor/c$c;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-static {v7, v9, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_a
    invoke-static {v4}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    move-object/from16 v21, v4

    move-wide/from16 v22, v5

    goto :goto_9

    :catch_2
    move-exception v0

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_3

    :catch_4
    move-exception v0

    move-object/from16 v8, v26

    :goto_3
    move-object/from16 v10, v27

    :goto_4
    move-object/from16 v21, v4

    move-wide/from16 v22, v5

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object/from16 v21, v4

    goto :goto_a

    :catch_5
    move-exception v0

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move-object/from16 v21, v4

    goto :goto_6

    :catch_6
    move-exception v0

    :goto_5
    move-object/from16 v8, v26

    move-object/from16 v10, v27

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_a

    :catch_7
    move-exception v0

    move-object v8, v9

    const/4 v14, 0x0

    :goto_6
    :try_start_9
    const-string v4, "pack misc log"

    invoke-static {v4, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    instance-of v0, v0, Landroid/database/sqlite/SQLiteBlobTooBigException;

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getExtendCursorWindowIfOverflow()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct/range {p0 .. p0}, Lcom/ss/android/common/applog/DBHelper;->tryIncreaseCursorWindowSize()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v0, :cond_c

    :goto_7
    invoke-static/range {v21 .. v21}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    goto :goto_8

    :cond_b
    :try_start_a
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbortPackMiscIfException()Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->break_pack_misc_other_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_7

    :goto_8
    return-object v20

    :cond_c
    invoke-static/range {v21 .. v21}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    :goto_9
    move-object v9, v8

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v14, 0x2

    goto/16 :goto_0

    :goto_a
    invoke-static/range {v21 .. v21}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    goto :goto_c

    :goto_b
    throw v0

    :goto_c
    goto :goto_b
.end method

.method protected static safeCloseCursor(Landroid/database/Cursor;)V
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method protected static safeCloseCursorAndEndTX(Landroid/database/Cursor;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method static setDBName(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/ss/android/common/applog/DBHelper;->DB_NAME:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private tryIncreaseCursorWindowSize()Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/database/CursorWindow;

    const-string/jumbo v2, "sCursorWindowSize"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    const/high16 v5, 0x800000

    if-lez v4, :cond_0

    if-gt v4, v5, :cond_0

    mul-int/lit8 v4, v4, 0x2

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->increase_cursor_window_size:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v1, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_1

    :cond_0
    if-le v4, v5, :cond_1

    :try_start_1
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->cursor_window_size_overflow:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    goto :goto_1

    :catchall_0
    move-exception v1

    const/4 v0, 0x1

    goto :goto_0

    :catchall_1
    move-exception v1

    :goto_0
    const-string/jumbo v2, "tryIncreaseCursorWindowSize"

    invoke-static {v2, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return v0
.end method


# virtual methods
.method public declared-synchronized batchSession(Lcom/ss/android/common/applog/LogSession;Lcom/ss/android/common/applog/LogSession;Lorg/json/JSONObject;Z[J[Ljava/lang/String;Ljava/util/List;ZLorg/json/JSONObject;)J
    .locals 52
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ss/android/common/applog/LogSession;",
            "Lcom/ss/android/common/applog/LogSession;",
            "Lorg/json/JSONObject;",
            "Z[J[",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;Z",
            "Lorg/json/JSONObject;",
            ")J"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p9

    monitor-enter p0

    :try_start_0
    iget-object v1, v8, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v1, :cond_4b

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_51

    :cond_0
    const/4 v12, 0x1

    new-array v7, v12, [Ljava/lang/String;

    iget-wide v1, v9, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    aput-object v1, v7, v6

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v1, "log size monitor: "

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v1, "batch log: "

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    :try_start_1
    iget-object v1, v9, Lcom/ss/android/common/applog/LogSession;->app_version:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_29
    .catchall {:try_start_1 .. :try_end_1} :catchall_12

    if-nez v1, :cond_1

    :try_start_2
    iget v1, v9, Lcom/ss/android/common/applog/LogSession;->version_code:I

    if-lez v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    sget-object v13, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    move-object/from16 v14, p3

    invoke-direct {v1, v14, v13}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    const-string v13, "app_version"

    iget-object v14, v9, Lcom/ss/android/common/applog/LogSession;->app_version:Ljava/lang/String;

    invoke-virtual {v1, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v13, "version_code"

    iget v14, v9, Lcom/ss/android/common/applog/LogSession;->version_code:I

    invoke-virtual {v1, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v3, v4

    move-object v1, v8

    goto/16 :goto_49

    :catch_0
    move-exception v0

    move-object v2, v0

    move-object v4, v5

    move-object v1, v8

    move-object/from16 v14, v22

    const v5, 0xe7ef0

    :goto_0
    const/4 v12, 0x0

    goto/16 :goto_4e

    :cond_1
    move-object/from16 v14, p3

    move-object v1, v14

    :goto_1
    :try_start_3
    iget-object v13, v8, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    invoke-static {v13, v1}, Lcom/ss/android/common/applog/ApplogHeaderUtils;->updateAppLogHeader(Landroid/content/Context;Lorg/json/JSONObject;)V

    iget-object v13, v8, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    const-string v32, "_id ASC"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getUserUniqueId()Ljava/lang/String;

    move-result-object v14

    iget-boolean v13, v9, Lcom/ss/android/common/applog/LogSession;->non_page:Z
    :try_end_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_29
    .catchall {:try_start_3 .. :try_end_3} :catchall_12

    const/4 v6, 0x2

    if-nez v13, :cond_8

    if-nez p4, :cond_8

    :try_start_4
    const-string v21, "500"

    iget-object v13, v8, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v16, "page"

    sget-object v17, Lcom/ss/android/common/applog/DBHelper;->PAGE_COLS:[Ljava/lang/String;

    const-string/jumbo v18, "session_id = ?"

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 p3, v14

    move-object/from16 v14, v16

    move-object/from16 v34, v15

    move-object/from16 v15, v17

    move-object/from16 v16, v18

    move-object/from16 v17, v7

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v32

    invoke-virtual/range {v13 .. v21}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v13
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    const/4 v15, 0x0

    const/16 v35, 0x0

    :goto_2
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    move-result v16
    :try_end_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v16, :cond_3

    :try_start_6
    invoke-interface {v13, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v13, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    invoke-static {v2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v18

    if-nez v18, :cond_2

    if-lez v12, :cond_2

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    move-object/from16 v19, v1

    const/4 v1, 0x0

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    const/4 v1, 0x1

    invoke-virtual {v6, v1, v12}, Lorg/json/JSONArray;->put(II)Lorg/json/JSONArray;

    move/from16 v2, v35

    add-int v35, v2, v12

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :cond_2
    move-object/from16 v19, v1

    move/from16 v2, v35

    move/from16 v35, v2

    :goto_3
    move-object/from16 v1, v19

    const/4 v6, 0x2

    const/4 v12, 0x1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v3, v4

    move-object v1, v8

    move-object v14, v13

    goto/16 :goto_4a

    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v4, v5

    move-object v1, v8

    move-object v14, v13

    :goto_4
    const v5, 0xe7ef0

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_3
    move-object/from16 v19, v1

    move/from16 v2, v35

    :try_start_7
    invoke-interface {v13}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-lez v15, :cond_7

    :try_start_8
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "duration"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "datetime"

    move v15, v2

    move-object v6, v3

    iget-wide v2, v9, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "session_id"

    iget-object v2, v9, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "activites"

    invoke-virtual {v12, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "local_time_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget v1, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-lez v1, :cond_4

    :try_start_9
    const-string v1, "launch_from"

    sget v2, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_9
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const/4 v13, 0x0

    :try_start_a
    sput v13, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    goto :goto_5

    :catch_2
    move-exception v0

    const/4 v13, 0x0

    goto/16 :goto_7

    :cond_4
    const/4 v13, 0x0

    :goto_5
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ab_sdk_version"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string/jumbo v1, "user_unique_id"

    move-object/from16 v3, p3

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_6

    :cond_6
    move-object/from16 v3, p3

    :goto_6
    invoke-static {v12}, Lcom/ss/android/common/applog/AppLog;->tryPutEventIndex(Lorg/json/JSONObject;)V

    iget-wide v1, v9, Lcom/ss/android/common/applog/LogSession;->id:J

    iget-object v13, v9, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;
    :try_end_a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-wide/from16 v50, v1

    move-object/from16 v2, v19

    move-wide/from16 v19, v50

    move-object/from16 v1, p0

    move-object/from16 v16, v7

    move v7, v15

    move-object v15, v2

    move-object/from16 v2, p7

    move-object/from16 p3, v3

    move-object v11, v4

    move-wide/from16 v3, v19

    move-object v10, v5

    move-object v5, v13

    move-object v13, v6

    move-object/from16 v19, v15

    const/4 v15, 0x2

    move-object v6, v12

    :try_start_b
    invoke-direct/range {v1 .. v6}, Lcom/ss/android/common/applog/DBHelper;->notifySessionTerminate(Ljava/util/List;JLjava/lang/String;Lorg/json/JSONObject;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string/jumbo v2, "terminate"

    invoke-virtual {v11, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "terminate: "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v9, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v9, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v13, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->terminate:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v1, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    const/4 v6, 0x0

    goto :goto_9

    :catch_3
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    move-object v4, v10

    goto :goto_8

    :catch_4
    move-exception v0

    :goto_7
    move-object v2, v0

    move-object v4, v5

    move-object v1, v8

    :goto_8
    move-object/from16 v14, v22

    goto/16 :goto_4

    :cond_7
    move-object v13, v3

    move-object v11, v4

    move-object v10, v5

    move-object/from16 v16, v7

    const/4 v15, 0x2

    const/4 v6, 0x1

    :goto_9
    const/4 v12, 0x0

    goto :goto_c

    :catchall_2
    move-exception v0

    move-object v1, v13

    move-object v2, v0

    move-object v14, v1

    move-object v3, v4

    move-object v1, v8

    goto/16 :goto_4a

    :catch_5
    move-exception v0

    move-object v1, v13

    const/4 v12, 0x0

    move-object v2, v0

    move-object v14, v1

    move-object v4, v5

    move-object v1, v8

    goto :goto_b

    :catch_6
    move-exception v0

    const/4 v12, 0x0

    move-object v2, v0

    move-object v4, v5

    move-object v1, v8

    :goto_a
    move-object/from16 v14, v22

    :goto_b
    const v5, 0xe7ef0

    goto/16 :goto_4d

    :cond_8
    move-object/from16 v19, v1

    move-object v13, v3

    move-object v11, v4

    move-object v10, v5

    move-object/from16 v16, v7

    move-object/from16 p3, v14

    move-object/from16 v34, v15

    const/4 v12, 0x0

    const/4 v15, 0x2

    const/4 v6, 0x0

    :goto_c
    :try_start_c
    const-string v33, "200"

    const-string/jumbo v1, "session_id = ?"
    :try_end_c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_c .. :try_end_c} :catch_28
    .catchall {:try_start_c .. :try_end_c} :catchall_11

    if-eqz p4, :cond_9

    :try_start_d
    aget-wide v2, p5, v12

    cmp-long v4, v2, v23

    if-lez v4, :cond_9

    const-string v1, "_id > ? AND session_id=?"

    new-array v4, v15, [Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v12

    iget-wide v2, v9, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v4, v3
    :try_end_d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_d .. :try_end_d} :catch_7
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move-object/from16 v28, v1

    move-object/from16 v29, v4

    goto :goto_d

    :catchall_3
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    move-object v3, v11

    goto/16 :goto_49

    :catch_7
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    move-object v4, v10

    goto :goto_a

    :cond_9
    move-object/from16 v28, v1

    move-object/from16 v29, v16

    :goto_d
    :try_start_e
    iget-object v1, v8, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v26, "event"

    sget-object v27, Lcom/ss/android/common/applog/DBHelper;->EVENT_COLS:[Ljava/lang/String;

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v25, v1

    invoke-virtual/range {v25 .. v33}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14
    :try_end_e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_e .. :try_end_e} :catch_28
    .catchall {:try_start_e .. :try_end_e} :catchall_11

    :try_start_f
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V
    :try_end_f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_f .. :try_end_f} :catch_27
    .catchall {:try_start_f .. :try_end_f} :catchall_10

    const-wide/high16 v3, -0x8000000000000000L

    const-wide v20, 0x7fffffffffffffffL

    move-wide/from16 v39, v20

    move-object/from16 v41, v22

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    :goto_e
    :try_start_10
    invoke-interface {v14}, Landroid/database/Cursor;->moveToNext()Z

    move-result v18
    :try_end_10
    .catch Ljava/lang/OutOfMemoryError; {:try_start_10 .. :try_end_10} :catch_26
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    const/16 v15, 0xc8

    if-eqz v18, :cond_2a

    if-gt v7, v15, :cond_2a

    move-object/from16 v26, v13

    const/4 v15, 0x0

    :try_start_11
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    move/from16 v28, v6

    const/4 v15, 0x1

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_11
    .catch Ljava/lang/OutOfMemoryError; {:try_start_11 .. :try_end_11} :catch_17
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    move-object/from16 v29, v10

    const/4 v15, 0x2

    :try_start_12
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v15, 0x3

    invoke-interface {v14, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_12
    .catch Ljava/lang/OutOfMemoryError; {:try_start_12 .. :try_end_12} :catch_16
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    if-nez v18, :cond_a

    :try_start_13
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15
    :try_end_13
    .catch Ljava/lang/OutOfMemoryError; {:try_start_13 .. :try_end_13} :catch_8
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    move-object/from16 v30, v11

    goto :goto_10

    :catchall_4
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    goto/16 :goto_29

    :catch_8
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    move-object/from16 v4, v29

    :goto_f
    move/from16 v12, v37

    goto/16 :goto_b

    :cond_a
    move-object/from16 v30, v11

    move-object/from16 v15, v22

    :goto_10
    const/4 v11, 0x4

    :try_start_14
    invoke-interface {v14, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_14
    .catch Ljava/lang/OutOfMemoryError; {:try_start_14 .. :try_end_14} :catch_16
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    if-nez v18, :cond_b

    :try_start_15
    invoke-interface {v14, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v31
    :try_end_15
    .catch Ljava/lang/OutOfMemoryError; {:try_start_15 .. :try_end_15} :catch_8
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    move-wide/from16 v50, v31

    move/from16 v31, v7

    move-wide/from16 v7, v50

    goto :goto_11

    :catchall_5
    move-exception v0

    move-object v2, v0

    move-object v1, v8

    goto/16 :goto_2b

    :cond_b
    move/from16 v31, v7

    move-wide/from16 v7, v23

    :goto_11
    const/4 v11, 0x5

    :try_start_16
    invoke-interface {v14, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_16
    .catch Ljava/lang/OutOfMemoryError; {:try_start_16 .. :try_end_16} :catch_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_7

    if-nez v18, :cond_c

    :try_start_17
    invoke-interface {v14, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v32
    :try_end_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_17 .. :try_end_17} :catch_9
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    move-wide/from16 v42, v32

    goto :goto_13

    :catchall_6
    move-exception v0

    goto/16 :goto_28

    :catch_9
    move-exception v0

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move-object/from16 v4, v29

    :goto_12
    move/from16 v12, v37

    goto/16 :goto_4e

    :cond_c
    move-wide/from16 v42, v23

    :goto_13
    const/4 v11, 0x6

    :try_start_18
    invoke-interface {v14, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_18
    .catch Ljava/lang/OutOfMemoryError; {:try_start_18 .. :try_end_18} :catch_16
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    if-nez v18, :cond_d

    :try_start_19
    invoke-interface {v14, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11
    :try_end_19
    .catch Ljava/lang/OutOfMemoryError; {:try_start_19 .. :try_end_19} :catch_9
    .catchall {:try_start_19 .. :try_end_19} :catchall_6

    move/from16 v32, v5

    goto :goto_14

    :cond_d
    move/from16 v32, v5

    move-object/from16 v11, v22

    :goto_14
    const/4 v5, 0x7

    :try_start_1a
    invoke-interface {v14, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_1a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1a .. :try_end_1a} :catch_16
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    if-nez v18, :cond_e

    :try_start_1b
    invoke-interface {v14, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v44
    :try_end_1b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1b .. :try_end_1b} :catch_9
    .catchall {:try_start_1b .. :try_end_1b} :catchall_6

    move-wide/from16 v50, v7

    move-wide/from16 v7, v44

    move-wide/from16 v44, v50

    goto :goto_15

    :cond_e
    move-wide/from16 v44, v7

    move-wide/from16 v7, v23

    :goto_15
    const/16 v5, 0x8

    move-object/from16 v33, v1

    move-object/from16 v35, v2

    :try_start_1c
    invoke-interface {v14, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    const/16 v5, 0xa

    move-wide/from16 v46, v1

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    const/16 v5, 0xb

    invoke-interface {v14, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v18
    :try_end_1c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1c .. :try_end_1c} :catch_16
    .catchall {:try_start_1c .. :try_end_1c} :catchall_7

    if-nez v18, :cond_f

    :try_start_1d
    invoke-interface {v14, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5
    :try_end_1d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1d .. :try_end_1d} :catch_9
    .catchall {:try_start_1d .. :try_end_1d} :catchall_6

    move-object/from16 v18, v15

    goto :goto_16

    :cond_f
    move-object/from16 v18, v15

    const/4 v5, 0x0

    :goto_16
    const/16 v15, 0xc

    :try_start_1e
    invoke-interface {v14, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v21
    :try_end_1e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1e .. :try_end_1e} :catch_16
    .catchall {:try_start_1e .. :try_end_1e} :catchall_7

    if-nez v21, :cond_10

    :try_start_1f
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v15
    :try_end_1f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1f .. :try_end_1f} :catch_9
    .catchall {:try_start_1f .. :try_end_1f} :catchall_6

    goto :goto_17

    :cond_10
    const/4 v15, 0x0

    :goto_17
    const/16 v9, 0xd

    :try_start_20
    invoke-interface {v14, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v21
    :try_end_20
    .catch Ljava/lang/OutOfMemoryError; {:try_start_20 .. :try_end_20} :catch_16
    .catchall {:try_start_20 .. :try_end_20} :catchall_7

    if-nez v21, :cond_11

    :try_start_21
    invoke-interface {v14, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9
    :try_end_21
    .catch Ljava/lang/OutOfMemoryError; {:try_start_21 .. :try_end_21} :catch_9
    .catchall {:try_start_21 .. :try_end_21} :catchall_6

    goto :goto_18

    :cond_11
    const/4 v9, 0x0

    :goto_18
    cmp-long v21, v3, v12

    if-gez v21, :cond_12

    move-wide/from16 v3, v39

    move-wide/from16 v39, v12

    goto :goto_19

    :cond_12
    move-wide/from16 v50, v3

    move-wide/from16 v3, v39

    move-wide/from16 v39, v50

    :goto_19
    cmp-long v21, v3, v12

    if-lez v21, :cond_13

    move-wide v3, v12

    :cond_13
    :try_start_22
    invoke-static {v11}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v21
    :try_end_22
    .catch Ljava/lang/OutOfMemoryError; {:try_start_22 .. :try_end_22} :catch_16
    .catchall {:try_start_22 .. :try_end_22} :catchall_7

    if-nez v21, :cond_14

    move-wide/from16 v48, v3

    :try_start_23
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_23 .. :try_end_23} :catch_9
    .catchall {:try_start_23 .. :try_end_23} :catchall_6

    goto :goto_1b

    :catch_a
    :try_start_24
    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_to_pack:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v6, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_1a

    :cond_14
    move-wide/from16 v48, v3

    :goto_1a
    move-object/from16 v3, v22

    :goto_1b
    if-nez v3, :cond_15

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    :try_end_24
    .catch Ljava/lang/OutOfMemoryError; {:try_start_24 .. :try_end_24} :catch_9
    .catchall {:try_start_24 .. :try_end_24} :catchall_6

    :cond_15
    :try_start_25
    const-string v4, "_event_v3"

    const/4 v11, 0x0

    invoke-virtual {v3, v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v11, 0x1

    if-ne v4, v11, :cond_1f

    invoke-static {v6}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "event_v3"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4
    :try_end_25
    .catch Ljava/lang/OutOfMemoryError; {:try_start_25 .. :try_end_25} :catch_16
    .catchall {:try_start_25 .. :try_end_25} :catchall_7

    if-eqz v4, :cond_1f

    :try_start_26
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "nt"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_12
    .catch Ljava/lang/OutOfMemoryError; {:try_start_26 .. :try_end_26} :catch_11
    .catchall {:try_start_26 .. :try_end_26} :catchall_6

    if-eqz v6, :cond_16

    :try_start_27
    const-string v6, "nt"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v11, "nt"

    invoke-virtual {v4, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_27 .. :try_end_27} :catch_9
    .catchall {:try_start_27 .. :try_end_27} :catchall_6

    goto :goto_1d

    :catch_b
    move-object/from16 v5, p1

    move-object/from16 v11, p3

    :goto_1c
    move-object/from16 v1, v35

    move/from16 v4, v36

    move/from16 v6, v37

    goto/16 :goto_22

    :cond_16
    :goto_1d
    :try_start_28
    const-string v6, "nt"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v6, "_event_v3"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_12
    .catch Ljava/lang/OutOfMemoryError; {:try_start_28 .. :try_end_28} :catch_11
    .catchall {:try_start_28 .. :try_end_28} :catchall_6

    cmp-long v6, v7, v23

    if-lez v6, :cond_17

    :try_start_29
    const-string/jumbo v6, "user_id"

    invoke-virtual {v4, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_17
    if-lez v15, :cond_18

    const-string/jumbo v6, "user_is_login"

    invoke-virtual {v4, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_18
    if-lez v5, :cond_19

    const-string/jumbo v6, "user_type"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_19
    if-lez v9, :cond_1a

    const-string/jumbo v5, "user_is_auth"

    invoke-virtual {v4, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_29 .. :try_end_29} :catch_9
    .catchall {:try_start_29 .. :try_end_29} :catchall_6

    :cond_1a
    :try_start_2a
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_12
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2a .. :try_end_2a} :catch_11
    .catchall {:try_start_2a .. :try_end_2a} :catchall_6

    if-nez v5, :cond_1b

    :try_start_2b
    const-string/jumbo v5, "user_unique_id"
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2b .. :try_end_2b} :catch_9
    .catchall {:try_start_2b .. :try_end_2b} :catchall_6

    move-object/from16 v11, p3

    :try_start_2c
    invoke-virtual {v4, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2c .. :try_end_2c} :catch_9
    .catchall {:try_start_2c .. :try_end_2c} :catchall_6

    goto :goto_1e

    :catch_c
    move-object/from16 v11, p3

    :catch_d
    move-object/from16 v5, p1

    goto :goto_1c

    :cond_1b
    move-object/from16 v11, p3

    :goto_1e
    :try_start_2d
    const-string v5, "ab_sdk_version"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_10
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2d .. :try_end_2d} :catch_11
    .catchall {:try_start_2d .. :try_end_2d} :catchall_6

    if-eqz v5, :cond_1c

    :try_start_2e
    const-string v5, "ab_sdk_version"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ab_sdk_version"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "ab_sdk_version"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2e .. :try_end_2e} :catch_9
    .catchall {:try_start_2e .. :try_end_2e} :catchall_6

    :cond_1c
    :try_start_2f
    const-string v5, "event"

    invoke-virtual {v4, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "params"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "event_id"

    invoke-virtual {v4, v3, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v3, "tea_event_index"

    invoke-virtual {v4, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "local_time_ms"

    move-wide/from16 v2, v46

    invoke-virtual {v4, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "session_id"
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_10
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2f .. :try_end_2f} :catch_11
    .catchall {:try_start_2f .. :try_end_2f} :catchall_6

    move-object/from16 v5, p1

    :try_start_30
    iget-object v6, v5, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v4, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "datetime"

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_13
    .catch Ljava/lang/OutOfMemoryError; {:try_start_30 .. :try_end_30} :catch_11
    .catchall {:try_start_30 .. :try_end_30} :catchall_6

    if-eqz v1, :cond_1d

    :try_start_31
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_31 .. :try_end_31} :catch_11
    .catchall {:try_start_31 .. :try_end_31} :catchall_6

    move/from16 v2, v38

    add-int v38, v2, v1

    move/from16 v3, v37

    if-le v1, v3, :cond_1e

    move v6, v1

    move-object/from16 v41, v10

    goto :goto_1f

    :catch_e
    move/from16 v3, v37

    move/from16 v2, v38

    move v6, v3

    move-object/from16 v1, v35

    goto :goto_20

    :cond_1d
    move/from16 v3, v37

    move/from16 v2, v38

    :cond_1e
    move v6, v3

    :goto_1f
    move-object/from16 v1, v35

    :try_start_32
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_32 .. :try_end_32} :catch_14
    .catchall {:try_start_32 .. :try_end_32} :catchall_6

    move/from16 v4, v36

    add-int/lit8 v36, v4, 0x1

    move-object/from16 v35, v1

    goto :goto_23

    :catch_f
    :goto_20
    move/from16 v4, v36

    goto :goto_22

    :catch_10
    move-object/from16 v5, p1

    goto :goto_21

    :catch_11
    move-exception v0

    move/from16 v3, v37

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move v12, v3

    goto/16 :goto_2d

    :catch_12
    move-object/from16 v5, p1

    move-object/from16 v11, p3

    :catch_13
    :goto_21
    move-object/from16 v1, v35

    move/from16 v4, v36

    move/from16 v3, v37

    move/from16 v2, v38

    move v6, v3

    :goto_22
    :try_start_33
    sget-object v2, Lcom/bytedance/applog/monitor/c$a;->event_v3:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_to_pack:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_33
    .catch Ljava/lang/OutOfMemoryError; {:try_start_33 .. :try_end_33} :catch_14
    .catchall {:try_start_33 .. :try_end_33} :catchall_6

    move-object/from16 v35, v1

    move/from16 v36, v4

    :goto_23
    move/from16 v37, v6

    move-object/from16 p3, v14

    move-object/from16 v1, v33

    move-object v14, v5

    move/from16 v5, v32

    goto/16 :goto_27

    :catch_14
    move-exception v0

    const v5, 0xe7ef0

    move-object/from16 v1, p0

    :goto_24
    move-object v2, v0

    move v12, v6

    move-object/from16 v4, v29

    goto/16 :goto_4d

    :cond_1f
    move-object/from16 v11, p3

    move-object/from16 p3, v14

    move/from16 v21, v36

    move/from16 v4, v37

    move/from16 v2, v38

    move-wide/from16 v36, v46

    move-object/from16 v14, p1

    :try_start_34
    const-string v1, "category"

    invoke-virtual {v3, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "tag"

    invoke-virtual {v3, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static/range {v18 .. v18}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "label"

    move-object/from16 v6, v18

    invoke-virtual {v3, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_20
    cmp-long v1, v44, v23

    if-eqz v1, :cond_21

    const-string/jumbo v1, "value"

    move-wide/from16 v46, v12

    move-wide/from16 v12, v44

    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_25

    :cond_21
    move-wide/from16 v46, v12

    :goto_25
    move-wide/from16 v12, v42

    cmp-long v1, v12, v23

    if-eqz v1, :cond_22

    const-string v1, "ext_value"

    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_22
    cmp-long v1, v7, v23

    if-lez v1, :cond_23

    const-string/jumbo v1, "user_id"

    invoke-virtual {v3, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_23
    if-lez v15, :cond_24

    const-string/jumbo v1, "user_is_login"

    invoke-virtual {v3, v1, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_24
    if-lez v5, :cond_25

    const-string/jumbo v1, "user_type"

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_25
    if-lez v9, :cond_26

    const-string/jumbo v1, "user_is_auth"

    invoke-virtual {v3, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_26
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    const-string/jumbo v1, "user_unique_id"

    invoke-virtual {v3, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_27
    const-string/jumbo v1, "session_id"

    iget-object v5, v14, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "datetime"

    invoke-static/range {v36 .. v37}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "event_id"

    move-wide/from16 v5, v46

    invoke-virtual {v3, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_34
    .catch Ljava/lang/OutOfMemoryError; {:try_start_34 .. :try_end_34} :catch_18
    .catchall {:try_start_34 .. :try_end_34} :catchall_9

    add-int v38, v2, v1

    if-le v1, v4, :cond_29

    move v6, v1

    move-object/from16 v41, v10

    goto :goto_26

    :cond_28
    move/from16 v38, v2

    :cond_29
    move v6, v4

    :goto_26
    move-object/from16 v1, v33

    :try_start_35
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_35
    .catch Ljava/lang/OutOfMemoryError; {:try_start_35 .. :try_end_35} :catch_15
    .catchall {:try_start_35 .. :try_end_35} :catchall_9

    add-int/lit8 v5, v32, 0x1

    move/from16 v37, v6

    move/from16 v36, v21

    :goto_27
    add-int/lit8 v7, v31, 0x1

    const/4 v12, 0x0

    const/4 v15, 0x2

    move-object/from16 v8, p0

    move-object v9, v14

    move-object/from16 v13, v26

    move/from16 v6, v28

    move-object/from16 v10, v29

    move-object/from16 v2, v35

    move-wide/from16 v3, v39

    move-wide/from16 v39, v48

    move-object/from16 v14, p3

    move-object/from16 p3, v11

    move-object/from16 v11, v30

    goto/16 :goto_e

    :catch_15
    move-exception v0

    const v5, 0xe7ef0

    move-object/from16 v1, p0

    move-object/from16 v14, p3

    goto/16 :goto_24

    :catchall_7
    move-exception v0

    move-object/from16 p3, v14

    :goto_28
    move-object/from16 v1, p0

    goto/16 :goto_2a

    :catch_16
    move-exception v0

    move-object/from16 p3, v14

    move/from16 v4, v37

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_2c

    :catchall_8
    move-exception v0

    move-object/from16 p3, v14

    move-object/from16 v1, p0

    move-object v2, v0

    :goto_29
    move-object v3, v11

    goto/16 :goto_4a

    :catch_17
    move-exception v0

    move-object/from16 p3, v14

    move/from16 v4, v37

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move v12, v4

    move-object v4, v10

    goto/16 :goto_4e

    :cond_2a
    move-object/from16 v35, v2

    move/from16 v32, v5

    move/from16 v28, v6

    move/from16 v31, v7

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    move-object/from16 v26, v13

    move/from16 v12, v36

    move/from16 v2, v38

    move-wide/from16 v5, v39

    move-object/from16 v11, p3

    move-wide v7, v3

    move-object/from16 p3, v14

    move/from16 v4, v37

    move-object v14, v9

    if-lez v32, :cond_2b

    :try_start_36
    const-string v3, "event"
    :try_end_36
    .catch Ljava/lang/OutOfMemoryError; {:try_start_36 .. :try_end_36} :catch_18
    .catchall {:try_start_36 .. :try_end_36} :catchall_9

    move-object/from16 v9, v30

    :try_start_37
    invoke-virtual {v9, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2e

    :catchall_9
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v14, p3

    :goto_2a
    move-object v2, v0

    :goto_2b
    move-object/from16 v3, v30

    goto/16 :goto_4a

    :catch_18
    move-exception v0

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v14, p3

    :goto_2c
    move-object v2, v0

    move v12, v4

    :goto_2d
    move-object/from16 v4, v29

    goto/16 :goto_4e

    :cond_2b
    move-object/from16 v9, v30

    :goto_2e
    if-lez v12, :cond_2c

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getEventV3Switch()Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v1, "event_v3"

    move-object/from16 v3, v35

    invoke-virtual {v9, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_30

    :catchall_a
    move-exception v0

    move-object/from16 v1, p0

    :goto_2f
    move-object/from16 v14, p3

    move-object v2, v0

    move-object v3, v9

    goto/16 :goto_4a

    :cond_2c
    :goto_30
    if-lez v31, :cond_2d

    const-string v1, "event: "

    move-object/from16 v10, v26

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v32

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_37
    .catch Ljava/lang/OutOfMemoryError; {:try_start_37 .. :try_end_37} :catch_18
    .catchall {:try_start_37 .. :try_end_37} :catchall_a

    const/16 v28, 0x1

    goto :goto_31

    :cond_2d
    move-object/from16 v10, v26

    :goto_31
    :try_start_38
    const-string v1, "event:"
    :try_end_38
    .catch Ljava/lang/OutOfMemoryError; {:try_start_38 .. :try_end_38} :catch_25
    .catchall {:try_start_38 .. :try_end_38} :catchall_f

    move-object/from16 v12, v29

    :try_start_39
    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v13, v31

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v41

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v14, Lcom/ss/android/common/applog/LogSession;->id:J

    iget-object v15, v14, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;
    :try_end_39
    .catch Ljava/lang/OutOfMemoryError; {:try_start_39 .. :try_end_39} :catch_24
    .catchall {:try_start_39 .. :try_end_39} :catchall_f

    move-object/from16 v1, p0

    move/from16 v2, p8

    move/from16 v37, v4

    move-wide/from16 v39, v7

    move-wide v3, v5

    move-object v5, v15

    move-object/from16 v6, v19

    move-object/from16 v8, v16

    move-object/from16 v7, p9

    :try_start_3a
    invoke-direct/range {v1 .. v7}, Lcom/ss/android/common/applog/DBHelper;->packMiscLog(ZJLjava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v1
    :try_end_3a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3a .. :try_end_3a} :catch_23
    .catchall {:try_start_3a .. :try_end_3a} :catchall_f

    if-eqz v1, :cond_2f

    :try_start_3b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2f

    const-string v2, "log_data"

    invoke-virtual {v9, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "misc:"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_2e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    goto :goto_32

    :cond_2e
    const/4 v6, 0x0

    :goto_32
    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "misc: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3b .. :try_end_3b} :catch_19
    .catchall {:try_start_3b .. :try_end_3b} :catchall_a

    const/16 v28, 0x1

    goto :goto_33

    :catch_19
    move-exception v0

    const v5, 0xe7ef0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v14, p3

    move-object v2, v0

    move-object v4, v12

    goto/16 :goto_12

    :cond_2f
    :goto_33
    :try_start_3c
    iget-wide v3, v14, Lcom/ss/android/common/applog/LogSession;->id:J

    iget-object v5, v14, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p7

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/ss/android/common/applog/DBHelper;->notifySessionBatchEvent(Ljava/util/List;JLjava/lang/String;Lorg/json/JSONObject;)V

    iget-boolean v1, v14, Lcom/ss/android/common/applog/LogSession;->launch_sent:Z
    :try_end_3c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3c .. :try_end_3c} :catch_23
    .catchall {:try_start_3c .. :try_end_3c} :catchall_f

    if-eqz v1, :cond_30

    const/4 v6, 0x0

    goto :goto_34

    :cond_30
    move/from16 v6, v28

    :goto_34
    if-eqz p4, :cond_31

    if-eqz p8, :cond_31

    const/4 v6, 0x0

    :cond_31
    if-eqz v6, :cond_36

    :try_start_3d
    const-string/jumbo v1, "terminate"

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "datetime"

    iget-wide v3, v14, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {v3, v4}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "session_id"

    iget-object v3, v14, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "local_time_ms"

    iget-wide v3, v14, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v2, "tea_event_index"

    iget-wide v3, v14, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-boolean v2, v14, Lcom/ss/android/common/applog/LogSession;->non_page:Z
    :try_end_3d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3d .. :try_end_3d} :catch_1b
    .catchall {:try_start_3d .. :try_end_3d} :catchall_a

    if-eqz v2, :cond_32

    :try_start_3e
    const-string v2, "is_background"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3e .. :try_end_3e} :catch_19
    .catchall {:try_start_3e .. :try_end_3e} :catchall_a

    :cond_32
    :try_start_3f
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_3f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3f .. :try_end_3f} :catch_1b
    .catchall {:try_start_3f .. :try_end_3f} :catchall_a

    if-nez v2, :cond_33

    :try_start_40
    const-string v2, "ab_sdk_version"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_40
    .catch Ljava/lang/OutOfMemoryError; {:try_start_40 .. :try_end_40} :catch_19
    .catchall {:try_start_40 .. :try_end_40} :catchall_a

    :cond_33
    :try_start_41
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_41
    .catch Ljava/lang/OutOfMemoryError; {:try_start_41 .. :try_end_41} :catch_1b
    .catchall {:try_start_41 .. :try_end_41} :catchall_a

    if-nez v2, :cond_34

    :try_start_42
    const-string/jumbo v2, "user_unique_id"

    invoke-virtual {v1, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_42
    .catch Ljava/lang/OutOfMemoryError; {:try_start_42 .. :try_end_42} :catch_19
    .catchall {:try_start_42 .. :try_end_42} :catchall_a

    :cond_34
    move-object/from16 v2, v34

    :try_start_43
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v1, "launch: "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v14, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v14, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v10, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v14, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v14, Lcom/ss/android/common/applog/LogSession;->non_page:Z
    :try_end_43
    .catch Ljava/lang/OutOfMemoryError; {:try_start_43 .. :try_end_43} :catch_1b
    .catchall {:try_start_43 .. :try_end_43} :catchall_a

    if-nez v1, :cond_35

    :try_start_44
    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v1, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_44
    .catch Ljava/lang/OutOfMemoryError; {:try_start_44 .. :try_end_44} :catch_19
    .catchall {:try_start_44 .. :try_end_44} :catchall_a

    :cond_35
    move-object/from16 v1, p0

    :try_start_45
    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mSendTimelyLaunchSet:Ljava/util/Set;

    iget-wide v4, v14, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mSendTimelySuccessLaunchSet:Ljava/util/Set;

    iget-wide v4, v14, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->repeat_first_launch:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_45
    .catch Ljava/lang/OutOfMemoryError; {:try_start_45 .. :try_end_45} :catch_1a
    .catchall {:try_start_45 .. :try_end_45} :catchall_b

    goto :goto_36

    :catch_1a
    move-exception v0

    goto :goto_35

    :catch_1b
    move-exception v0

    move-object/from16 v1, p0

    :goto_35
    move-object/from16 v14, p3

    move-object v2, v0

    move-object v4, v12

    goto/16 :goto_f

    :cond_36
    move-object/from16 v1, p0

    move-object/from16 v2, v34

    :cond_37
    :goto_36
    move-object/from16 v3, p2

    move-object v4, v12

    if-eqz v3, :cond_3a

    :try_start_46
    iget-boolean v5, v3, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez v5, :cond_3a

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "datetime"

    move-object/from16 v16, v8

    iget-wide v7, v3, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {v7, v8}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v6, "session_id"

    iget-object v7, v3, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "local_time_ms"

    iget-wide v7, v3, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v6, "tea_event_index"

    iget-wide v7, v3, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_38

    const-string v6, "ab_sdk_version"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAbSDKVersion()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_38
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_39

    const-string/jumbo v6, "user_unique_id"

    invoke-virtual {v5, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_39
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v5, "launch: "

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v3, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-virtual {v10, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v3, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ";"

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_37

    :catchall_b
    move-exception v0

    goto/16 :goto_2f

    :catch_1c
    move-exception v0

    move-object/from16 v14, p3

    move-object v2, v0

    goto/16 :goto_f

    :cond_3a
    move-object/from16 v16, v8

    :goto_37
    const/16 v3, 0xc8

    if-lt v13, v3, :cond_3b

    const-string/jumbo v3, "session_id= ? AND _id<= ?"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    iget-wide v6, v14, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-static/range {v39 .. v40}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    iget-object v6, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v7, "event"

    invoke-virtual {v6, v7, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    const/4 v3, 0x0

    aput-wide v39, p5, v3
    :try_end_46
    .catch Ljava/lang/OutOfMemoryError; {:try_start_46 .. :try_end_46} :catch_1c
    .catchall {:try_start_46 .. :try_end_46} :catchall_b

    move-object/from16 v7, v16

    goto :goto_38

    :cond_3b
    :try_start_47
    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "event"

    const-string/jumbo v6, "session_id = ?"

    move-object/from16 v7, v16

    invoke-virtual {v3, v5, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_47
    .catch Ljava/lang/OutOfMemoryError; {:try_start_47 .. :try_end_47} :catch_22
    .catchall {:try_start_47 .. :try_end_47} :catchall_e

    if-eqz p8, :cond_3c

    :try_start_48
    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string/jumbo v5, "session"

    const-string v6, "_id = ?"

    invoke-virtual {v3, v5, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_3c
    :goto_38
    if-eqz p8, :cond_3d

    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "page"

    const-string/jumbo v6, "session_id = ?"

    invoke-virtual {v3, v5, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "misc_log"

    const-string/jumbo v6, "session_id = ?"

    invoke-virtual {v3, v5, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/lang/OutOfMemoryError; {:try_start_48 .. :try_end_48} :catch_1c
    .catchall {:try_start_48 .. :try_end_48} :catchall_b

    :cond_3d
    :try_start_49
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_49
    .catch Ljava/lang/OutOfMemoryError; {:try_start_49 .. :try_end_49} :catch_22
    .catchall {:try_start_49 .. :try_end_49} :catchall_e

    if-lez v3, :cond_3e

    :try_start_4a
    const-string v3, "launch"

    invoke-virtual {v9, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4a .. :try_end_4a} :catch_1c
    .catchall {:try_start_4a .. :try_end_4a} :catchall_b

    :cond_3e
    :try_start_4b
    const-string/jumbo v2, "terminate"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2
    :try_end_4b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4b .. :try_end_4b} :catch_22
    .catchall {:try_start_4b .. :try_end_4b} :catchall_e

    if-eqz v2, :cond_40

    :try_start_4c
    const-string v2, "event"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "launch"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "item_impression"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "log_data"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "event_v3"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2
    :try_end_4c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4c .. :try_end_4c} :catch_1c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_b

    if-nez v2, :cond_3f

    goto :goto_39

    :cond_3f
    move-object v3, v9

    move-wide/from16 v7, v23

    const v5, 0xe7ef0

    const/4 v6, 0x0

    goto/16 :goto_3f

    :cond_40
    :goto_39
    :try_start_4d
    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ss/android/common/applog/EventVerify;->isEnable()Z

    move-result v2

    if-eqz v2, :cond_43

    const-string/jumbo v2, "terminate"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_41

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v2

    const-string/jumbo v3, "terminate"

    const-string/jumbo v5, "terminate"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Lorg/json/JSONArray;)V

    :cond_41
    const-string v2, "launch"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_42

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v2

    const-string v3, "launch"

    const-string v5, "launch"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Lorg/json/JSONArray;)V

    :cond_42
    const-string v2, "item_impression"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_43

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v2

    const-string v3, "item_impression"

    const-string v5, "item_impression"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Lorg/json/JSONArray;)V

    :cond_43
    const-string v2, "item_impression"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_45

    const-string v2, "item_impression"

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->item_impression:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v3, v5, v6}, Lcom/ss/android/common/applog/AppLogMonitor;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "impr:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_44

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    goto :goto_3a

    :cond_44
    const/4 v6, 0x0

    :goto_3a
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ";"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "impr: "

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_4d} :catch_1d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4d .. :try_end_4d} :catch_1c
    .catchall {:try_start_4d .. :try_end_4d} :catchall_b

    :catch_1d
    :cond_45
    :try_start_4e
    const-string v2, "magic_tag"

    const-string/jumbo v3, "ss_app_log"

    invoke-virtual {v9, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4e .. :try_end_4e} :catch_22
    .catchall {:try_start_4e .. :try_end_4e} :catchall_e

    move-object/from16 v2, p9

    move-object v3, v9

    if-eqz v2, :cond_46

    :try_start_4f
    const-string/jumbo v5, "time_sync"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4f .. :try_end_4f} :catch_1c
    .catchall {:try_start_4f .. :try_end_4f} :catchall_c

    goto :goto_3b

    :catchall_c
    move-exception v0

    move-object/from16 v14, p3

    goto/16 :goto_47

    :cond_46
    :goto_3b
    :try_start_50
    const-string v2, "header"

    move-object/from16 v14, v19

    invoke-virtual {v3, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "_gen_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const/4 v2, 0x1

    invoke-static {v3, v2}, Lcom/ss/android/common/applog/AppLog;->fillKeyIvForEncryptResp(Lorg/json/JSONObject;Z)[Ljava/lang/String;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, p6, v5
    :try_end_50
    .catch Ljava/lang/OutOfMemoryError; {:try_start_50 .. :try_end_50} :catch_22
    .catchall {:try_start_50 .. :try_end_50} :catchall_d

    if-eqz v2, :cond_47

    :try_start_51
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_51
    .catch Ljava/lang/OutOfMemoryError; {:try_start_51 .. :try_end_51} :catch_1c
    .catchall {:try_start_51 .. :try_end_51} :catchall_c

    move v6, v5

    goto :goto_3c

    :cond_47
    const/4 v6, 0x0

    :goto_3c
    :try_start_52
    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/DBHelper;->insertLog(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_52
    .catch Ljava/lang/OutOfMemoryError; {:try_start_52 .. :try_end_52} :catch_21
    .catchall {:try_start_52 .. :try_end_52} :catchall_d

    cmp-long v5, v7, v23

    if-gtz v5, :cond_48

    :try_start_53
    invoke-static {v2}, Lcom/ss/android/common/applog/LogReaper;->getTerminateSessionIdFromData(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    const/4 v9, 0x1

    new-array v11, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v5, v11, v9

    const/4 v5, 0x4

    invoke-static {v5, v9, v11}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    cmp-long v5, v7, v23

    if-gez v5, :cond_48

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_db_insert:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Lorg/json/JSONObject;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_53
    .catch Ljava/lang/OutOfMemoryError; {:try_start_53 .. :try_end_53} :catch_1e
    .catchall {:try_start_53 .. :try_end_53} :catchall_c

    goto :goto_3d

    :catch_1e
    move-exception v0

    move-object/from16 v14, p3

    move-object v2, v0

    move/from16 v12, v37

    const v5, 0xe7ef0

    goto/16 :goto_4e

    :cond_48
    :goto_3d
    const v5, 0xe7ef0

    if-lt v6, v5, :cond_49

    const/4 v9, 0x1

    :try_start_54
    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    aput-object v11, v9, v12

    const/4 v11, 0x6

    invoke-static {v11, v12, v9}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v9, Lcom/bytedance/applog/monitor/c$c;->f_size_limit:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v9}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Lorg/json/JSONObject;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_54
    .catch Ljava/lang/OutOfMemoryError; {:try_start_54 .. :try_end_54} :catch_1f
    .catchall {:try_start_54 .. :try_end_54} :catchall_c

    goto :goto_3e

    :catch_1f
    move-exception v0

    move-object/from16 v14, p3

    move-object v2, v0

    goto/16 :goto_12

    :cond_49
    :goto_3e
    :try_start_55
    iget-object v9, v1, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    invoke-static {v9, v7, v8, v2}, Lcom/ss/android/common/applog/LogDebugUtil;->trackLogInsert(Landroid/content/Context;JLjava/lang/String;)V

    const-string v2, "pack: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_3f
    iget-object v2, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/OutOfMemoryError; {:try_start_55 .. :try_end_55} :catch_20
    .catchall {:try_start_55 .. :try_end_55} :catchall_d

    :try_start_56
    iget-object v2, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    move-object/from16 v9, p3

    invoke-static {v9, v2}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursorAndEndTX(Landroid/database/Cursor;Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_56
    .catchall {:try_start_56 .. :try_end_56} :catchall_14

    monitor-exit p0

    return-wide v7

    :catch_20
    move-exception v0

    move-object/from16 v9, p3

    :goto_40
    move-object v2, v0

    move-object v14, v9

    goto/16 :goto_12

    :catch_21
    move-exception v0

    move-object/from16 v9, p3

    const v5, 0xe7ef0

    goto :goto_40

    :catchall_d
    move-exception v0

    goto :goto_44

    :catchall_e
    move-exception v0

    goto :goto_43

    :catch_22
    move-exception v0

    move-object/from16 v9, p3

    const v5, 0xe7ef0

    goto :goto_42

    :catch_23
    move-exception v0

    const v5, 0xe7ef0

    move-object/from16 v1, p0

    move-object/from16 v9, p3

    goto :goto_41

    :catch_24
    move-exception v0

    const v5, 0xe7ef0

    move-object/from16 v1, p0

    move-object/from16 v9, p3

    move/from16 v37, v4

    :goto_41
    move-object v4, v12

    :goto_42
    const/4 v12, 0x0

    goto :goto_45

    :catchall_f
    move-exception v0

    move-object/from16 v1, p0

    :goto_43
    move-object v3, v9

    :goto_44
    move-object/from16 v9, p3

    move-object v2, v0

    move-object v14, v9

    goto :goto_4a

    :catch_25
    move-exception v0

    const v5, 0xe7ef0

    const/4 v12, 0x0

    move-object/from16 v1, p0

    move-object/from16 v9, p3

    move/from16 v37, v4

    move-object/from16 v4, v29

    :goto_45
    move-object v2, v0

    move-object v14, v9

    goto :goto_46

    :catch_26
    move-exception v0

    move-object v1, v8

    move-object v4, v10

    move-object v9, v14

    const v5, 0xe7ef0

    move-object v2, v0

    :goto_46
    move/from16 v12, v37

    goto :goto_4d

    :catchall_10
    move-exception v0

    move-object v1, v8

    move-object v3, v11

    move-object v9, v14

    :goto_47
    move-object v2, v0

    goto :goto_4a

    :catch_27
    move-exception v0

    move-object v1, v8

    move-object v4, v10

    move-object v9, v14

    const v5, 0xe7ef0

    move-object v2, v0

    goto :goto_4d

    :catchall_11
    move-exception v0

    move-object v1, v8

    move-object v3, v11

    goto :goto_48

    :catch_28
    move-exception v0

    move-object v1, v8

    move-object v4, v10

    const v5, 0xe7ef0

    goto :goto_4c

    :catchall_12
    move-exception v0

    move-object v3, v4

    move-object v1, v8

    :goto_48
    move-object v2, v0

    :goto_49
    move-object/from16 v14, v22

    :goto_4a
    :try_start_57
    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->f_to_pack:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Lorg/json/JSONObject;Lcom/bytedance/applog/monitor/c$c;)V

    const-string v3, "batchSession exception "

    invoke-static {v3, v2}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_57
    .catchall {:try_start_57 .. :try_end_57} :catchall_13

    :try_start_58
    iget-object v2, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    :goto_4b
    invoke-static {v14, v2}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursorAndEndTX(Landroid/database/Cursor;Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_4f

    :catchall_13
    move-exception v0

    move-object v2, v0

    goto :goto_50

    :catch_29
    move-exception v0

    move-object v4, v5

    move-object v1, v8

    const v5, 0xe7ef0

    const/4 v12, 0x0

    :goto_4c
    move-object v2, v0

    move-object/from16 v14, v22

    :goto_4d
    const/4 v6, 0x0

    :goto_4e
    if-ge v6, v5, :cond_4a

    const v3, 0xc350

    if-ge v12, v3, :cond_4a

    iget-object v2, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_58
    .catchall {:try_start_58 .. :try_end_58} :catchall_14

    goto :goto_4b

    :goto_4f
    monitor-exit p0

    return-wide v23

    :cond_4a
    :try_start_59
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_59
    .catchall {:try_start_59 .. :try_end_59} :catchall_13

    :goto_50
    :try_start_5a
    iget-object v3, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    invoke-static {v14, v3}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursorAndEndTX(Landroid/database/Cursor;Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    :cond_4b
    :goto_51
    move-object v1, v8

    const-string v2, "batchSession db not establish and open"

    invoke-static {v2}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_5a
    .catchall {:try_start_5a .. :try_end_5a} :catchall_14

    monitor-exit p0

    const-wide/16 v2, -0x1

    return-wide v2

    :catchall_14
    move-exception v0

    goto :goto_52

    :catchall_15
    move-exception v0

    move-object v1, v8

    :goto_52
    move-object v2, v0

    monitor-exit p0

    goto :goto_54

    :goto_53
    throw v2

    :goto_54
    goto :goto_53
.end method

.method public cleanExpireLog()V
    .locals 2

    sget-wide v0, Lcom/ss/android/common/applog/AppLog;->sLogExpireTime:J

    invoke-virtual {p0, v0, v1}, Lcom/ss/android/common/applog/DBHelper;->cleanExpireLog(J)V

    return-void
.end method

.method public declared-synchronized cleanExpireLog(J)V
    .locals 4

    const-string v0, "delete expire log: "

    const-string/jumbo v1, "timestamp <= ? OR retry_count > "

    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/ss/android/common/applog/AppLog;->sLogRetryMaxCount:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p1

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, p1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object p2, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "queue"

    invoke-virtual {p2, v2, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    const-string p2, "delete expire log error:"

    invoke-static {p2, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_1
    :goto_1
    :try_start_3
    const-string p1, "cleanExpireLog db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized clearAllEvents()V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/DBHelper;->ALL_TABLE:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v4, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "delete table failed, "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :goto_2
    :try_start_3
    const-string v0, "clearAllEvents db not establish and open"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public declared-synchronized deleteEvent(J)Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "event"

    const-string v3, "_id = ?"

    invoke-virtual {p1, p2, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    monitor-exit p0

    return v1

    :cond_2
    :goto_0
    :try_start_1
    const-string p1, "deleteEvent db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method getDbSize()J
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/ss/android/common/applog/DBHelper;->DB_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public declared-synchronized getLog(J)Lcom/ss/android/common/applog/LogItem;
    .locals 11

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_1
    const-string v9, "_id ASC"

    const-string v10, "1"

    const-string v5, "_id > ?"

    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v6, p2

    iget-object v2, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "queue"

    sget-object v4, Lcom/ss/android/common/applog/DBHelper;->QUEUE_COLS:[Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Lcom/ss/android/common/applog/LogItem;

    invoke-direct {v2}, Lcom/ss/android/common/applog/LogItem;-><init>()V

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    int-to-long v3, p2

    iput-wide v3, v2, Lcom/ss/android/common/applog/LogItem;->id:J

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v2, Lcom/ss/android/common/applog/LogItem;->value:Ljava/lang/String;

    const/4 p2, 0x3

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/ss/android/common/applog/LogItem;->timestamp:J

    const/4 p2, 0x4

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    iput p2, v2, Lcom/ss/android/common/applog/LogItem;->retry_count:I

    const/4 p2, 0x5

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/ss/android/common/applog/LogItem;->retry_time:J

    const/4 p2, 0x6

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    iput p2, v2, Lcom/ss/android/common/applog/LogItem;->type:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v1, v2

    :cond_1
    :try_start_3
    invoke-static {p1}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    monitor-exit p0

    return-object v1

    :catch_0
    move-exception p2

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_1
    move-exception p2

    move-object p1, v1

    :goto_0
    :try_start_4
    const-string v0, "getLog exception "

    invoke-static {v0, p2}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    invoke-static {p1}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p2

    move-object v1, p1

    :goto_1
    :try_start_6
    invoke-static {v1}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    throw p2

    :cond_2
    :goto_2
    const-string p1, "getLog db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit p0

    return-object v1

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getSession(J)Lcom/ss/android/common/applog/LogSession;
    .locals 13

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    :try_start_1
    const-string v9, "_id DESC"

    const-string v10, "1"

    const-wide/16 v2, 0x0

    const/4 v0, 0x1

    const/4 v11, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_1

    const-string v2, "_id < ?"

    new-array v3, v0, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v11

    move-object v5, v2

    move-object v6, v3

    goto :goto_0

    :cond_1
    move-object v5, v1

    move-object v6, v5

    :goto_0
    iget-object v2, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string/jumbo v3, "session"

    sget-object v4, Lcom/ss/android/common/applog/DBHelper;->SESSION_COLS:[Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Lcom/ss/android/common/applog/LogSession;

    invoke-direct {p2}, Lcom/ss/android/common/applog/LogSession;-><init>()V

    invoke-interface {p1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p2, Lcom/ss/android/common/applog/LogSession;->id:J

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p2, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, p2, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    const/4 v2, 0x4

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-lez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, p2, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    const/4 v2, 0x5

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p2, Lcom/ss/android/common/applog/LogSession;->app_version:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, p2, Lcom/ss/android/common/applog/LogSession;->version_code:I

    const/4 v2, 0x7

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p2, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    const/16 v2, 0x8

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-lez v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p2, Lcom/ss/android/common/applog/LogSession;->launch_sent:Z

    const/16 v0, 0x9

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, p2, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    iput-boolean v11, p2, Lcom/ss/android/common/applog/LogSession;->active:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, p2

    :cond_4
    :try_start_3
    invoke-static {p1}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    goto :goto_4

    :catch_0
    move-exception p2

    move-object v12, p2

    move-object p2, p1

    move-object p1, v12

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    move-object p2, v1

    :goto_3
    :try_start_4
    const-string v0, "getLastSession exception "

    invoke-static {v0, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-static {p2}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    monitor-exit p0

    return-object v1

    :catchall_2
    move-exception p1

    move-object v1, p2

    :goto_4
    :try_start_6
    invoke-static {v1}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    throw p1

    :cond_5
    :goto_5
    const-string p1, "getSession db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    monitor-exit p0

    return-object v1

    :catchall_3
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized insertEvent(Lcom/ss/android/common/applog/LogEvent;)J
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "category"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "tag"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p1, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "label"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string/jumbo v1, "value"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->value:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "ext_value"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v1, p1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "ext_json"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string/jumbo v1, "user_id"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo v1, "timestamp"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo v1, "session_id"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->session_id:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "event_index"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogEvent;->teaEventIndex:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo v1, "user_type"

    iget v2, p1, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string/jumbo v1, "user_is_login"

    iget v2, p1, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string/jumbo v1, "user_is_auth"

    iget p1, p1, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "event"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :cond_3
    :goto_0
    :try_start_1
    const-string p1, "insertEvent db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized insertLog(Ljava/lang/String;I)J
    .locals 3

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string/jumbo v1, "value"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p1, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo p1, "retry_count"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string/jumbo p1, "retry_time"

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p1, "log_type"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "queue"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized insertMiscLog(JLjava/lang/String;Ljava/lang/String;)J
    .locals 2

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "log_type"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p3, "value"

    invoke-virtual {v0, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p3, "session_id"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p2, "misc_log"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized insertPage(Lcom/ss/android/common/applog/LogPage;J)J
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_1
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "pausetime"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    iget-wide v1, p1, Lcom/ss/android/common/applog/LogPage;->session_id:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    aput-object p3, p2, v1

    iget-object p3, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string/jumbo v1, "session"

    const-string v2, "_id = ?"

    invoke-virtual {p3, v1, v0, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    const-string/jumbo p3, "update session pausetime exception: "

    invoke-static {p3, p2}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    :try_start_3
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const-string p3, "name"

    iget-object v0, p1, Lcom/ss/android/common/applog/LogPage;->name:Ljava/lang/String;

    invoke-virtual {p2, p3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "duration"

    iget v0, p1, Lcom/ss/android/common/applog/LogPage;->duration:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string/jumbo p3, "session_id"

    iget-wide v0, p1, Lcom/ss/android/common/applog/LogPage;->session_id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string p3, "page"

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-wide p1

    :catch_1
    move-exception p1

    :try_start_4
    const-string p2, "insert page exception: "

    invoke-static {p2, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_1
    :goto_1
    :try_start_5
    const-string p1, "insertPage db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    const-wide/16 p1, -0x1

    return-wide p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized insertSession(Lcom/ss/android/common/applog/LogSession;)J
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p1, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string/jumbo v2, "value"

    iget-object v3, p1, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v2, "timestamp"

    iget-wide v3, p1, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "duration"

    iget v3, p1, Lcom/ss/android/common/applog/LogSession;->duration:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "non_page"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "app_version"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogSession;->app_version:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v0, "version_code"

    iget v2, p1, Lcom/ss/android/common/applog/LogSession;->version_code:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "event_index"

    iget-wide v2, p1, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string/jumbo v0, "session"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :cond_1
    :goto_0
    :try_start_1
    const-string p1, "insertSession db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onLogSent(JZ)Z
    .locals 18

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    const-string v4, "delete app_log: "

    const-string v5, "delete app_log: "

    monitor-enter p0

    :try_start_0
    iget-object v0, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    const-wide/16 v7, 0x0

    cmp-long v0, v2, v7

    if-gtz v0, :cond_1

    monitor-exit p0

    return v6

    :cond_1
    const/4 v7, 0x1

    :try_start_1
    new-array v15, v7, [Ljava/lang/String;

    invoke-static/range {p1 .. p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v15, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-nez p3, :cond_4

    const/16 v16, 0x0

    :try_start_2
    const-string/jumbo v0, "timestamp"

    const-string/jumbo v8, "retry_count"

    const-string/jumbo v9, "retry_time"

    filled-new-array {v0, v8, v9}, [Ljava/lang/String;

    move-result-object v10

    iget-object v8, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v9, "queue"

    const-string v11, "_id = ?"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v12, v15

    move-object/from16 v17, v15

    move-object v15, v0

    :try_start_3
    invoke-virtual/range {v8 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v0, :cond_2

    :try_start_5
    invoke-static {v8}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    monitor-exit p0

    return v6

    :cond_2
    :try_start_6
    invoke-interface {v8, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-interface {v8, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long v9, v11, v9

    sget-wide v13, Lcom/ss/android/common/applog/AppLog;->sLogExpireTime:J

    cmp-long v15, v9, v13

    if-gez v15, :cond_3

    sget v9, Lcom/ss/android/common/applog/AppLog;->sLogRetryMaxCount:I

    if-ge v0, v9, :cond_3

    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string/jumbo v10, "retry_count"

    add-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v9, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string/jumbo v0, "retry_time"

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v9, v0, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v0, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "queue"

    const-string v11, "_id = ?"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object/from16 v12, v17

    :try_start_7
    invoke-virtual {v0, v10, v9, v11, v12}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    invoke-static {v8}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    monitor-exit p0

    return v6

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_3
    move-object/from16 v12, v17

    :try_start_9
    invoke-static {v8}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    const/4 v0, 0x1

    const/4 v8, 0x1

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object/from16 v16, v8

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v12, v17

    :goto_0
    move-object/from16 v16, v8

    goto :goto_1

    :catch_2
    move-exception v0

    move-object/from16 v12, v17

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    move-object v12, v15

    :goto_1
    :try_start_a
    const-string v8, "onLogSent excepiton: "

    invoke-static {v8, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    invoke-static/range {v16 .. v16}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    const/4 v0, 0x0

    goto :goto_3

    :goto_2
    invoke-static/range {v16 .. v16}, Lcom/ss/android/common/applog/DBHelper;->safeCloseCursor(Landroid/database/Cursor;)V

    throw v0

    :cond_4
    move-object v12, v15

    const/4 v0, 0x1

    :goto_3
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_5

    iget-object v8, v1, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    invoke-static {v8, v2, v3}, Lcom/ss/android/common/applog/LogDebugUtil;->trackLogDiscard(Landroid/content/Context;J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :cond_5
    if-eqz v0, :cond_7

    :try_start_c
    iget-object v0, v1, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v8, "queue"

    const-string v9, "_id = ?"

    invoke-virtual {v0, v8, v9, v12}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :try_start_d
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    if-gtz v0, :cond_6

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->f_db_delete:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :cond_6
    const/4 v6, 0x1

    goto :goto_6

    :catchall_2
    move-exception v0

    const/4 v6, 0x1

    goto :goto_5

    :catchall_3
    move-exception v0

    :goto_5
    :try_start_e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :cond_7
    :goto_6
    monitor-exit p0

    return v6

    :cond_8
    :goto_7
    :try_start_f
    const-string v0, "onLogSent db not establish and open"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    monitor-exit p0

    return v6

    :catchall_4
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public recordDbSize()V
    .locals 5

    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/ss/android/common/applog/DBHelper;->DB_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->database:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    :cond_0
    return-void
.end method

.method public declared-synchronized setSessionLaunchSent(J)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_1
    const-string v0, "_id=?"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v2, p2

    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    const-string p2, "launch_sent"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object p2, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string/jumbo v1, "session"

    invoke-virtual {p2, v1, p1, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    const-string/jumbo p2, "setSessionLaunchSent exception: "

    invoke-static {p2, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_1
    :goto_1
    :try_start_3
    const-string/jumbo p1, "setSessionLaunchSent db not establish and open"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized updateLogData(JLjava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string/jumbo v1, "value"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/ss/android/common/applog/DBHelper;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "queue"

    const-string v2, "_id = ?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v3, p2

    invoke-virtual {p3, v1, v0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

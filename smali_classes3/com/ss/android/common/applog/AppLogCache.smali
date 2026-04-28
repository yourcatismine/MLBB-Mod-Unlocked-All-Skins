.class public Lcom/ss/android/common/applog/AppLogCache;
.super Ljava/lang/Object;
.source "AppLogCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;
    }
.end annotation


# static fields
.field private static final LIMIT_EVENT_SIZE:I = 0xc8

.field private static volatile sInstance:Lcom/ss/android/common/applog/AppLogCache;


# instance fields
.field private final mEventData:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    return-void
.end method

.method static synthetic access$000(Lcom/ss/android/common/applog/AppLogCache;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    return-object p0
.end method

.method static getCacheInstance()Lcom/ss/android/common/applog/AppLogCache;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLogCache;->sInstance:Lcom/ss/android/common/applog/AppLogCache;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/AppLogCache;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/AppLogCache;->sInstance:Lcom/ss/android/common/applog/AppLogCache;

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/AppLogCache;

    invoke-direct {v1}, Lcom/ss/android/common/applog/AppLogCache;-><init>()V

    sput-object v1, Lcom/ss/android/common/applog/AppLogCache;->sInstance:Lcom/ss/android/common/applog/AppLogCache;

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
    sget-object v0, Lcom/ss/android/common/applog/AppLogCache;->sInstance:Lcom/ss/android/common/applog/AppLogCache;

    return-object v0
.end method


# virtual methods
.method cacheEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 15

    move-object v12, p0

    iget-object v13, v12, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    monitor-enter v13

    :try_start_0
    iget-object v0, v12, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-le v0, v1, :cond_0

    iget-object v0, v12, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v2, v2, v1}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mCategory:Ljava/lang/String;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->f_cache:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_0
    iget-object v0, v12, Lcom/ss/android/common/applog/AppLogCache;->mEventData:Ljava/util/LinkedList;

    new-instance v14, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;

    move-object v1, v14

    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v1 .. v11}, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;-><init>(Lcom/ss/android/common/applog/AppLogCache;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    invoke-virtual {v0, v14}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v13

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method handleCacheEvent(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Lcom/ss/android/common/applog/AppLogCache$1;

    const-string v1, "handle_cached_events"

    invoke-direct {v0, p0, v1, p1}, Lcom/ss/android/common/applog/AppLogCache$1;-><init>(Lcom/ss/android/common/applog/AppLogCache;Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/ss/android/common/applog/AppLogCache$1;->start()V

    return-void
.end method

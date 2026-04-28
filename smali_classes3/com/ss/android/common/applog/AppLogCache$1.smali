.class Lcom/ss/android/common/applog/AppLogCache$1;
.super Ljava/lang/Thread;
.source "AppLogCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/AppLogCache;->handleCacheEvent(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/android/common/applog/AppLogCache;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/AppLogCache;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLogCache$1;->this$0:Lcom/ss/android/common/applog/AppLogCache;

    iput-object p3, p0, Lcom/ss/android/common/applog/AppLogCache$1;->val$context:Landroid/content/Context;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getWaitDid()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLogCache$1;->val$context:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/ss/android/deviceregister/core/e;->tryWaitDeviceInit(Landroid/content/Context;J)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->tryWaitDeviceInit()V

    :goto_0
    :try_start_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLogCache$1;->this$0:Lcom/ss/android/common/applog/AppLogCache;

    invoke-static {v1}, Lcom/ss/android/common/applog/AppLogCache;->access$000(Lcom/ss/android/common/applog/AppLogCache;)Ljava/util/LinkedList;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/ss/android/common/applog/AppLogCache$1;->this$0:Lcom/ss/android/common/applog/AppLogCache;

    invoke-static {v2}, Lcom/ss/android/common/applog/AppLogCache;->access$000(Lcom/ss/android/common/applog/AppLogCache;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLogCache$1;->this$0:Lcom/ss/android/common/applog/AppLogCache;

    invoke-static {v2}, Lcom/ss/android/common/applog/AppLogCache;->access$000(Lcom/ss/android/common/applog/AppLogCache;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;

    const/4 v2, 0x0

    iget-object v3, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mCategory:Ljava/lang/String;

    iget-object v4, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mTag:Ljava/lang/String;

    iget-object v5, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mLabel:Ljava/lang/String;

    iget-wide v6, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mValue:J

    iget-wide v8, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mExt_value:J

    iget-boolean v10, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mInstant_only:Z

    iget-object v11, v1, Lcom/ss/android/common/applog/AppLogCache$AppLogEventData;->mExt_json:Lorg/json/JSONObject;

    invoke-static/range {v2 .. v11}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void
.end method

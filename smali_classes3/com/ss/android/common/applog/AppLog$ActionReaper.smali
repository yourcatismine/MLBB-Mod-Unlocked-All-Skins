.class Lcom/ss/android/common/applog/AppLog$ActionReaper;
.super Ljava/lang/Thread;
.source "AppLog.java"

# interfaces
.implements Lcom/ss/android/deviceregister/DeviceRegisterManager$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/AppLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ActionReaper"
.end annotation


# instance fields
.field private mCheckEnd:Z

.field final synthetic this$0:Lcom/ss/android/common/applog/AppLog;


# direct methods
.method public constructor <init>(Lcom/ss/android/common/applog/AppLog;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    const-string p1, "ActionReaper"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->mCheckEnd:Z

    return-void
.end method

.method private tryPrepareUpdateConfig()V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->addOnDeviceConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V

    return-void
.end method


# virtual methods
.method public onDeviceRegistrationInfoChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->DEVICE_ID_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v0, v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "device_id"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "install_id"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iput-object v1, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {p1, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLog;->access$402(Lcom/ss/android/common/applog/AppLog;Z)Z

    return-void
.end method

.method public onDidLoadLocally(Z)V
    .locals 0

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/ss/android/common/applog/AppLog;->access$602(Z)Z

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->access$700()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {p1}, Lcom/ss/android/common/applog/AppLog;->access$800(Lcom/ss/android/common/applog/AppLog;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/applog/AppLog;->access$900(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onRemoteConfigUpdate(ZZ)V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->access$400(Lcom/ss/android/common/applog/AppLog;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {p1, v1}, Lcom/ss/android/common/applog/AppLog;->access$402(Lcom/ss/android/common/applog/AppLog;Z)Z

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    const/4 v0, 0x1

    invoke-static {p1, v1, v0, p2}, Lcom/ss/android/common/applog/AppLog;->access$500(Lcom/ss/android/common/applog/AppLog;ZZZ)V

    :cond_1
    return-void
.end method

.method public run()V
    .locals 4

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog$ActionReaper;->tryPrepareUpdateConfig()V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->access$100(Lcom/ss/android/common/applog/AppLog;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "can not setup LogReaper"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->access$200(Lcom/ss/android/common/applog/AppLog;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v0}, Lcom/ss/android/common/applog/AppLog;->checkSessionEnd()V

    :goto_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_5

    :try_start_1
    iget-boolean v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->mCheckEnd:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-static {v2}, Lcom/ss/android/common/applog/AppLog;->access$300(Lcom/ss/android/common/applog/AppLog;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :goto_1
    :try_start_2
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v1, :cond_3

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    const-string v0, "ActionReadper quit"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    :try_start_3
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    goto :goto_3

    :cond_5
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    :goto_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz v1, :cond_6

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v3, v1}, Lcom/ss/android/common/applog/AppLog;->processItem(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    iput-boolean v2, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->mCheckEnd:Z

    goto :goto_4

    :cond_6
    iget-boolean v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->mCheckEnd:Z

    if-eqz v1, :cond_7

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->mCheckEnd:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog;->checkSessionEnd()V

    :cond_7
    :goto_4
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog$ActionReaper;->this$0:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v1, v2, v0}, Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZ)V

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_6

    :goto_5
    throw v1

    :goto_6
    goto :goto_5
.end method

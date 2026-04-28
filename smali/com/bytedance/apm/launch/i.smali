.class public Lcom/bytedance/apm/launch/i;
.super Ljava/lang/Object;
.source "LaunchSceneHelper.java"


# static fields
.field private static final a:Ljava/lang/String; = "LaunchSceneHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Landroid/os/Message;)Landroid/content/Intent;
    .locals 4

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_0

    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v3, 0x64

    if-ne v1, v3, :cond_0

    :try_start_0
    const-string p0, "intent"

    invoke-static {v0, p0}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_1

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_2

    iget p0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x9f

    if-ne p0, v1, :cond_2

    :try_start_1
    const-string p0, "mActivityCallbacks"

    invoke-static {v0, p0}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "mIntent"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static b(Landroid/os/Message;)Landroid/content/Intent;
    .locals 2

    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x72

    if-eq v0, v1, :cond_2

    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x79

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x73

    if-ne v0, v1, :cond_1

    const-string v0, "args"

    goto :goto_1

    :cond_1
    const-string v0, ""

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "intent"

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_3

    :try_start_0
    iget-object p0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method static c(Landroid/os/Message;)Landroid/content/Intent;
    .locals 2

    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x71

    if-ne v0, v1, :cond_0

    const-string v0, "intent"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_1

    :try_start_0
    iget-object p0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static d(Landroid/os/Message;)Landroid/content/Intent;
    .locals 2

    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_1

    const/16 v1, 0x79

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9f

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    invoke-static {p0}, Lcom/bytedance/apm/launch/i;->c(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_0
    :pswitch_1
    invoke-static {p0}, Lcom/bytedance/apm/launch/i;->b(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p0}, Lcom/bytedance/apm/launch/i;->a(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x71
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static getFirstActivityIntent()Landroid/content/Intent;
    .locals 7

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    const-string v1, "mQueue"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/MessageQueue;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v1, "mMessages"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    const/16 v2, 0x9f

    const/16 v3, 0x64

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHInActivityThread()Ljava/lang/Object;

    move-result-object v5

    if-ne v4, v5, :cond_1

    invoke-static {v1}, Lcom/bytedance/monitor/util/a;->isMessageNeedInterrupt(Landroid/os/Message;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, v1, Landroid/os/Message;->what:I

    if-eq v4, v3, :cond_0

    if-eq v4, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lcom/bytedance/apm/launch/i;->d(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_1

    monitor-exit v0

    return-object v4

    :cond_1
    :goto_0
    const-class v4, Landroid/os/Message;

    const-string v5, "next"

    invoke-static {v4, v5}, Lcom/bytedance/monitor/util/b;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_2
    :goto_1
    if-eqz v1, :cond_4

    invoke-static {v4, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v5

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHInActivityThread()Ljava/lang/Object;

    move-result-object v6

    if-ne v5, v6, :cond_2

    invoke-static {v1}, Lcom/bytedance/monitor/util/a;->isMessageNeedInterrupt(Landroid/os/Message;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget v5, v1, Landroid/os/Message;->what:I

    if-eq v5, v3, :cond_3

    if-eq v5, v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v1}, Lcom/bytedance/apm/launch/i;->d(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_2

    monitor-exit v0

    return-object v5

    :cond_4
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getFirstComponentIntent()Landroid/content/Intent;
    .locals 5

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    const-string v1, "mQueue"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/MessageQueue;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v1, "mMessages"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHInActivityThread()Ljava/lang/Object;

    move-result-object v3

    if-ne v2, v3, :cond_0

    invoke-static {v1}, Lcom/bytedance/monitor/util/a;->isMessageNeedInterrupt(Landroid/os/Message;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/bytedance/apm/launch/i;->d(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_0

    monitor-exit v0

    return-object v2

    :cond_0
    const-class v2, Landroid/os/Message;

    const-string v3, "next"

    invoke-static {v2, v3}, Lcom/bytedance/monitor/util/b;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/bytedance/monitor/util/b;->readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHInActivityThread()Ljava/lang/Object;

    move-result-object v4

    if-ne v3, v4, :cond_1

    invoke-static {v1}, Lcom/bytedance/monitor/util/a;->isMessageNeedInterrupt(Landroid/os/Message;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v1}, Lcom/bytedance/apm/launch/i;->d(Landroid/os/Message;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_1

    monitor-exit v0

    return-object v3

    :cond_2
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

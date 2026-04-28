.class Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;
.super Landroid/os/Handler;
.source "LogTrace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/LogTrace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LogTraceHandler"
.end annotation


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    :try_start_0
    invoke-static {}, Lcom/ss/android/common/applog/LogTrace;->access$000()Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    move-result-object v6

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object p1, p1, v2

    check-cast p1, Ljava/lang/String;

    invoke-interface {v6, p1}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onPackSizeOverflow(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_1
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object v0, p1, v2

    check-cast v0, Ljava/lang/String;

    aget-object v1, p1, v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x3

    aget-object p1, p1, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v6, v0, v1, v2, p1}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onEventSizeOverflow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_1

    :pswitch_2
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object p1, p1, v2

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    const-string/jumbo v1, "terminate"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    move-object v0, v6

    invoke-interface/range {v0 .. v5}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onLogDataStateChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_0

    :pswitch_3
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object p1, p1, v2

    check-cast p1, Ljava/util/List;

    invoke-interface {v6, p1}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onEventExpired(Ljava/util/List;)V

    goto :goto_1

    :pswitch_4
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object v0, p1, v2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    aget-object p1, p1, v1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {v6, v0, v1, v2}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onEventInsertResult(ZJ)V

    goto :goto_1

    :pswitch_5
    if-eqz v6, :cond_0

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v6, p1}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onEventDiscard(I)V

    goto :goto_1

    :pswitch_6
    if-eqz v6, :cond_0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    aget-object v0, p1, v2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    aget-object p1, p1, v1

    check-cast p1, Ljava/util/List;

    invoke-interface {v6, v0, p1}, Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;->onLogRequestResult(ZLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v0, "handle log trace exception"

    invoke-static {v0, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

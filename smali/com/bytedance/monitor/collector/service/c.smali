.class public Lcom/bytedance/monitor/collector/service/c;
.super Ljava/lang/Object;
.source "ServiceFollowBean.java"


# static fields
.field public static final BIND_SERVICE:I = 0x79

.field public static final CREATE_SERVICE:I = 0x72

.field public static final DUMP_SERVICE:I = 0x7b

.field public static final SERVICE_ARGS:I = 0x73

.field public static final STOP_SERVICE:I = 0x74

.field public static final UNBIND_SERVICE:I = 0x7a

.field private static a:Ljava/lang/reflect/Field;

.field private static b:Ljava/lang/reflect/Field;

.field private static c:Ljava/lang/reflect/Field;

.field private static d:Ljava/lang/reflect/Field;

.field private static e:Ljava/lang/reflect/Field;

.field private static f:Ljava/lang/reflect/Field;


# instance fields
.field public mServiceName:Ljava/lang/String;

.field public mThreadName:Ljava/lang/String;

.field public mTimeStamp:J

.field public mToken:Ljava/lang/String;

.field public mWhat:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IJLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/service/c;->mServiceName:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/monitor/collector/service/c;->mWhat:I

    iput-wide p3, p0, Lcom/bytedance/monitor/collector/service/c;->mTimeStamp:J

    iput-object p5, p0, Lcom/bytedance/monitor/collector/service/c;->mToken:Ljava/lang/String;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/monitor/collector/service/c;->mThreadName:Ljava/lang/String;

    return-void
.end method

.method public static fetchServiceName(Landroid/os/Message;)Lcom/bytedance/monitor/collector/service/c;
    .locals 14

    const-string v0, "message.what = "

    :try_start_0
    iget v1, p0, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "token"

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    :try_start_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    goto/16 :goto_1

    :pswitch_1
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->f:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->f:Ljava/lang/reflect/Field;

    :cond_0
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->f:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_7

    new-instance v7, Lcom/bytedance/monitor/collector/service/c;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/collector/service/d;->getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v7

    :pswitch_2
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->e:Ljava/lang/reflect/Field;

    if-nez v0, :cond_1

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->e:Ljava/lang/reflect/Field;

    :cond_1
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->e:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_7

    new-instance v7, Lcom/bytedance/monitor/collector/service/c;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/collector/service/d;->getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v7

    :pswitch_3
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->d:Ljava/lang/reflect/Field;

    if-nez v0, :cond_2

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->d:Ljava/lang/reflect/Field;

    :cond_2
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->d:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_7

    new-instance v7, Lcom/bytedance/monitor/collector/service/c;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/collector/service/d;->getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v7

    :pswitch_4
    new-instance v0, Lcom/bytedance/monitor/collector/service/c;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object v1

    iget-object v2, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/IBinder;

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/collector/service/d;->getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v9

    iget v10, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v0

    :pswitch_5
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->c:Ljava/lang/reflect/Field;

    if-nez v0, :cond_3

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->c:Ljava/lang/reflect/Field;

    :cond_3
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->c:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_7

    new-instance v7, Lcom/bytedance/monitor/collector/service/c;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/collector/service/d;->getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v7

    :pswitch_6
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->a:Ljava/lang/reflect/Field;

    if-nez v0, :cond_4

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "info"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->a:Ljava/lang/reflect/Field;

    :cond_4
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->b:Ljava/lang/reflect/Field;

    if-nez v0, :cond_5

    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/c;->b:Ljava/lang/reflect/Field;

    :cond_5
    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->a:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ServiceInfo;

    if-eqz v0, :cond_6

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    move-object v2, v0

    sget-object v0, Lcom/bytedance/monitor/collector/service/c;->b:Ljava/lang/reflect/Field;

    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v0, Lcom/bytedance/monitor/collector/service/c;

    iget v3, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Landroid/os/Message;->what:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " is not excepted!"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_7
    new-instance v0, Lcom/bytedance/monitor/collector/service/c;

    const-string v3, "unknow"

    iget v4, p0, Landroid/os/Message;->what:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string v7, "unknow"

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/monitor/collector/service/c;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x72
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ServiceFollowBean{mServiceName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/service/c;->mServiceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mWhat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/monitor/collector/service/c;->mWhat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/service/c;->mTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mToken=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/service/c;->mToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mThreadName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/service/c;->mThreadName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

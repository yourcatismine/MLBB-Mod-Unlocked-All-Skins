.class public Lcom/bytedance/crash/anr/m;
.super Ljava/lang/Object;
.source "LooperMonitor.java"


# static fields
.field private static final a:Ljava/lang/String; = "LooperMonitor"

.field private static b:Z = false

.field private static c:I = 0x0

.field private static d:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/crash/entity/f;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile e:J = -0x1L

.field private static f:J = 0x64L

.field private static g:J = 0x0L

.field private static h:J = 0x0L

.field private static i:J = 0x0L

.field private static j:I = 0x0

.field private static k:Z = false

.field private static volatile l:Ljava/lang/String; = null

.field private static volatile m:Z = false

.field private static n:I = -0x1

.field private static volatile o:J = 0x0L

.field private static p:J = -0x1L

.field private static q:J = -0x1L

.field private static r:I = -0x1

.field private static s:Landroid/os/MessageQueue;

.field private static t:Ljava/lang/reflect/Field;

.field private static u:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(I)I
    .locals 0

    sput p0, Lcom/bytedance/crash/anr/m;->n:I

    return p0
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->p:J

    return-wide p0
.end method

.method private static a(Landroid/os/Message;)Landroid/os/Message;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/anr/m;->u:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "android.os.Message"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "next"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/anr/m;->u:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sget-object v0, Lcom/bytedance/crash/anr/m;->u:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Message;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1

    :cond_0
    :try_start_1
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Message;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    return-object v1
.end method

.method private static a(Landroid/os/MessageQueue;)Landroid/os/Message;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/anr/m;->t:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "android.os.MessageQueue"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "mMessages"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/anr/m;->t:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sget-object v0, Lcom/bytedance/crash/anr/m;->t:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Message;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1

    :cond_0
    :try_start_1
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Message;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    return-object v1
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/crash/anr/m;->l:Ljava/lang/String;

    return-object p0
.end method

.method private static a(Landroid/os/Message;J)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string/jumbo v1, "when"

    invoke-virtual {p0}, Landroid/os/Message;->getWhen()J

    move-result-wide v2

    sub-long/2addr v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p1, "callback"

    invoke-virtual {p0}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string/jumbo p1, "what"

    iget p2, p0, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p1, "target"

    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    const-string p1, "barrier"

    iget p2, p0, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :goto_0
    const-string p1, "arg1"

    iget p2, p0, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "arg2"

    iget p2, p0, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_3

    const-string p1, "obj"

    iget-object p0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    :goto_1
    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/crash/entity/f;JJJIILjava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/bytedance/crash/anr/m;->b(Lcom/bytedance/crash/entity/f;JJJIILjava/lang/String;)V

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/anr/m;->k:Z

    return p0
.end method

.method static synthetic b(I)I
    .locals 0

    sput p0, Lcom/bytedance/crash/anr/m;->j:I

    return p0
.end method

.method static synthetic b(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->q:J

    return-wide p0
.end method

.method private static b(Lcom/bytedance/crash/entity/f;JJJIILjava/lang/String;)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/entity/f;->mDurationCpuTime:J

    iput-wide p5, p0, Lcom/bytedance/crash/entity/f;->mDurationTick:J

    iput-wide p3, p0, Lcom/bytedance/crash/entity/f;->mDuration:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/crash/entity/f;->mIncluseIdle:Z

    iput p8, p0, Lcom/bytedance/crash/entity/f;->mMsgs:I

    if-eqz p9, :cond_0

    iput-object p9, p0, Lcom/bytedance/crash/entity/f;->mScheduleMsg:Ljava/lang/String;

    :cond_0
    iput p7, p0, Lcom/bytedance/crash/entity/f;->mType:I

    return-void
.end method

.method static synthetic b()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->k:Z

    return v0
.end method

.method static synthetic c(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->h:J

    return-wide p0
.end method

.method static synthetic c()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/anr/m;->r()V

    return-void
.end method

.method static synthetic d()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->p:J

    return-wide v0
.end method

.method static synthetic d(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->i:J

    return-wide p0
.end method

.method public static dumpDispatchingMessage()Landroid/os/Message;
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/anr/m;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    monitor-enter v0

    :try_start_0
    invoke-static {v0}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/MessageQueue;)Landroid/os/Message;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static dumpDispatchingMessageAsJson()Lorg/json/JSONObject;
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/anr/m;->getDispatchingMsg()Lcom/bytedance/crash/entity/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/f;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    :try_start_0
    const-string v2, "message"

    iget-object v3, v0, Lcom/bytedance/crash/entity/f;->mScheduleMsg:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "currentMessageCost"

    iget-wide v3, v0, Lcom/bytedance/crash/entity/f;->mDuration:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "currentMessageCpu"

    iget-wide v3, v0, Lcom/bytedance/crash/entity/f;->mDurationCpuTime:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "currentTick"

    sget-wide v2, Lcom/bytedance/crash/anr/m;->e:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-object v1
.end method

.method public static dumpDispatchingMessageDuration()J
    .locals 5

    sget-wide v0, Lcom/bytedance/crash/anr/m;->e:J

    sget-wide v2, Lcom/bytedance/crash/anr/m;->q:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1

    :goto_0
    sget-wide v2, Lcom/bytedance/crash/anr/m;->f:J

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public static dumpMainLooperHistoryMsg()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/entity/f;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/k;->getLooperMonitorImpl()Lcom/bytedance/apm/k$a;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/k;->getLooperMonitorImpl()Lcom/bytedance/apm/k$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm/k$a;->dumpMainLooperHistoryMsg()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    nop

    :cond_0
    sget-object v0, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/anr/m;->m:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sget v2, Lcom/bytedance/crash/anr/m;->c:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    sget v1, Lcom/bytedance/crash/anr/m;->r:I

    :goto_0
    sget-object v2, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    sget-object v2, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/entity/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_1
    sget v2, Lcom/bytedance/crash/anr/m;->r:I

    if-ge v1, v2, :cond_4

    sget-object v2, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/entity/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_4
    sput-boolean v3, Lcom/bytedance/crash/anr/m;->m:Z

    return-object v0
.end method

.method public static dumpMsgAsJson()Lorg/json/JSONArray;
    .locals 4

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMainLooperHistoryMsg()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/entity/f;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lcom/bytedance/crash/entity/f;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-object v0
.end method

.method public static dumpPendingMessages(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/anr/m;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    monitor-enter v0

    :try_start_0
    invoke-static {v0}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/MessageQueue;)Landroid/os/Message;

    move-result-object v3

    if-nez v3, :cond_1

    monitor-exit v0

    return-object v1

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v3, :cond_2

    add-int/lit8 v4, v1, 0x1

    if-ge v1, p0, :cond_2

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    move v1, v4

    goto :goto_0

    :cond_2
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;
    .locals 10

    invoke-static {}, Lcom/bytedance/crash/anr/m;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v0}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/MessageQueue;)Landroid/os/Message;

    move-result-object v2

    if-nez v2, :cond_1

    monitor-exit v0

    return-object v1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-eqz v2, :cond_3

    const/16 v5, 0x12c

    if-ge v3, v5, :cond_3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2, p1, p2}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/Message;J)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v6, "id"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    :try_start_3
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v2}, Landroid/os/Message;->getWhen()J

    move-result-wide v5

    sub-long/2addr v5, p1

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_2

    if-le v3, p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v2}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    goto :goto_0

    :cond_3
    :goto_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p1

    const-string p2, "NPTH_CATCH"

    invoke-virtual {p1, p2, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method static synthetic e()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->e:J

    return-wide v0
.end method

.method static synthetic e(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->o:J

    return-wide p0
.end method

.method static synthetic f()I
    .locals 2

    sget v0, Lcom/bytedance/crash/anr/m;->j:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/bytedance/crash/anr/m;->j:I

    return v0
.end method

.method static synthetic f(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/m;->e:J

    return-wide p0
.end method

.method static synthetic g()I
    .locals 1

    sget v0, Lcom/bytedance/crash/anr/m;->j:I

    return v0
.end method

.method public static getDispatchingMsg()Lcom/bytedance/crash/entity/f;
    .locals 5

    invoke-static {}, Lcom/bytedance/apm/k;->getLooperMonitorImpl()Lcom/bytedance/apm/k$a;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/k;->getLooperMonitorImpl()Lcom/bytedance/apm/k$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/apm/k$a;->getDispatchingMsg()Lcom/bytedance/crash/entity/f;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    new-instance v0, Lcom/bytedance/crash/entity/f;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/f;-><init>()V

    sget-object v1, Lcom/bytedance/crash/anr/m;->l:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/crash/entity/f;->mScheduleMsg:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageDuration()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/crash/entity/f;->mDuration:J

    invoke-static {}, Lcom/bytedance/crash/anr/m;->t()J

    move-result-wide v1

    sget-wide v3, Lcom/bytedance/crash/anr/m;->h:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/bytedance/crash/entity/f;->mDurationCpuTime:J

    return-object v0
.end method

.method public static getMainMessageQueue()Landroid/os/MessageQueue;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/anr/m;->s:Landroid/os/MessageQueue;

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/anr/m;->s:Landroid/os/MessageQueue;

    goto :goto_0

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/anr/m;->s:Landroid/os/MessageQueue;

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mQueue"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/MessageQueue;

    sput-object v0, Lcom/bytedance/crash/anr/m;->s:Landroid/os/MessageQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    sget-object v0, Lcom/bytedance/crash/anr/m;->s:Landroid/os/MessageQueue;

    return-object v0
.end method

.method static synthetic h()J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/anr/m;->t()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic i()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->m:Z

    return v0
.end method

.method public static isValidState()Z
    .locals 10

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageDuration()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/anr/m;->t()J

    move-result-wide v2

    sget-wide v4, Lcom/bytedance/crash/anr/m;->h:J

    sub-long/2addr v2, v4

    sget-wide v4, Lcom/bytedance/crash/anr/m;->e:J

    sget-boolean v6, Lcom/bytedance/crash/anr/m;->b:Z

    sget-boolean v7, Lcom/bytedance/crash/anr/m;->k:Z

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v6, 0x0

    cmp-long v9, v4, v6

    if-ltz v9, :cond_1

    cmp-long v4, v2, v6

    if-ltz v4, :cond_1

    cmp-long v2, v0, v6

    if-ltz v2, :cond_1

    const/4 v8, 0x1

    :cond_1
    :goto_0
    return v8
.end method

.method static synthetic j()Lcom/bytedance/crash/entity/f;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/anr/m;->q()Lcom/bytedance/crash/entity/f;

    move-result-object v0

    return-object v0
.end method

.method static synthetic k()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->h:J

    return-wide v0
.end method

.method static synthetic l()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->i:J

    return-wide v0
.end method

.method static synthetic m()J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/anr/m;->s()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic n()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->g:J

    return-wide v0
.end method

.method static synthetic o()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->f:J

    return-wide v0
.end method

.method static synthetic p()J
    .locals 4

    sget-wide v0, Lcom/bytedance/crash/anr/m;->e:J

    const-wide/16 v2, 0x1

    sub-long v2, v0, v2

    sput-wide v2, Lcom/bytedance/crash/anr/m;->e:J

    return-wide v0
.end method

.method private static q()Lcom/bytedance/crash/entity/f;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sget v1, Lcom/bytedance/crash/anr/m;->c:I

    if-ne v0, v1, :cond_0

    sget v0, Lcom/bytedance/crash/anr/m;->r:I

    add-int/lit8 v0, v0, 0x1

    rem-int/2addr v0, v1

    sput v0, Lcom/bytedance/crash/anr/m;->r:I

    sget-object v1, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/entity/f;

    return-object v0

    :cond_0
    new-instance v0, Lcom/bytedance/crash/entity/f;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/f;-><init>()V

    sget-object v1, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget v1, Lcom/bytedance/crash/anr/m;->r:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/bytedance/crash/anr/m;->r:I

    return-object v0
.end method

.method private static r()V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/bytedance/crash/anr/m;->g:J

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/bytedance/crash/anr/m$4;

    invoke-direct {v0}, Lcom/bytedance/crash/anr/m$4;-><init>()V

    sget-wide v2, Lcom/bytedance/crash/anr/m;->f:J

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static restartLooperMonitor()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    return-void
.end method

.method private static s()J
    .locals 4

    sget v0, Lcom/bytedance/crash/anr/m;->n:I

    const-wide/16 v1, 0x0

    if-gez v0, :cond_0

    return-wide v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    sget v3, Lcom/bytedance/crash/anr/m;->n:I

    invoke-virtual {v0, v3}, Lcom/bytedance/crash/util/NativeTools;->getThreadCpuTimeMills(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    return-wide v1
.end method

.method public static setMessageLogging()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/k;->getLooperMonitorImpl()Lcom/bytedance/apm/k$a;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/k;->getInstance()Lcom/bytedance/crash/runtime/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/k;->start()V

    invoke-static {}, Lcom/bytedance/crash/runtime/k;->getInstance()Lcom/bytedance/crash/runtime/k;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/anr/m$2;

    invoke-direct {v1}, Lcom/bytedance/crash/anr/m$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/k;->registerSyncStartPrinter(Landroid/util/Printer;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/k;->getInstance()Lcom/bytedance/crash/runtime/k;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/anr/m$3;

    invoke-direct {v1}, Lcom/bytedance/crash/anr/m$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/k;->registerSyncEndPrinter(Landroid/util/Printer;)V

    invoke-static {}, Lcom/bytedance/crash/anr/m;->t()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/crash/anr/m;->h:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/crash/anr/m;->i:J

    :cond_1
    :goto_0
    return-void
.end method

.method public static startMainLooperMonitor(II)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    const/16 v0, 0xa

    if-le p0, v0, :cond_1

    sput p0, Lcom/bytedance/crash/anr/m;->c:I

    :cond_1
    if-le p1, v0, :cond_2

    int-to-long p0, p1

    sput-wide p0, Lcom/bytedance/crash/anr/m;->f:J

    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Lcom/bytedance/crash/anr/m;->d:Ljava/util/List;

    new-instance p0, Lcom/bytedance/crash/anr/m$1;

    invoke-direct {p0}, Lcom/bytedance/crash/anr/m$1;-><init>()V

    invoke-static {p0}, Lcom/bytedance/crash/runtime/b;->registerConfigRefreshListener(Lcom/bytedance/crash/runtime/b$a;)V

    invoke-static {}, Lcom/bytedance/crash/anr/m;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/anr/m;->a(Landroid/os/MessageQueue;)Landroid/os/Message;

    return-void
.end method

.method public static stopMainLooperMonitor()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/anr/m;->b:Z

    return-void
.end method

.method private static t()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/anr/m;->o:J

    return-wide v0
.end method

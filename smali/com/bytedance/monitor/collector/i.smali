.class public Lcom/bytedance/monitor/collector/i;
.super Lcom/bytedance/monitor/collector/b;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/i$c;,
        Lcom/bytedance/monitor/collector/i$d;,
        Lcom/bytedance/monitor/collector/i$a;,
        Lcom/bytedance/monitor/collector/i$g;,
        Lcom/bytedance/monitor/collector/i$b;,
        Lcom/bytedance/monitor/collector/i$e;,
        Lcom/bytedance/monitor/collector/i$f;
    }
.end annotation


# static fields
.field private static volatile D:Lcom/bytedance/monitor/collector/h; = null

.field private static I:[I = null

.field private static J:[I = null

.field private static K:I = 0x0

.field public static final NO_MESSAGE_RUNNING:Ljava/lang/String; = "no message running"

.field public static dumpStackTimeSwitch:Z = false

.field private static final g:Ljava/lang/String; = "LooperDispatchMonitor"

.field private static final h:I = 0x9

.field private static final i:I = 0x1

.field private static final j:I = 0x8

.field private static final k:I = 0xa

.field private static final l:I = 0x64

.field private static m:I = 0x0

.field private static n:I = 0x0

.field private static final o:I = 0x12c

.field private static final p:I = 0xf4240

.field public static sCheckTimeLevelSwitch:Z

.field public static sNeedCheckTime:Z


# instance fields
.field private A:Ljava/lang/String;

.field private B:Ljava/lang/String;

.field private C:Lcom/bytedance/monitor/collector/a;

.field private volatile E:Z

.field private F:Z

.field private final G:Lcom/bytedance/apm/thread/d;

.field private volatile H:Z

.field private L:Ljava/lang/Runnable;

.field f:Lcom/bytedance/monitor/collector/i$c;

.field private q:I

.field private volatile r:I

.field private s:I

.field private t:I

.field private u:Lcom/bytedance/monitor/collector/i$f;

.field private v:Lcom/bytedance/monitor/collector/i$b;

.field private w:J

.field private x:J

.field private y:I

.field private z:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/bytedance/monitor/collector/i;->I:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/bytedance/monitor/collector/i;->J:[I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/monitor/collector/i;->sNeedCheckTime:Z

    sput-boolean v0, Lcom/bytedance/monitor/collector/i;->sCheckTimeLevelSwitch:Z

    sput-boolean v0, Lcom/bytedance/monitor/collector/i;->dumpStackTimeSwitch:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x258
        0x12c
    .end array-data

    :array_1
    .array-data 4
        0xc8
        0x64
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/monitor/collector/i;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 3

    const-string v0, "block_looper_info"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/monitor/collector/b;-><init>(ILjava/lang/String;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/monitor/collector/i;->q:I

    iput p1, p0, Lcom/bytedance/monitor/collector/i;->r:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/bytedance/monitor/collector/i;->s:I

    const/16 v0, 0xc8

    iput v0, p0, Lcom/bytedance/monitor/collector/i;->t:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i;->w:J

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i;->x:J

    const/4 v2, -0x1

    iput v2, p0, Lcom/bytedance/monitor/collector/i;->y:I

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i;->z:J

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/i;->E:Z

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/i;->F:Z

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/i;->H:Z

    new-instance p1, Lcom/bytedance/monitor/collector/i$2;

    invoke-direct {p1, p0}, Lcom/bytedance/monitor/collector/i$2;-><init>(Lcom/bytedance/monitor/collector/i;)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->L:Ljava/lang/Runnable;

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getInstance()Lcom/bytedance/monitor/collector/service/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/service/d;->start()V

    new-instance p1, Lcom/bytedance/monitor/collector/i$1;

    invoke-direct {p1, p0}, Lcom/bytedance/monitor/collector/i$1;-><init>(Lcom/bytedance/monitor/collector/i;)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->f:Lcom/bytedance/monitor/collector/i$c;

    if-nez p2, :cond_1

    sget-boolean p1, Lcom/bytedance/monitor/collector/i;->sNeedCheckTime:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->G:Lcom/bytedance/apm/thread/d;

    goto :goto_1

    :cond_1
    :goto_0
    new-instance p1, Lcom/bytedance/apm/thread/d;

    const-string p2, "looper_monitor"

    invoke-direct {p1, p2}, Lcom/bytedance/apm/thread/d;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->G:Lcom/bytedance/apm/thread/d;

    invoke-virtual {p1}, Lcom/bytedance/apm/thread/d;->start()V

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/i;->h()V

    new-instance p2, Lcom/bytedance/monitor/collector/i$b;

    const/16 v0, 0x12c

    invoke-direct {p2, v0}, Lcom/bytedance/monitor/collector/i$b;-><init>(I)V

    iput-object p2, p0, Lcom/bytedance/monitor/collector/i;->v:Lcom/bytedance/monitor/collector/i$b;

    iget-object p2, p0, Lcom/bytedance/monitor/collector/i;->L:Ljava/lang/Runnable;

    sget v0, Lcom/bytedance/monitor/collector/i;->m:I

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/i;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    return-object p1
.end method

.method private a(IJ)Lorg/json/JSONArray;
    .locals 7

    invoke-static {}, Lcom/bytedance/monitor/collector/l;->getMainMessageQueue()Landroid/os/MessageQueue;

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
    invoke-static {v0}, Lcom/bytedance/monitor/collector/l;->getMessageObject(Landroid/os/MessageQueue;)Landroid/os/Message;

    move-result-object v2

    if-nez v2, :cond_1

    monitor-exit v0

    return-object v1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-eqz v2, :cond_2

    if-ge v3, p1, :cond_2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2, p2, p3}, Lcom/bytedance/monitor/collector/i;->a(Landroid/os/Message;J)Lorg/json/JSONObject;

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

    invoke-static {v2}, Lcom/bytedance/monitor/collector/l;->a(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    goto :goto_0

    :cond_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-object v1
.end method

.method private a(J)Lorg/json/JSONObject;
    .locals 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "message"

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "currentMessageCost"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i;->x:J

    sub-long v2, p1, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "currentMessageCpu"

    iget v2, p0, Lcom/bytedance/monitor/collector/i;->y:I

    invoke-static {v2}, Lcom/bytedance/monitor/collector/p;->getCpuTime(I)J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i;->z:J

    sub-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "messageCount"

    iget v2, p0, Lcom/bytedance/monitor/collector/i;->q:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "start"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i;->x:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "end"

    invoke-virtual {v0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method private static a(Landroid/os/Message;J)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/os/Message;->getWhen()J

    move-result-wide v1

    sub-long/2addr v1, p1

    const-string/jumbo p1, "when"

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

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

    iget-object p2, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string p1, "start"

    invoke-virtual {p0}, Landroid/os/Message;->getWhen()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p0, "end"

    const/4 p1, -0x1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method private a(IJLjava/lang/String;)V
    .locals 7

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V

    return-void
.end method

.method private a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/i;->F:Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/collector/i$f;->a(I)Lcom/bytedance/monitor/collector/i$e;

    move-result-object p1

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/i;->w:J

    sub-long v0, p2, v0

    iput-wide v0, p1, Lcom/bytedance/monitor/collector/i$e;->e:J

    if-eqz p5, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i;->z:J

    sub-long v2, v0, v2

    iput-wide v2, p1, Lcom/bytedance/monitor/collector/i$e;->f:J

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i;->z:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    iput-wide v0, p1, Lcom/bytedance/monitor/collector/i$e;->f:J

    :goto_0
    iget p5, p0, Lcom/bytedance/monitor/collector/i;->q:I

    iput p5, p1, Lcom/bytedance/monitor/collector/i$e;->d:I

    iput-object p4, p1, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    iget-object p4, p0, Lcom/bytedance/monitor/collector/i;->A:Ljava/lang/String;

    iput-object p4, p1, Lcom/bytedance/monitor/collector/i$e;->mLastScheduleMsg:Ljava/lang/String;

    iget-wide p4, p0, Lcom/bytedance/monitor/collector/i;->w:J

    iput-wide p4, p1, Lcom/bytedance/monitor/collector/i$e;->startTime:J

    iput-wide p2, p1, Lcom/bytedance/monitor/collector/i$e;->a:J

    iget-wide p4, p0, Lcom/bytedance/monitor/collector/i;->x:J

    iput-wide p4, p1, Lcom/bytedance/monitor/collector/i$e;->b:J

    if-eqz p6, :cond_1

    iput-object p6, p1, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    :cond_1
    iget-object p4, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    invoke-virtual {p4, p1}, Lcom/bytedance/monitor/collector/i$f;->a(Lcom/bytedance/monitor/collector/i$e;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/monitor/collector/i;->q:I

    iput-wide p2, p0, Lcom/bytedance/monitor/collector/i;->w:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/i;ZJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/monitor/collector/i;->a(ZJ)V

    return-void
.end method

.method private a(ZJ)V
    .locals 13

    move-object v8, p0

    move-wide v9, p2

    iget v0, v8, Lcom/bytedance/monitor/collector/i;->r:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/monitor/collector/i;->r:I

    const v2, 0xffff

    and-int/2addr v0, v2

    iput v0, v8, Lcom/bytedance/monitor/collector/i;->r:I

    const/4 v0, 0x0

    iput-boolean v0, v8, Lcom/bytedance/monitor/collector/i;->F:Z

    iget-wide v2, v8, Lcom/bytedance/monitor/collector/i;->w:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    iput-wide v9, v8, Lcom/bytedance/monitor/collector/i;->w:J

    :cond_0
    iget-wide v2, v8, Lcom/bytedance/monitor/collector/i;->x:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    iput-wide v9, v8, Lcom/bytedance/monitor/collector/i;->x:J

    :cond_1
    iget v0, v8, Lcom/bytedance/monitor/collector/i;->y:I

    if-gez v0, :cond_2

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    iput v0, v8, Lcom/bytedance/monitor/collector/i;->y:I

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v2

    iput-wide v2, v8, Lcom/bytedance/monitor/collector/i;->z:J

    :cond_2
    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->getCurrentService()Lcom/bytedance/monitor/collector/service/c;

    move-result-object v7

    invoke-static {}, Lcom/bytedance/monitor/collector/service/d;->clearCurrentService()V

    iget-wide v2, v8, Lcom/bytedance/monitor/collector/i;->w:J

    sub-long v2, v9, v2

    iget v0, v8, Lcom/bytedance/monitor/collector/i;->t:I

    int-to-long v4, v0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_3

    if-eqz v7, :cond_9

    :cond_3
    iget-wide v2, v8, Lcom/bytedance/monitor/collector/i;->x:J

    sub-long v4, v9, v2

    int-to-long v11, v0

    const/16 v0, 0x9

    cmp-long v6, v4, v11

    if-gtz v6, :cond_5

    if-eqz v7, :cond_4

    goto :goto_0

    :cond_4
    iget-object v1, v8, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    invoke-direct {p0, v0, v9, v10, v1}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;)V

    goto :goto_1

    :cond_5
    :goto_0
    if-eqz p1, :cond_7

    iget v4, v8, Lcom/bytedance/monitor/collector/i;->q:I

    if-nez v4, :cond_6

    const-string v0, "no message running"

    invoke-direct {p0, v1, v9, v10, v0}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;)V

    goto :goto_1

    :cond_6
    iget-object v1, v8, Lcom/bytedance/monitor/collector/i;->A:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;)V

    const/4 v1, 0x1

    const-string v4, "no message running"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-wide v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V

    goto :goto_1

    :cond_7
    iget v0, v8, Lcom/bytedance/monitor/collector/i;->q:I

    if-nez v0, :cond_8

    const/16 v1, 0x8

    iget-object v4, v8, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    const/4 v5, 0x1

    move-object v0, p0

    move-wide v2, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V

    goto :goto_1

    :cond_8
    const/16 v1, 0x9

    iget-object v4, v8, Lcom/bytedance/monitor/collector/i;->A:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V

    const/16 v1, 0x8

    iget-object v4, v8, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    const/4 v5, 0x1

    move-wide v2, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/monitor/collector/i;->a(IJLjava/lang/String;ZLcom/bytedance/monitor/collector/service/c;)V

    :cond_9
    :goto_1
    iput-wide v9, v8, Lcom/bytedance/monitor/collector/i;->x:J

    iget-object v7, v8, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    iget-boolean v0, v8, Lcom/bytedance/monitor/collector/i;->d:Z

    if-eqz v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    iget-object v11, v0, Lcom/bytedance/monitor/collector/o;->b:Lcom/bytedance/apm/thread/d;

    new-instance v12, Lcom/bytedance/monitor/collector/i$4;

    move-object v0, v12

    move-object v1, p0

    move v2, p1

    move-wide v3, p2

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/monitor/collector/i$4;-><init>(Lcom/bytedance/monitor/collector/i;ZJJLjava/lang/String;)V

    invoke-virtual {v11, v12}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    :cond_a
    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/i;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/i;->F:Z

    return p0
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/i;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/i;->H:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$f;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/monitor/collector/i;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i;->A:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c()I
    .locals 1

    sget v0, Lcom/bytedance/monitor/collector/i;->K:I

    return v0
.end method

.method static synthetic c(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i;->v:Lcom/bytedance/monitor/collector/i$b;

    return-object p0
.end method

.method static synthetic d()I
    .locals 1

    sget v0, Lcom/bytedance/monitor/collector/i;->n:I

    return v0
.end method

.method static synthetic d(Lcom/bytedance/monitor/collector/i;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/monitor/collector/i;->r:I

    return p0
.end method

.method static synthetic e()Lcom/bytedance/monitor/collector/h;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/i;->D:Lcom/bytedance/monitor/collector/h;

    return-object v0
.end method

.method static synthetic e(Lcom/bytedance/monitor/collector/i;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/i;->H:Z

    return p0
.end method

.method static synthetic f()I
    .locals 1

    sget v0, Lcom/bytedance/monitor/collector/i;->m:I

    return v0
.end method

.method static synthetic f(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/h;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/i;->g()Lcom/bytedance/monitor/collector/h;

    move-result-object p0

    return-object p0
.end method

.method private g()Lcom/bytedance/monitor/collector/h;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/i;->D:Lcom/bytedance/monitor/collector/h;

    return-object v0
.end method

.method static synthetic g(Lcom/bytedance/monitor/collector/i;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i;->L:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic h(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/apm/thread/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i;->G:Lcom/bytedance/apm/thread/d;

    return-object p0
.end method

.method private h()V
    .locals 4

    sget-boolean v0, Lcom/bytedance/monitor/collector/i;->dumpStackTimeSwitch:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    sget-boolean v3, Lcom/bytedance/monitor/collector/i;->sCheckTimeLevelSwitch:Z

    if-eqz v3, :cond_0

    sget-object v0, Lcom/bytedance/monitor/collector/i;->J:[I

    aget v0, v0, v2

    sput v0, Lcom/bytedance/monitor/collector/i;->m:I

    sget-object v2, Lcom/bytedance/monitor/collector/i;->I:[I

    aget v1, v2, v1

    sput v1, Lcom/bytedance/monitor/collector/i;->n:I

    div-int/2addr v1, v0

    sput v1, Lcom/bytedance/monitor/collector/i;->K:I

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    sget-boolean v3, Lcom/bytedance/monitor/collector/i;->sCheckTimeLevelSwitch:Z

    if-nez v3, :cond_1

    sget-object v0, Lcom/bytedance/monitor/collector/i;->J:[I

    aget v0, v0, v1

    sput v0, Lcom/bytedance/monitor/collector/i;->m:I

    sget-object v2, Lcom/bytedance/monitor/collector/i;->I:[I

    aget v1, v2, v1

    sput v1, Lcom/bytedance/monitor/collector/i;->n:I

    div-int/2addr v1, v0

    sput v1, Lcom/bytedance/monitor/collector/i;->K:I

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    sget-boolean v3, Lcom/bytedance/monitor/collector/i;->sCheckTimeLevelSwitch:Z

    if-eqz v3, :cond_2

    sget-object v0, Lcom/bytedance/monitor/collector/i;->J:[I

    aget v0, v0, v2

    sput v0, Lcom/bytedance/monitor/collector/i;->m:I

    sget-object v1, Lcom/bytedance/monitor/collector/i;->I:[I

    aget v1, v1, v2

    sput v1, Lcom/bytedance/monitor/collector/i;->n:I

    div-int/2addr v1, v0

    sput v1, Lcom/bytedance/monitor/collector/i;->K:I

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/bytedance/monitor/collector/i;->sCheckTimeLevelSwitch:Z

    if-nez v0, :cond_3

    sget-object v0, Lcom/bytedance/monitor/collector/i;->J:[I

    aget v0, v0, v1

    sput v0, Lcom/bytedance/monitor/collector/i;->m:I

    sget-object v1, Lcom/bytedance/monitor/collector/i;->I:[I

    aget v1, v1, v2

    sput v1, Lcom/bytedance/monitor/collector/i;->n:I

    div-int/2addr v1, v0

    sput v1, Lcom/bytedance/monitor/collector/i;->K:I

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic i(Lcom/bytedance/monitor/collector/i;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/monitor/collector/i;->q:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/monitor/collector/i;->q:I

    return v0
.end method

.method private i()V
    .locals 3

    iget v0, p0, Lcom/bytedance/monitor/collector/i;->c:I

    const/16 v1, 0x12c

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    iput v1, p0, Lcom/bytedance/monitor/collector/i;->s:I

    const/16 v0, 0xc8

    iput v0, p0, Lcom/bytedance/monitor/collector/i;->t:I

    goto :goto_0

    :cond_1
    const/16 v0, 0x64

    iput v0, p0, Lcom/bytedance/monitor/collector/i;->s:I

    iput v1, p0, Lcom/bytedance/monitor/collector/i;->t:I

    :goto_0
    return-void
.end method

.method static synthetic j(Lcom/bytedance/monitor/collector/i;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    return-object p0
.end method

.method public static setDumpStackTicks(I)V
    .locals 0

    sput p0, Lcom/bytedance/monitor/collector/i;->K:I

    return-void
.end method

.method public static setStackTracer(Lcom/bytedance/monitor/collector/h;)V
    .locals 0

    sput-object p0, Lcom/bytedance/monitor/collector/i;->D:Lcom/bytedance/monitor/collector/h;

    return-void
.end method


# virtual methods
.method a()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->a()V

    return-void
.end method

.method protected a(I)V
    .locals 0

    return-void
.end method

.method b()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->b()V

    return-void
.end method

.method public dumpCheckTime()Lorg/json/JSONArray;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i;->v:Lcom/bytedance/monitor/collector/i$b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$b;->c()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public dumpCurrentMsgItem(J)Lcom/bytedance/monitor/collector/i$e;
    .locals 3

    new-instance v0, Lcom/bytedance/monitor/collector/i$e;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/i$e;-><init>()V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i;->B:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i;->A:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/monitor/collector/i$e;->mLastScheduleMsg:Ljava/lang/String;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i;->x:J

    sub-long/2addr p1, v1

    iput-wide p1, v0, Lcom/bytedance/monitor/collector/i$e;->e:J

    iget p1, p0, Lcom/bytedance/monitor/collector/i;->y:I

    invoke-static {p1}, Lcom/bytedance/monitor/collector/p;->getCpuTime(I)J

    move-result-wide p1

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i;->z:J

    sub-long/2addr p1, v1

    iput-wide p1, v0, Lcom/bytedance/monitor/collector/i$e;->f:J

    iget p1, p0, Lcom/bytedance/monitor/collector/i;->q:I

    iput p1, v0, Lcom/bytedance/monitor/collector/i$e;->d:I

    return-object v0
.end method

.method public dumpHistoryMsg()Lorg/json/JSONArray;
    .locals 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/i$f;->b()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/monitor/collector/i$e;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v3}, Lcom/bytedance/monitor/collector/i$e;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    return-object v0
.end method

.method public dumpHistoryMsgItem()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/i$e;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$f;->b()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method dumpInfo()Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/i;->dumpMessages()Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method dumpInfosRange(JJ)Landroid/util/Pair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    :try_start_0
    new-instance p1, Landroid/util/Pair;

    iget-object p2, p0, Lcom/bytedance/monitor/collector/i;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/i;->dumpMessages()Lorg/json/JSONObject;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public dumpMessages()Lorg/json/JSONObject;
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/i;->dumpHistoryMsg()Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {p0, v0, v1}, Lcom/bytedance/monitor/collector/i;->a(J)Lorg/json/JSONObject;

    move-result-object v4

    const/16 v5, 0x64

    invoke-direct {p0, v5, v0, v1}, Lcom/bytedance/monitor/collector/i;->a(IJ)Lorg/json/JSONArray;

    move-result-object v0

    :try_start_0
    const-string v1, "history_message"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "current_message"

    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pending_messages"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "check_time_info"

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/i;->dumpCheckTime()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v2
.end method

.method public getLastItem()Lcom/bytedance/monitor/collector/i$e;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-boolean v2, p0, Lcom/bytedance/monitor/collector/i;->F:Z

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$f;->a()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/monitor/collector/i$e;->c:I

    const/16 v2, 0x8

    if-eq v0, v2, :cond_2

    return-object v1

    :cond_2
    iget-object v0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i$f;->a()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    return-object v0
.end method

.method start()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/monitor/collector/b;->start()V

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/i;->startDispatchMonitor()V

    return-void
.end method

.method public startDispatchMonitor()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/i;->E:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/i;->E:Z

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/i;->i()V

    new-instance v0, Lcom/bytedance/monitor/collector/i$f;

    iget v1, p0, Lcom/bytedance/monitor/collector/i;->s:I

    invoke-direct {v0, v1}, Lcom/bytedance/monitor/collector/i$f;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i;->u:Lcom/bytedance/monitor/collector/i$f;

    new-instance v0, Lcom/bytedance/monitor/collector/i$3;

    invoke-direct {v0, p0}, Lcom/bytedance/monitor/collector/i$3;-><init>(Lcom/bytedance/monitor/collector/i;)V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i;->C:Lcom/bytedance/monitor/collector/a;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/j;->register(Lcom/bytedance/monitor/collector/a;)V

    invoke-static {}, Lcom/bytedance/monitor/collector/l;->getMainMessageQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/monitor/collector/l;->getMessageObject(Landroid/os/MessageQueue;)Landroid/os/Message;

    return-void
.end method

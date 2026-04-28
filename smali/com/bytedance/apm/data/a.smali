.class public abstract Lcom/bytedance/apm/data/a;
.super Ljava/lang/Object;
.source "BaseDataPipeline.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/bytedance/apm/data/b;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/services/slardar/config/a;"
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "BaseDataPipeline"

.field private static b:I = 0x3e8

.field private static f:Z


# instance fields
.field private final c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile d:Z

.field private volatile e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/data/a;->e:Z

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/data/a;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/data/a;Lcom/bytedance/apm/data/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/data/a;->d(Lcom/bytedance/apm/data/b;)V

    return-void
.end method

.method private a(Lcom/bytedance/tracing/internal/f;)V
    .locals 2

    const-string v0, "batch_tracing"

    invoke-virtual {p1}, Lcom/bytedance/tracing/internal/f;->getSubTypeLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/tracing/internal/f;->packLog()Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/tracing/internal/a;->stripData(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm6/commonevent/model/d;

    invoke-direct {v0, p1}, Lcom/bytedance/apm6/commonevent/model/d;-><init>(Lorg/json/JSONArray;)V

    invoke-static {v0}, Lcom/bytedance/apm6/commonevent/b;->monitorTrace(Lcom/bytedance/apm6/commonevent/model/d;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/apm6/commonevent/model/d;

    invoke-virtual {p1}, Lcom/bytedance/tracing/internal/f;->packLog()Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/bytedance/apm6/commonevent/model/d;-><init>(Lorg/json/JSONObject;)V

    invoke-static {v0}, Lcom/bytedance/apm6/commonevent/b;->monitorTrace(Lcom/bytedance/apm6/commonevent/model/d;)V

    :goto_0
    return-void
.end method

.method protected static a()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method

.method private b()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/a$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/data/a$2;-><init>(Lcom/bytedance/apm/data/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private d(Lcom/bytedance/apm/data/b;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/a;->a(Lcom/bytedance/apm/data/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/a;->b(Lcom/bytedance/apm/data/b;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/data/a;->d:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/a;->c(Lcom/bytedance/apm/data/b;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/bytedance/apm/data/a;->e(Lcom/bytedance/apm/data/b;)V

    :goto_0
    return-void
.end method

.method private e(Lcom/bytedance/apm/data/b;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const-string v0, "apm_cache_buffer_full:"

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    sget v3, Lcom/bytedance/apm/data/a;->b:I

    if-le v2, v3, :cond_2

    iget-object v2, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/data/b;

    sget-boolean v3, Lcom/bytedance/apm/data/a;->f:Z

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/bytedance/apm/data/a;->e:Z

    if-nez v3, :cond_1

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v3

    const-string v4, "apm_cache_buffer_full"

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/l;->ensureNotReachHere(Ljava/lang/String;)V

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/bytedance/apm/data/a;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :try_start_1
    const-string v3, "apm_debug"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Lcom/bytedance/apm/data/b;->packLog()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm/logging/a;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/bytedance/apm/data/a;->c:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public static setCacheBufferMaxSize(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/data/a;->b:I

    return-void
.end method

.method public static setReportFullException(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/data/a;->f:Z

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ZZ)V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "type:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " isSaveUnSampleLog:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "isSampled:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " log:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v2, "BaseDataPipeline"

    invoke-static {v2, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-static {p1, p3, p4}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    :cond_0
    if-eqz p4, :cond_3

    invoke-static {p3}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "tracing"

    invoke-static {p1, p5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_1

    new-instance p5, Lcom/bytedance/tracing/internal/f;

    const/4 v0, 0x0

    invoke-direct {p5, p4, v0, v1, p2}, Lcom/bytedance/tracing/internal/f;-><init>(Lorg/json/JSONObject;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-direct {p0, p5}, Lcom/bytedance/apm/data/a;->a(Lcom/bytedance/tracing/internal/f;)V

    goto :goto_0

    :cond_1
    const-string p5, "common_log"

    invoke-static {p1, p5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_2

    new-instance p5, Lcom/bytedance/apm6/commonevent/model/c;

    invoke-direct {p5, p2, p4}, Lcom/bytedance/apm6/commonevent/model/c;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p5}, Lcom/bytedance/apm6/commonevent/b;->monitorLegacyEvent(Lcom/bytedance/apm6/commonevent/model/c;)V

    goto :goto_0

    :cond_2
    new-instance p5, Lcom/bytedance/apm6/commonevent/model/c;

    invoke-direct {p5, p1, p4}, Lcom/bytedance/apm6/commonevent/model/c;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p5}, Lcom/bytedance/apm6/commonevent/b;->monitorLegacyEvent(Lcom/bytedance/apm6/commonevent/model/c;)V

    goto :goto_0

    :cond_3
    if-eqz p5, :cond_4

    invoke-static {}, Lcom/bytedance/apm/logging/a;->isUnSampleEnable()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Lcom/bytedance/apm/logging/a;->onUnSampleLog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    invoke-static {}, Lcom/bytedance/apm/observer/a;->getInstance()Lcom/bytedance/apm/observer/a;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Lcom/bytedance/apm/observer/a;->notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string p2, "ui_action"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/bytedance/apm/data/ui/a;->getInstance()Lcom/bytedance/apm/data/ui/a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bytedance/apm/data/ui/a;->addRecord(Lorg/json/JSONObject;)V

    :cond_5
    return-void
.end method

.method protected a(Lcom/bytedance/apm/data/b;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method protected b(Lcom/bytedance/apm/data/b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method protected abstract c(Lcom/bytedance/apm/data/b;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public final handle(Lcom/bytedance/apm/data/b;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/b;->inWorkThread()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/data/a$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/data/a$1;-><init>(Lcom/bytedance/apm/data/a;Lcom/bytedance/apm/data/b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/apm/data/a;->d(Lcom/bytedance/apm/data/b;)V

    :goto_0
    return-void
.end method

.method public init()V
    .locals 1

    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-interface {v0, p0}, Lcom/bytedance/services/slardar/config/IConfigManager;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    return-void
.end method

.method public onReady()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/data/a;->d:Z

    invoke-direct {p0}, Lcom/bytedance/apm/data/a;->b()V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/doctor/c;->getInstance()Lcom/bytedance/apm/doctor/c;

    move-result-object v0

    const-string v1, "APM_SETTING_READY"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 0

    return-void
.end method

.class public final Lcom/bytedance/crash/upload/i;
.super Ljava/lang/Object;
.source "EnsureReporter.java"


# static fields
.field private static a:I = 0x0

.field private static final b:I = 0x3

.field private static c:I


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

.method static synthetic a([Ljava/lang/StackTraceElement;I)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/i;->b([Ljava/lang/StackTraceElement;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/bytedance/crash/entity/b;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getExceptionUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/upload/f;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Throwable;",
            "[",
            "Ljava/lang/StackTraceElement;",
            "I",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v11, p0

    move-object/from16 v3, p4

    invoke-static/range {p11 .. p11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "core_exception_monitor"

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object/from16 v5, p11

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/bytedance/crash/upload/i;->a:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exception has been discard due to exceed limit before Npth.init: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_1
    sget v0, Lcom/bytedance/crash/upload/i;->a:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/bytedance/crash/upload/i;->a:I

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/config/a;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0, v5}, Lcom/bytedance/crash/runtime/b;->getLogTypeSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exception has been discard due to not sampled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-static {p0, v3}, Lcom/bytedance/crash/runtime/b;->getExceptionMessageSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exception has been discard due to not sampled message: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/crash/runtime/g;->get()Lcom/bytedance/crash/runtime/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/g;->checkEnableExceptionBeforeEnqueue()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exception has been discard due to exceed limit: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " msg: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v13

    new-instance v14, Lcom/bytedance/crash/upload/i$1;

    move-object v0, v14

    move-object/from16 v1, p8

    move-object/from16 v2, p9

    move-object/from16 v3, p4

    move-object/from16 v4, p7

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p5

    move-object/from16 v10, p10

    move-object v11, p0

    move-object/from16 v12, p6

    invoke-direct/range {v0 .. v12}, Lcom/bytedance/crash/upload/i$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;IZLjava/lang/String;Ljava/lang/Object;Ljava/util/Map;)V

    invoke-virtual {v13, v14}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Throwable;",
            "[",
            "Ljava/lang/StackTraceElement;",
            "I",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Thread;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-virtual/range {p7 .. p7}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-static/range {v0 .. v11}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "reportJavaCrash: npth is not init, dispose"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "reportJavaCrash: stop upload, dispose"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_1
    sget v0, Lcom/bytedance/crash/upload/i;->c:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    const-string p0, "reportJavaCrash: > 3 times, dispose"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->h()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p0, "reportJavaCrash: not sample, dispose"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_3
    sget v0, Lcom/bytedance/crash/upload/i;->c:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/bytedance/crash/upload/i;->c:I

    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/java/a;->d(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic a(Ljava/util/Map;Lcom/bytedance/crash/entity/d;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/i;->b(Ljava/util/Map;Lcom/bytedance/crash/entity/d;)V

    return-void
.end method

.method private static a([Ljava/lang/StackTraceElement;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/StackTraceElement;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v6, p5

    move-object v8, p3

    move-object v9, p4

    invoke-static/range {v0 .. v9}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 10

    const/4 v0, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    const/4 v9, 0x0

    move-object v1, p1

    move-object v2, p0

    move v3, p4

    move-object v4, p2

    move-object v8, p3

    invoke-static/range {v0 .. v9}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 10

    const/4 v0, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    move-object v1, p1

    move-object v2, p0

    move v3, p5

    move-object v4, p2

    move-object v8, p3

    move-object v9, p4

    invoke-static/range {v0 .. v9}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b([Ljava/lang/StackTraceElement;I)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_2

    array-length v0, p0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    array-length v1, p0

    if-ge p1, v1, :cond_1

    aget-object v1, p0, p1

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/ae;->getStackTraceElementInfo(Ljava/lang/StackTraceElement;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Ljava/util/Map;Lcom/bytedance/crash/entity/d;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/crash/entity/d;",
            ")V"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string p0, "custom"

    invoke-virtual {p1, p0, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static report([Ljava/lang/StackTraceElement;ILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/StackTraceElement;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v4, "core_exception_monitor"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/bytedance/crash/upload/i;->a([Ljava/lang/StackTraceElement;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static reportException(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static reportException(Ljava/lang/Throwable;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "core_exception_monitor"

    invoke-static {p0, p1, p2, v0}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public static reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    const-string v8, "EnsureNotReachHere"

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v9, p4

    invoke-static/range {v0 .. v9}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static reportForce([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/bytedance/crash/upload/i;->a([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static reportForceDelay([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/bytedance/crash/upload/i;->a([Ljava/lang/StackTraceElement;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static reportNativeException(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x1

    :try_start_0
    const-string v10, "EnsureNotReachHere"

    const/4 v11, 0x0

    move-object v0, p0

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object v7, p3

    move-object v8, p1

    move-object v9, p2

    invoke-static/range {v0 .. v11}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Object;Ljava/lang/Throwable;[Ljava/lang/StackTraceElement;ILjava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

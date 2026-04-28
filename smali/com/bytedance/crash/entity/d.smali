.class public Lcom/bytedance/crash/entity/d;
.super Lcom/bytedance/crash/entity/b;
.source "EventBody.java"


# static fields
.field public static final BLOCK_INTERVAL:Ljava/lang/String; = "caton_interval"

.field public static final KEY_CATEGORY:Ljava/lang/String; = "category"

.field public static final KEY_METRIC:Ljava/lang/String; = "metric"

.field public static final KEY_SERVICE:Ljava/lang/String; = "service"

.field public static final KEY_START_ID:Ljava/lang/String; = "sid"

.field public static final KEY_STATUS:Ljava/lang/String; = "status"

.field public static final KEY_VALUE:Ljava/lang/String; = "value"

.field public static final LOG_TYPE:Ljava/lang/String; = "log_type"

.field public static final LOG_TYPE_SERVICE_MONITOR:Ljava/lang/String; = "service_monitor"

.field public static final MESSAGE:Ljava/lang/String; = "message"

.field public static final TYPE_ENSURE_MONITOR:Ljava/lang/String; = "core_exception_monitor"

.field private static final a:Ljava/lang/String; = "event_type"

.field private static final b:Ljava/lang/String; = "timestamp"

.field private static final c:Ljava/lang/String; = "class_ref"

.field private static final d:Ljava/lang/String; = "method"

.field private static final e:Ljava/lang/String; = "line_num"

.field private static final f:Ljava/lang/String; = "stack"

.field private static final g:Ljava/lang/String; = "exception_type"

.field private static final h:Ljava/lang/String; = "ensure_type"

.field private static final i:Ljava/lang/String; = "is_core"

.field private static final j:Ljava/lang/String; = "caton_monitor"

.field private static final k:Ljava/lang/String; = "lag"

.field private static final l:Ljava/lang/String; = "exception"

.field private static final m:Ljava/lang/String; = "native_exception"


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/entity/b;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/bytedance/crash/entity/d$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/entity/d;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static wrapBlock(Ljava/lang/String;)Lcom/bytedance/crash/entity/d;
    .locals 4

    new-instance v0, Lcom/bytedance/crash/entity/d;

    const-string v1, "caton_monitor"

    invoke-direct {v0, v1}, Lcom/bytedance/crash/entity/d;-><init>(Ljava/lang/String;)V

    const-string v2, "event_type"

    const-string v3, "lag"

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "log_type"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "crash_time"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "process_name"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "crash_thread_name"

    const-string v2, "main"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "stack"

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static wrapEnsure(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/bytedance/crash/entity/d;
    .locals 6

    new-instance v0, Lcom/bytedance/crash/entity/d;

    const-string v1, "core_exception_monitor"

    invoke-direct {v0, v1}, Lcom/bytedance/crash/entity/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    const-string v4, "event_type"

    const-string v5, "exception"

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "log_type"

    invoke-virtual {v0, v4, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v4, "timestamp"

    invoke-virtual {v0, v4, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v4, "crash_time"

    invoke-virtual {v0, v4, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "class_ref"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "method"

    invoke-virtual {v0, v1, v3}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "line_num"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "stack"

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "exception_type"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "ensure_type"

    invoke-virtual {v0, p0, p5}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "is_core"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "message"

    invoke-virtual {v0, p0, p2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "process_name"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "crash_thread_name"

    invoke-virtual {v0, p0, p3}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static wrapEnsure(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;
    .locals 5

    new-instance v0, Lcom/bytedance/crash/entity/d;

    invoke-direct {v0, p6}, Lcom/bytedance/crash/entity/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    const-string v3, "event_type"

    const-string v4, "exception"

    invoke-virtual {v0, v3, v4}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "log_type"

    invoke-virtual {v0, v3, p6}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p6

    const-string v3, "timestamp"

    invoke-virtual {v0, v3, p6}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p6

    const-string v3, "crash_time"

    invoke-virtual {v0, v3, p6}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p6, "class_ref"

    invoke-virtual {v0, p6, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p6, "method"

    invoke-virtual {v0, p6, v2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p6, "line_num"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p6, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "stack"

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "crash_md5"

    invoke-static {p1}, Lcom/bytedance/crash/util/h;->getMd5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "exception_type"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "ensure_type"

    invoke-virtual {v0, p0, p5}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "is_core"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "message"

    invoke-virtual {v0, p0, p2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "process_name"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "crash_thread_name"

    invoke-virtual {v0, p0, p3}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static wrapEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/d;
    .locals 2

    new-instance p5, Lcom/bytedance/crash/entity/d$1;

    const/4 v0, 0x0

    invoke-direct {p5, v0}, Lcom/bytedance/crash/entity/d$1;-><init>(Ljava/lang/String;)V

    const-string v0, "event_type"

    const-string v1, "exception"

    invoke-virtual {p5, v0, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "log_type"

    const-string v1, "service_monitor"

    invoke-virtual {p5, v0, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "timestamp"

    invoke-virtual {p5, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "crash_time"

    invoke-virtual {p5, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "process_name"

    invoke-virtual {p5, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "crash_thread_name"

    invoke-virtual {p5, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "service"

    invoke-virtual {p5, v0, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "status"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p5, p0, p1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p2, :cond_0

    const-string/jumbo p0, "value"

    invoke-virtual {p5, p0, p2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    if-eqz p3, :cond_1

    const-string p0, "category"

    invoke-virtual {p5, p0, p3}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    if-eqz p4, :cond_2

    const-string p0, "metric"

    invoke-virtual {p5, p0, p4}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "sid"

    invoke-virtual {p5, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p5
.end method

.method public static wrapNativeEnsure(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;
    .locals 7

    new-instance v0, Ljava/lang/StackTraceElement;

    const-string v1, "Native.java"

    const/4 v2, -0x1

    const-string v3, "Native"

    invoke-direct {v0, v3, v3, v1, v2}, Ljava/lang/StackTraceElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v4, 0x1

    const-string v5, "EnsureNotReachHere"

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/entity/d;->wrapEnsure(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;

    move-result-object p2

    const-string p3, "event_type"

    const-string p4, "native_exception"

    invoke-virtual {p2, p3, p4}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p3, "java_data"

    invoke-virtual {p2, p3, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/util/NativeTools;->getSoUUID(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const-string p1, "crash_lib_uuid"

    invoke-virtual {p2, p1, p0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p2
.end method


# virtual methods
.method public a()Lcom/bytedance/crash/CrashType;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "event_type"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/d;->isEvent()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v0, Lcom/bytedance/crash/CrashType;->EVENT:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_0
    const-string v2, "native_exception"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v0, Lcom/bytedance/crash/CrashType;->CUSTOM_NATIVE:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_1
    const-string v2, "exception"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v0, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    :cond_2
    :goto_0
    return-object v0
.end method

.method public isEvent()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

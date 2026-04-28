.class public Lcom/benchmark/center/BXAppLogCenter;
.super Ljava/lang/Object;
.source "BXAppLogCenter.java"


# static fields
.field public static final BYTEBENCH_COLLECTION_INIT:Ljava/lang/String; = "bytebench_collection_init_v2"

.field public static final BYTEBENCH_COLLECTION_REPORT_ALL_TASKS:Ljava/lang/String; = "bytebench_task"

.field public static final BYTEBENCH_COLLECTION_REPORT_TASK:Ljava/lang/String; = "bytebench_collection_report_task"

.field public static final BYTEBENCH_COLLRCTION_LOAD_TASK:Ljava/lang/String; = "bytebench_collection_load_task_v2"

.field public static final BYTEBENCH_INIT:Ljava/lang/String; = "bytebench_init"

.field public static final BYTEBENCH_STRATEGY_CLASS_OBTAIN:Ljava/lang/String; = "bytebench_strategy_class_obtain_v2"

.field public static final BYTEBENCH_STRATEGY_GETOPERATION_COSTTIME:Ljava/lang/String; = "bytebench_strategy_get_operation_cost_time"

.field public static final BYTEBENCH_STRATEGY_GETOPERATION_RESULT:Ljava/lang/String; = "bytebench_strategy_get_operation_result"

.field public static final BYTEBENCH_STRATEGY_INIT:Ljava/lang/String; = "bytebench_strategy_init_v2"

.field private static final TAG:Ljava/lang/String; = "ByteBench AppLogCenter"

.field private static mListener:Lcom/benchmark/tools/BTCListener$BTCAppLogListener;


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

.method public static onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "ByteBench AppLogCenter"

    if-eqz p1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": param is null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/benchmark/tools/BXLogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const-string v0, "4.8.0-moonton_2"

    if-nez p1, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_1
    :try_start_0
    const-string v1, "sdk_version"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    sget-object v0, Lcom/benchmark/center/BXAppLogCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCAppLogListener;

    if-eqz v0, :cond_2

    invoke-interface {v0, p0, p1}, Lcom/benchmark/tools/BTCListener$BTCAppLogListener;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_2

    :cond_2
    invoke-static {p0, p1}, Lcom/benchmark/BTCHServiceManager;->onEventReport(Ljava/lang/String;Lorg/json/JSONObject;)V

    :goto_2
    return-void
.end method

.method public static onEventJsonString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "ByteBench AppLogCenternot json"

    invoke-static {v1, p1}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/benchmark/center/BXAppLogCenter;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static declared-synchronized setListener(Lcom/benchmark/tools/BTCListener$BTCAppLogListener;)V
    .locals 1

    const-class v0, Lcom/benchmark/center/BXAppLogCenter;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/benchmark/center/BXAppLogCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCAppLogListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

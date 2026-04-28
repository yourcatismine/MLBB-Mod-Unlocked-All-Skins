.class public Lcom/bytedance/crash/MonitorCrash;
.super Ljava/lang/Object;
.source "MonitorCrash.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/MonitorCrash$HeaderParams;,
        Lcom/bytedance/crash/MonitorCrash$Config;
    }
.end annotation


# static fields
.field private static volatile sAppMonitorCrashInit:Z


# instance fields
.field mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

.field mCustomData:Lcom/bytedance/crash/AttachUserData;

.field mCustomLongData:Lcom/bytedance/crash/AttachUserData;

.field mParams:Lcom/bytedance/crash/MonitorCrash$HeaderParams;

.field mTagMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mTagMap:Ljava/util/HashMap;

    new-instance v0, Lcom/bytedance/crash/MonitorCrash$Config;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/MonitorCrash$Config;-><init>(Lcom/bytedance/crash/MonitorCrash;)V

    iput-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-object p2, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mAid:Ljava/lang/String;

    iget-object p2, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-wide p3, p2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    iget-object p2, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-object p5, p2, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionStr:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a(Landroid/content/Context;Lcom/bytedance/crash/MonitorCrash;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mTagMap:Ljava/util/HashMap;

    new-instance v0, Lcom/bytedance/crash/MonitorCrash$Config;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/MonitorCrash$Config;-><init>(Lcom/bytedance/crash/MonitorCrash;)V

    iput-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-object p1, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mAid:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-wide p2, p1, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionInt:J

    iget-object p1, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-object p4, p1, Lcom/bytedance/crash/MonitorCrash$Config;->mVersionStr:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iput-object p5, p1, Lcom/bytedance/crash/MonitorCrash$Config;->mPackageName:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/MonitorCrashHandler;->a(Lcom/bytedance/crash/MonitorCrash;)V

    return-void
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Lcom/bytedance/crash/MonitorCrash;
    .locals 15

    sget-boolean v0, Lcom/bytedance/crash/MonitorCrash;->sAppMonitorCrashInit:Z

    if-nez v0, :cond_1

    const-class v1, Lcom/bytedance/crash/MonitorCrash;

    monitor-enter v1

    :try_start_0
    sget-boolean v0, Lcom/bytedance/crash/MonitorCrash;->sAppMonitorCrashInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/MonitorCrash;->sAppMonitorCrashInit:Z

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/bytedance/crash/NpthCore;->init(Landroid/content/Context;ZZZZJ)V

    new-instance v0, Lcom/bytedance/crash/MonitorCrash;

    move-object v9, v0

    move-object v10, p0

    move-object/from16 v11, p1

    move-wide/from16 v12, p2

    move-object/from16 v14, p4

    invoke-direct/range {v9 .. v14}, Lcom/bytedance/crash/MonitorCrash;-><init>(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)V

    monitor-exit v1

    return-object v0

    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static initSDK(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash;
    .locals 13

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/NpthCore;->init(Landroid/content/Context;ZZZZJ)V

    new-instance v0, Lcom/bytedance/crash/MonitorCrash;

    move-object v7, v0

    move-object v8, p1

    move-wide v9, p2

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    invoke-direct/range {v7 .. v12}, Lcom/bytedance/crash/MonitorCrash;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    move-object/from16 v2, p5

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/MonitorCrash$Config;->setPackageName(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    return-object v0
.end method

.method public static initSDK(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash;
    .locals 13

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/NpthCore;->init(Landroid/content/Context;ZZZZJ)V

    new-instance v0, Lcom/bytedance/crash/MonitorCrash;

    move-object v7, v0

    move-object v8, p1

    move-wide v9, p2

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    invoke-direct/range {v7 .. v12}, Lcom/bytedance/crash/MonitorCrash;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    move-object/from16 v2, p5

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/MonitorCrash$Config;->setPackageName(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    move-object/from16 v2, p6

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/MonitorCrash$Config;->setSoList([Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    return-object v0
.end method


# virtual methods
.method public addTags(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mTagMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public config()Lcom/bytedance/crash/MonitorCrash$Config;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    return-object v0
.end method

.method public reportCustomErr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 7

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v6, "core_exception_monitor"

    move-object v0, p0

    move-object v1, p3

    move-object v2, p1

    move-object v5, p2

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Object;Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public reportEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    const/4 v2, 0x0

    move-object v0, p1

    move v1, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lcom/bytedance/crash/entity/d;->wrapEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/d;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j;->enqueue(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)V

    return-void
.end method

.method public setCustomDataCallback(Lcom/bytedance/crash/AttachUserData;)Lcom/bytedance/crash/MonitorCrash;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash;->mCustomData:Lcom/bytedance/crash/AttachUserData;

    return-object p0
.end method

.method public withOtherHeaders(Lcom/bytedance/crash/MonitorCrash$HeaderParams;)Lcom/bytedance/crash/MonitorCrash;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrash;->mParams:Lcom/bytedance/crash/MonitorCrash$HeaderParams;

    return-object p0
.end method

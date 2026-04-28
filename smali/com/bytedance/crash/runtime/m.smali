.class public Lcom/bytedance/crash/runtime/m;
.super Ljava/lang/Object;
.source "MonitorCrashInner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/m$a;
    }
.end annotation


# static fields
.field private static final a:I = 0x5

.field private static b:Lcom/bytedance/crash/MonitorCrash; = null

.field private static c:I = -0x1

.field private static d:I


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

.method private static varargs a([Lorg/json/JSONObject;)V
    .locals 12

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/d;->getCommonParams()Lcom/bytedance/crash/ICommonParams;

    move-result-object v3

    invoke-interface {v3}, Lcom/bytedance/crash/ICommonParams;->getCommonParams()Ljava/util/Map;

    move-result-object v3

    const-string v4, "aid"

    const-string v5, "4444"

    const-string v6, "update_version_code"

    const-string v7, "000000"

    const-string v8, "channel"

    const-string v9, "unknown"

    const-string v10, "app_version"

    const-string v11, "0.0.0"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/bytedance/crash/runtime/d;->getMapSelectKey(Ljava/util/Map;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/util/q;->jsonPutAll(Lorg/json/JSONObject;Ljava/util/Map;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static a()Z
    .locals 2

    sget v0, Lcom/bytedance/crash/runtime/m;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    sput v0, Lcom/bytedance/crash/runtime/m;->c:I

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getCrashInnerLimit(I)I

    move-result v0

    sput v0, Lcom/bytedance/crash/runtime/m;->c:I

    :cond_0
    sget v0, Lcom/bytedance/crash/runtime/m;->d:I

    sget v1, Lcom/bytedance/crash/runtime/m;->c:I

    if-ge v0, v1, :cond_1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/bytedance/crash/runtime/m;->d:I

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static get()Lcom/bytedance/crash/MonitorCrash;
    .locals 7

    sget-object v0, Lcom/bytedance/crash/runtime/m;->b:Lcom/bytedance/crash/MonitorCrash;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "2010"

    const-wide/32 v3, 0x1cb6206

    const-string v5, "3.1.6-rc.68-g.oversea"

    const-string v6, ""

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/MonitorCrash;->initSDK(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/runtime/m;->b:Lcom/bytedance/crash/MonitorCrash;

    invoke-virtual {v0}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v0

    const-string v1, "release"

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/MonitorCrash$Config;->setChannel(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/m;->b:Lcom/bytedance/crash/MonitorCrash;

    return-object v0
.end method

.method public static newEvent(Ljava/lang/String;)Lcom/bytedance/crash/runtime/m$a;
    .locals 1

    new-instance v0, Lcom/bytedance/crash/runtime/m$a;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/runtime/m$a;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static varargs reportCategories(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/m;->newEvent(Ljava/lang/String;)Lcom/bytedance/crash/runtime/m$a;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/m$a;->upload()V

    return-void
.end method

.method public static reportErr(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/m;->a()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/m;->get()Lcom/bytedance/crash/MonitorCrash;

    move-result-object v0

    const-string v1, "INNER"

    invoke-virtual {v0, p1, v1, p0}, Lcom/bytedance/crash/MonitorCrash;->reportCustomErr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_1
    move-object v3, p1

    const/4 p1, 0x1

    new-array p1, p1, [Lorg/json/JSONObject;

    const/4 v0, 0x0

    aput-object v3, p1, v0

    invoke-static {p1}, Lcom/bytedance/crash/runtime/m;->a([Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/m;->get()Lcom/bytedance/crash/MonitorCrash;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/MonitorCrash;->reportEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

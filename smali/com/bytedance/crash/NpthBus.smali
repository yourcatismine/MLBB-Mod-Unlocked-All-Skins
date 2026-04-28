.class public final Lcom/bytedance/crash/NpthBus;
.super Ljava/lang/Object;
.source "NpthBus.java"


# static fields
.field public static final NATIVE_UUID_SPLIT_LENGTH_3_1_4:I = 0x2

.field public static final NATIVE_UUID_SPLIT_LENGTH_3_1_7:I = 0x3

.field public static final UUID_SPLIT_LENGTH_3_1_3:I = 0x5

.field public static final UUID_SUFIX_3_1_3:Ljava/lang/String; = "G"

.field private static a:Landroid/content/Context; = null

.field private static b:Landroid/app/Application; = null

.field private static c:J = 0x0L

.field private static d:J = 0x0L

.field private static e:Ljava/lang/String; = "default"

.field private static f:Z = false

.field private static g:Lcom/bytedance/crash/runtime/d; = null

.field private static final h:Lcom/bytedance/crash/runtime/ConfigManager;

.field private static final i:Lcom/bytedance/crash/AppDataCenter;

.field private static volatile j:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final k:Lorg/json/JSONObject;

.field private static l:Lcom/bytedance/crash/runtime/r; = null

.field private static volatile m:Ljava/lang/String; = null

.field private static final n:Ljava/lang/Object;

.field private static volatile o:I = 0x0

.field private static volatile p:Ljava/lang/String; = null

.field private static q:J = 0x0L

.field private static final r:Ljava/lang/String; = "U"

.field private static s:Z = false

.field private static t:Ljava/lang/String; = null

.field public static final u:I = 0x5

.field private static v:J

.field private static w:Z

.field private static x:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/crash/runtime/ConfigManager;

    invoke-direct {v0}, Lcom/bytedance/crash/runtime/ConfigManager;-><init>()V

    sput-object v0, Lcom/bytedance/crash/NpthBus;->h:Lcom/bytedance/crash/runtime/ConfigManager;

    new-instance v0, Lcom/bytedance/crash/AppDataCenter;

    invoke-direct {v0}, Lcom/bytedance/crash/AppDataCenter;-><init>()V

    sput-object v0, Lcom/bytedance/crash/NpthBus;->i:Lcom/bytedance/crash/AppDataCenter;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/bytedance/crash/NpthBus;->k:Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/crash/NpthBus;->n:Ljava/lang/Object;

    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/bytedance/crash/NpthBus;->q:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bytedance/crash/NpthBus;->v:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/NpthBus;->s:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getParamsMap()Ljava/util/Map;

    move-result-object v0

    const-string v1, "channel"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "unknown"

    return-object v0

    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static a(ILjava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/NpthBus;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/NpthBus;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/NpthBus;->j:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/bytedance/crash/NpthBus;->j:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/NpthBus;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/NpthBus;->v:J

    return-void
.end method

.method static a(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthBus;->s:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthBus;->initGlobal(Landroid/app/Application;Landroid/content/Context;)V

    new-instance p0, Lcom/bytedance/crash/runtime/d;

    sget-object p1, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/crash/runtime/d;-><init>(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;Lcom/bytedance/crash/runtime/d;)V

    sput-object p0, Lcom/bytedance/crash/NpthBus;->g:Lcom/bytedance/crash/runtime/d;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/crash/NpthBus;->s:Z

    return-void
.end method

.method static a(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthBus;->e:Ljava/lang/String;

    return-void
.end method

.method static a(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/NpthBus;->f:Z

    return-void
.end method

.method public static b()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/NpthBus;->v:J

    return-wide v0
.end method

.method static b(ILjava/lang/String;)V
    .locals 0

    sput p0, Lcom/bytedance/crash/NpthBus;->o:I

    sput-object p1, Lcom/bytedance/crash/NpthBus;->p:Ljava/lang/String;

    return-void
.end method

.method static b(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/NpthBus;->w:Z

    return-void
.end method

.method static c(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/NpthBus;->x:Z

    return-void
.end method

.method public static c()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthBus;->w:Z

    return v0
.end method

.method public static d()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthBus;->x:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getAppStartTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/NpthBus;->c:J

    return-wide v0
.end method

.method public static getAppStartUpTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/NpthBus;->d:J

    return-wide v0
.end method

.method public static getApplication()Landroid/app/Application;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->b:Landroid/app/Application;

    return-object v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    return-object v0
.end method

.method public static getBusiness()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->e:Ljava/lang/String;

    return-object v0
.end method

.method public static getByTraceId()Ljava/lang/String;
    .locals 5

    sget-object v0, Lcom/bytedance/crash/NpthBus;->t:Ljava/lang/String;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/NpthBus;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/NpthBus;->t:Ljava/lang/String;

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/entity/e;->getTestInfoJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "bytrace_id_prefix"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/NpthBus;->t:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/NpthBus;->t:Ljava/lang/String;

    return-object v0
.end method

.method public static getCallCenter()Lcom/bytedance/crash/AppDataCenter;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->i:Lcom/bytedance/crash/AppDataCenter;

    return-object v0
.end method

.method public static getCommonParams()Lcom/bytedance/crash/runtime/d;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->g:Lcom/bytedance/crash/runtime/d;

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/h;->getDefaultParams(Landroid/content/Context;)Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/NpthBus;->g:Lcom/bytedance/crash/runtime/d;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/NpthBus;->g:Lcom/bytedance/crash/runtime/d;

    return-object v0
.end method

.method public static getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->h:Lcom/bytedance/crash/runtime/ConfigManager;

    return-object v0
.end method

.method public static getInnerSDKInfo()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->k:Lorg/json/JSONObject;

    return-object v0
.end method

.method public static getMiniAppId()I
    .locals 1

    sget v0, Lcom/bytedance/crash/NpthBus;->o:I

    return v0
.end method

.method public static getMiniAppVersion()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->p:Ljava/lang/String;

    return-object v0
.end method

.method public static getNativeUUID()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/NpthBus;->m:Ljava/lang/String;

    if-nez v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/NpthBus;->m:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->newNativeUUID()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/NpthBus;->m:Ljava/lang/String;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/NpthBus;->m:Ljava/lang/String;

    return-object v0
.end method

.method public static getSdkInfo()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/NpthBus;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static getSettingManager()Lcom/bytedance/crash/runtime/r;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/NpthBus;->l:Lcom/bytedance/crash/runtime/r;

    if-nez v0, :cond_0

    const-class v0, Lcom/bytedance/crash/NpthBus;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/bytedance/crash/runtime/r;

    sget-object v2, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/bytedance/crash/runtime/r;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/crash/NpthBus;->l:Lcom/bytedance/crash/runtime/r;

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    sget-object v0, Lcom/bytedance/crash/NpthBus;->l:Lcom/bytedance/crash/runtime/r;

    return-object v0
.end method

.method public static getUUID()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "G"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5f

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "normal_"

    if-eqz p3, :cond_0

    const-string p2, "oom_"

    goto :goto_0

    :cond_0
    move-object p2, p1

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide p2

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz p4, :cond_1

    const-string p0, "ignore_"

    goto :goto_1

    :cond_1
    move-object p0, p1

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/util/p;->mayNoSpace()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p1, "nospace_"

    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    invoke-virtual {p0}, Ljava/util/Random;->nextLong()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "G"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUpdateVersionCode()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/NpthBus;->q:J

    return-wide v0
.end method

.method public static initGlobal(Landroid/app/Application;Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/NpthBus;->b:Landroid/app/Application;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/crash/NpthBus;->c:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/crash/NpthBus;->d:J

    sput-object p1, Lcom/bytedance/crash/NpthBus;->a:Landroid/content/Context;

    sput-object p0, Lcom/bytedance/crash/NpthBus;->b:Landroid/app/Application;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/NpthBus;->m:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static isCurrentMiniAppProcess()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthBus;->f:Z

    return v0
.end method

.method public static isLocalDebug()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "local_test"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isLocalTest()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test_crash"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static newNativeUUID()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "G"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static registerSdk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthBus;->k:Lorg/json/JSONObject;

    invoke-static {v0, p0, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method public static setApplication(Landroid/app/Application;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/bytedance/crash/NpthBus;->b:Landroid/app/Application;

    :cond_0
    return-void
.end method

.method public static setUpdateVersionCode(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/NpthBus;->q:J

    return-void
.end method

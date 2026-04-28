.class public Lcom/bytedance/apm6/hub/config/d;
.super Ljava/lang/Object;
.source "FdConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/fd/config/b;


# static fields
.field private static final b:Ljava/lang/String; = "fd"

.field private static final c:Ljava/lang/String; = "fd_count_threshold"


# instance fields
.field private a:Lcom/bytedance/apm6/fd/config/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "APM-FD"

    const-string v1, "FdConfigManager:"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/d$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/d$1;-><init>(Lcom/bytedance/apm6/hub/config/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/d;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/d;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 10

    const-string p2, "performance_modules"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    const-string v0, "parseConfig:"

    const-string v1, "APM-FD"

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string p2, "fd"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string p2, "enable_upload"

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v3, 0x1

    if-ne p2, v3, :cond_4

    const/4 v9, 0x1

    goto :goto_0

    :cond_4
    const/4 v9, 0x0

    :goto_0
    const-string p2, "fd_count_threshold"

    const/16 v2, 0x320

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    int-to-long v5, p2

    const-string p2, "collect_interval"

    const-wide/16 v2, 0xa

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    const-wide/32 v7, 0xea60

    mul-long p1, p1, v7

    cmp-long v4, p1, v2

    if-gez v4, :cond_5

    const-wide/32 p1, 0x927c0

    :cond_5
    move-wide v7, p1

    new-instance p1, Lcom/bytedance/apm6/fd/config/a;

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/apm6/fd/config/a;-><init>(JJZ)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/d;->a:Lcom/bytedance/apm6/fd/config/a;

    invoke-static {}, Lcom/bytedance/apm6/fd/c;->getInstance()Lcom/bytedance/apm6/fd/c;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/apm6/fd/c;->updateConfig(Lcom/bytedance/apm6/fd/config/a;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/fd/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/d;->a:Lcom/bytedance/apm6/fd/config/a;

    return-object v0
.end method

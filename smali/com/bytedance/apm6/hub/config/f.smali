.class public Lcom/bytedance/apm6/hub/config/f;
.super Ljava/lang/Object;
.source "MemoryConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/memory/config/b;


# static fields
.field private static final a:Ljava/lang/String; = "collect_interval"

.field private static final b:Ljava/lang/String; = "reach_top_memory_rate"


# instance fields
.field private c:Lcom/bytedance/apm6/memory/config/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/f$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/f$1;-><init>(Lcom/bytedance/apm6/hub/config/f;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/f;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/f;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 10

    const-string p2, "performance_modules"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p2, "memory"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance p2, Lcom/bytedance/apm6/memory/config/a;

    const-string v0, "collect_interval"

    const-wide/16 v1, 0x78

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-string v0, "reach_top_memory_rate"

    const-wide v3, 0x3fe999999999999aL    # 0.8

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v0, "enable_upload"

    const/4 v7, 0x0

    invoke-virtual {p1, v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_2

    const/4 v9, 0x1

    goto :goto_0

    :cond_2
    const/4 v9, 0x0

    :goto_0
    const-string v0, "close_memory_collect"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v8, :cond_3

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    move-object v0, p2

    move v7, v9

    invoke-direct/range {v0 .. v8}, Lcom/bytedance/apm6/memory/config/a;-><init>(JDZZZZ)V

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/f;->c:Lcom/bytedance/apm6/memory/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "parsed MemoryConfig="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/f;->c:Lcom/bytedance/apm6/memory/config/a;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "APM-Config"

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/f;->getConfig()Lcom/bytedance/apm6/memory/config/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/memory/c;->updateConfig(Lcom/bytedance/apm6/memory/config/a;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/memory/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/f;->c:Lcom/bytedance/apm6/memory/config/a;

    return-object v0
.end method

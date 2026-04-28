.class public Lcom/bytedance/apm6/hub/config/a;
.super Ljava/lang/Object;
.source "CommonEventConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/commonevent/config/b;


# static fields
.field private static final a:Ljava/lang/String; = "allow_service_name"


# instance fields
.field private volatile b:Lcom/bytedance/apm6/commonevent/config/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/a$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/a$1;-><init>(Lcom/bytedance/apm6/hub/config/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/a;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/a;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 6

    const-string p2, "custom_event_settings"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string p2, "allow_service_name"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    const-string v1, "allow_log_type"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    invoke-virtual {p2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance v1, Lcom/bytedance/apm6/commonevent/config/a;

    invoke-direct {v1, v0, p2}, Lcom/bytedance/apm6/commonevent/config/a;-><init>(Ljava/util/Set;Ljava/util/Set;)V

    iput-object v1, p0, Lcom/bytedance/apm6/hub/config/a;->b:Lcom/bytedance/apm6/commonevent/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "received customEventSettings="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "APM-Config"

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "parsed CommonEventConfig="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/a;->b:Lcom/bytedance/apm6/commonevent/config/a;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/a;->getConfig()Lcom/bytedance/apm6/commonevent/config/a;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm6/commonevent/b;->updateConfig(Lcom/bytedance/apm6/commonevent/config/a;)V

    :cond_4
    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/commonevent/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/a;->b:Lcom/bytedance/apm6/commonevent/config/a;

    return-object v0
.end method

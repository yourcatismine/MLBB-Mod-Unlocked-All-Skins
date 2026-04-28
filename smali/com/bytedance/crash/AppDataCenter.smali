.class public Lcom/bytedance/crash/AppDataCenter;
.super Lcom/bytedance/crash/util/t;
.source "AppDataCenter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/crash/util/t<",
        "Lcom/bytedance/crash/CrashType;",
        "Lcom/bytedance/crash/AttachUserData;",
        ">;"
    }
.end annotation


# instance fields
.field private final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/bytedance/crash/ICrashFilter;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/crash/util/t;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/AppDataCenter;->a:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method a(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x7

    new-array p2, p2, [Lcom/bytedance/crash/CrashType;

    const/4 v0, 0x0

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x1

    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x2

    sget-object v1, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x3

    sget-object v1, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x4

    sget-object v1, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x5

    sget-object v1, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    const/4 v0, 0x6

    sget-object v1, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    aput-object v1, p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/AppDataCenter;->addMulti(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p2, p1}, Lcom/bytedance/crash/AppDataCenter;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method a(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/AttachUserData;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0, p2}, Lcom/bytedance/crash/AppDataCenter;->removeAll(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/AppDataCenter;->removeInList(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method a(Lcom/bytedance/crash/ICrashFilter;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/AppDataCenter;->b:Lcom/bytedance/crash/ICrashFilter;

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/AppDataCenter;->a:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/AppDataCenter;->a:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-void
.end method

.method a(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/AppDataCenter;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "tv_plugin_version"

    const-string v1, "plugin_version"

    const-string v2, "filters"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/d;->getParamsMap()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/bytedance/crash/util/q;->getStringFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v5, ""

    if-ne v4, v5, :cond_2

    :cond_1
    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v2, v1, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method public getAttachUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/CrashType;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/AttachUserData;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/AppDataCenter;->getList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getCrashFilter()Lcom/bytedance/crash/ICrashFilter;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/AppDataCenter;->b:Lcom/bytedance/crash/ICrashFilter;

    return-object v0
.end method

.method public getTagMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/AppDataCenter;->a:Ljava/util/Map;

    return-object v0
.end method

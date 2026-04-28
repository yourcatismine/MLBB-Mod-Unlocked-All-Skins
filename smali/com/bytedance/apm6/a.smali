.class public Lcom/bytedance/apm6/a;
.super Ljava/lang/Object;
.source "Apm6.java"


# static fields
.field private static a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/services/slardar/config/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dispatchSlardarResponse(Lorg/json/JSONObject;)V
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/slardar/config/b;

    invoke-interface {v1, p0}, Lcom/bytedance/services/slardar/config/b;->onResponse(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/a$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/bytedance/apm6/hub/a;->init(Lcom/bytedance/apm6/hub/b;)V

    return-void
.end method

.method public static registerResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    :cond_1
    sget-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public static unregisterResponseConfigListener(Lcom/bytedance/services/slardar/config/b;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/a;->a:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

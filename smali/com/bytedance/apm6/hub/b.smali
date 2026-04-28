.class public abstract Lcom/bytedance/apm6/hub/b;
.super Ljava/lang/Object;
.source "ApmAdapter.java"

# interfaces
.implements Lcom/bytedance/apm6/foundation/context/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract a()Lcom/bytedance/services/apm/api/IHttpService;
.end method

.method protected abstract b()Lcom/bytedance/services/apm/api/e;
.end method

.method protected abstract c()Lcom/bytedance/apm6/service/encrypt/a;
.end method

.method protected d()Lcom/bytedance/apm6/consumer/slardar/h;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected e()Lcom/bytedance/apm6/memory/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/hub/config/f;

    invoke-direct {v0}, Lcom/bytedance/apm6/hub/config/f;-><init>()V

    return-object v0
.end method

.method protected f()Lcom/bytedance/apm6/memory/b;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected g()Lcom/bytedance/apm6/service/device/a;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDynamicHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getParamsExtras()Ljava/util/Map;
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

    const/4 v0, 0x0

    return-object v0
.end method

.method public getStableHeaderExtras()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected h()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected i()Lcom/bytedance/apm6/consumer/slardar/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/hub/config/g;

    invoke-direct {v0}, Lcom/bytedance/apm6/hub/config/g;-><init>()V

    return-object v0
.end method

.method protected j()Lcom/bytedance/apm6/commonevent/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/hub/config/a;

    invoke-direct {v0}, Lcom/bytedance/apm6/hub/config/a;-><init>()V

    return-object v0
.end method

.method protected k()Lcom/bytedance/apm6/hub/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/hub/config/b;

    invoke-direct {v0}, Lcom/bytedance/apm6/hub/config/b;-><init>()V

    return-object v0
.end method

.method protected l()Lcom/bytedance/apm6/hub/config/e;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/hub/config/e;

    invoke-direct {v0}, Lcom/bytedance/apm6/hub/config/e;-><init>()V

    return-object v0
.end method

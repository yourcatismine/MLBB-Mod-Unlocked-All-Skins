.class final Lcom/bytedance/framwork/core/monitor/b$1;
.super Ljava/lang/Object;
.source "MonitorCommon.java"

# interfaces
.implements Lcom/bytedance/apm/core/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/monitor/b;->init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/monitor/b$a;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/monitor/b$a;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/monitor/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/monitor/b$1;->a:Lcom/bytedance/framwork/core/monitor/b$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommonParams()Ljava/util/Map;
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

    iget-object v0, p0, Lcom/bytedance/framwork/core/monitor/b$1;->a:Lcom/bytedance/framwork/core/monitor/b$a;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/framwork/core/monitor/b$a;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/monitor/b$1;->a:Lcom/bytedance/framwork/core/monitor/b$a;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/framwork/core/monitor/b$a;->getSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUid()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/monitor/b$1;->a:Lcom/bytedance/framwork/core/monitor/b$a;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/framwork/core/monitor/b$a;->getUid()J

    move-result-wide v0

    return-wide v0
.end method

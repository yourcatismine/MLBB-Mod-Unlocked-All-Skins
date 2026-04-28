.class public Lcom/bytedance/apm/impl/MonitorLogManagerImpl;
.super Ljava/lang/Object;
.source "MonitorLogManagerImpl.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IMonitorLogManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deleteLegacyLogByIds(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getLegacyLog(JJLjava/lang/String;Lcom/bytedance/services/apm/api/i;)V
    .locals 0

    return-void
.end method

.method public getRecentUiActionRecords()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/data/ui/a;->getInstance()Lcom/bytedance/apm/data/ui/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/ui/a;->getRecords()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

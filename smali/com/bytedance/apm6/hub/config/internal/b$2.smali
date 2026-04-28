.class Lcom/bytedance/apm6/hub/config/internal/b$2;
.super Ljava/lang/Object;
.source "ConfigManager.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/config/internal/b;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/hub/config/internal/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/config/internal/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReady()V
    .locals 0

    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 3

    const-string v0, "onRefresh:"

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "APM-Config"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lcom/bytedance/apm6/hub/config/internal/b;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    return-void

    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    new-instance v1, Lcom/bytedance/apm6/hub/config/internal/b$2$1;

    invoke-direct {v1, p0, v0, p2}, Lcom/bytedance/apm6/hub/config/internal/b$2$1;-><init>(Lcom/bytedance/apm6/hub/config/internal/b$2;Lorg/json/JSONObject;Z)V

    invoke-static {p1, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lcom/bytedance/apm6/hub/config/internal/b;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {p2}, Lcom/bytedance/apm6/hub/config/internal/b;->d(Lcom/bytedance/apm6/hub/config/internal/b;)Lcom/bytedance/apm6/util/timetask/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

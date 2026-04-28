.class Lcom/bytedance/apm6/hub/config/internal/b$2$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "ConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/config/internal/b$2;->onRefresh(Lorg/json/JSONObject;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Z

.field final synthetic c:Lcom/bytedance/apm6/hub/config/internal/b$2;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/config/internal/b$2;Lorg/json/JSONObject;Z)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->c:Lcom/bytedance/apm6/hub/config/internal/b$2;

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->a:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->b:Z

    invoke-direct {p0}, Lcom/bytedance/apm6/util/timetask/a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "APM-Config"

    const-string v1, "updateCurrentConfig:"

    :try_start_0
    sget-object v2, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v2}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->c:Lcom/bytedance/apm6/hub/config/internal/b$2;

    iget-object v3, v3, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {v3}, Lcom/bytedance/apm6/hub/config/internal/b;->d(Lcom/bytedance/apm6/hub/config/internal/b;)Lcom/bytedance/apm6/util/timetask/a;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->c:Lcom/bytedance/apm6/hub/config/internal/b$2;

    iget-object v2, v2, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lcom/bytedance/apm6/hub/config/internal/b;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;

    iget-object v2, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->c:Lcom/bytedance/apm6/hub/config/internal/b$2;

    iget-object v2, v2, Lcom/bytedance/apm6/hub/config/internal/b$2;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    iget-object v3, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->a:Lorg/json/JSONObject;

    iget-boolean v4, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->b:Z

    invoke-static {v2, v3, v4}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lcom/bytedance/apm6/hub/config/internal/b;Lorg/json/JSONObject;Z)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/hub/config/internal/b$2$1;->a:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "onConfigChanged"

    invoke-static {v0, v2, v1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

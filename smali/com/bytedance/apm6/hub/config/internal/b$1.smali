.class Lcom/bytedance/apm6/hub/config/internal/b$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "ConfigManager.java"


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
.method constructor <init>(Lcom/bytedance/apm6/hub/config/internal/b;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b$1;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "APM-Config"

    if-eqz v0, :cond_0

    const-string v0, "DeviceId not ready. try again later."

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b$1;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lcom/bytedance/apm6/hub/config/internal/b;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "DeviceId ready. initConfig with device_id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b$1;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->b(Lcom/bytedance/apm6/hub/config/internal/b;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "config is ready"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/hub/config/internal/b$1;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-static {v1}, Lcom/bytedance/apm6/hub/config/internal/b;->c(Lcom/bytedance/apm6/hub/config/internal/b;)Lcom/bytedance/apm6/util/timetask/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.class final Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$1;
.super Ljava/lang/Object;
.source "SDKPerfsight.java"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getParamsBeforeUpload()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public upload(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z
    .locals 2

    const/4 p1, 0x1

    if-nez p2, :cond_0

    return p1

    :cond_0
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$000()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IMonitor, upload, data:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKPerfsight"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnUpload"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1, p2}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->access$200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method

.class Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;
.super Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;
.source "GNASDKUnity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->Init(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TestGameSdkAdpater"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;


# direct methods
.method public constructor <init>(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-direct {p0, p2}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$2(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$3(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$4(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClsReportHosts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getClsSettingHosts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$0(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTNCHostFirst()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$7(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTNCHostSecond()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$8(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTNCHostThird()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$9(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$1(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersionCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$5(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v0}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$6(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public sendAppMonitorEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "GNASDKUnity"

    :try_start_0
    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "logType"

    invoke-virtual {v2, v3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "logContent"

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "sendAppMonitorEvent, jsonObject, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string/jumbo v1, "{}"

    :cond_0
    iget-object v2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$10(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {v2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$10(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$11()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1TestGameSdkAdpater;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    invoke-static {p2}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$10(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$12(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_1
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sendAppMonitorEvent, logContent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", logType"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", mLogReportGameObjectMethodName is null or empty"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_3
    return-void

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "sendAppMonitorEvent, Exception: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

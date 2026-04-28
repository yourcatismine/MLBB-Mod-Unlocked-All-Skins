.class Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;
.super Ljava/lang/Object;
.source "GNASDKUnity.java"

# interfaces
.implements Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->StartNetDiagnosis(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

.field private final synthetic val$gameObjectMethodName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;->this$0:Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;->val$gameObjectMethodName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiagnosisComplete(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v0

    const-string v1, "GNASDKUnity"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "StartNetDiagnosis, onDiagnosisComplete, report: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "report"

    invoke-virtual {v0, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "StartNetDiagnosis JsonObjectToString Exception: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, ""

    :goto_0
    invoke-static {}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$11()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity$1;->val$gameObjectMethodName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/muf/sdk/gsdk/gnasdk/unity/GNASDKUnity;->access$12(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

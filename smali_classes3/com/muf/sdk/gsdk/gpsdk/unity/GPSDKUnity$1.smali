.class Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;
.super Ljava/lang/Object;
.source "GPSDKUnity.java"

# interfaces
.implements Lcom/bytedance/gameprotect/IEmulatorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->isEmulator(Ljava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

.field private final synthetic val$gameObjectMethodName:Ljava/lang/String;

.field private final synthetic val$gameObjectName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->this$0:Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;

    iput-object p2, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectName:Ljava/lang/String;

    iput-object p3, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectMethodName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnFailure(Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "resultFunc"

    const-string v2, "onFailure"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "msg"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectMethodName:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->access$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public OnSuccess(ZLjava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "resultFunc"

    const-string v2, "onSuccess"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "emulator"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "brand"

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectName:Ljava/lang/String;

    iget-object p2, p0, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity$1;->val$gameObjectMethodName:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/gsdk/gpsdk/unity/GPSDKUnity;->access$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

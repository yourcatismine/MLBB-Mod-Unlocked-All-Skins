.class public Lcom/bytedance/apm/data/type/g;
.super Ljava/lang/Object;
.source "UIActionData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field public action:Ljava/lang/String;

.field public context:Lorg/json/JSONObject;

.field public extraJson:Lorg/json/JSONObject;

.field public page:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/g;->action:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/data/type/g;->page:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/data/type/g;->context:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "ui_action"

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "ui_action"

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 0

    const-string p1, "ui"

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    const-string v1, "log_type"

    const-string v2, "ui_action"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    const-string v1, "action"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/g;->action:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    const-string v1, "page"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/g;->page:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;

    const-string v1, "context"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/g;->context:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/g;->extraJson:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

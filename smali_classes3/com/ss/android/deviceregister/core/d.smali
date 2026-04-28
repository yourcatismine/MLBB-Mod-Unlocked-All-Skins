.class public Lcom/ss/android/deviceregister/core/d;
.super Lcom/ss/android/deviceregister/core/e;
.source "RealRegisterServiceController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ss/android/deviceregister/core/e;-><init>(Landroid/content/Context;Z)V

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/d;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/ss/android/deviceregister/core/cache/a;->getOpenUdid(Z)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/d;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v1}, Lcom/ss/android/deviceregister/core/cache/a;->getClientUDID()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "old_id"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "new_id"

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/d;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "openudid"

    invoke-virtual {v2, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string p1, "clientudid"

    invoke-virtual {v2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "did_change"

    invoke-virtual {p0, p1, v2}, Lcom/ss/android/deviceregister/core/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.class Lcom/muf/sdk/SDKVK$3;
.super Ljava/lang/Object;
.source "SDKVK.java"

# interfaces
.implements Lcom/vk/api/sdk/VKApiCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/SDKVK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/vk/api/sdk/VKApiCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/SDKVK;


# direct methods
.method constructor <init>(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fail(Ljava/lang/Exception;)V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLoginRequestListener, onError, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKVK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$10(Lcom/muf/sdk/SDKVK;Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$9(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/muf/sdk/SDKVK$3;->success(Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 7

    const-string v0, "id"

    const-string v1, "SDKVK"

    :try_start_0
    const-string v2, "getUserInformation,333333333"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mLoginRequestListener, onComplete, vkResponse: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v2, ""

    iget-object v3, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v3}, Lcom/muf/sdk/SDKVK;->access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v3}, Lcom/muf/sdk/SDKVK;->access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v3

    invoke-virtual {v3}, Lcom/vk/api/sdk/auth/VKAccessToken;->getAccessToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v2, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v2}, Lcom/muf/sdk/SDKVK;->access$7(Lcom/muf/sdk/SDKVK;)Lcom/vk/api/sdk/auth/VKAccessToken;

    move-result-object v2

    invoke-virtual {v2}, Lcom/vk/api/sdk/auth/VKAccessToken;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "response"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "first_name"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "last_name"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "photo_big"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v5, "photo_max"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v5, "photo_medium"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_3
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v5, "photo"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_4
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v5, "photo_max_orig"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_5
    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object p1

    const-string/jumbo v6, "token"

    invoke-virtual {p1, v6, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object p1

    invoke-virtual {p1, v0, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object p1

    const-string v0, "email"

    invoke-virtual {p1, v0, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$3(Lcom/muf/sdk/SDKVK;)Ljava/util/Hashtable;

    move-result-object p1

    const-string v0, "photoURL"

    invoke-virtual {p1, v0, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/muf/sdk/SDKVK;->access$6(Lcom/muf/sdk/SDKVK;Z)V

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {p1}, Lcom/muf/sdk/SDKVK;->access$8(Lcom/muf/sdk/SDKVK;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0}, Lcom/muf/sdk/SDKVK;->access$0(Lcom/muf/sdk/SDKVK;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mLoginRequestListener, onComplete, error: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    iget-object v0, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$9(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/muf/sdk/SDKVK$3;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p1}, Lcom/muf/sdk/SDKVK;->logout()V

    :goto_0
    return-void
.end method

.class Lcom/moba/unityplugin/ShareFacebook$3;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/ShareFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 21

    move-object/from16 v1, p0

    const-string v0, "picture"

    const-string v2, "locale"

    const-string v3, "ShareFacebook"

    const-string v4, "link"

    const-string v5, "email"

    const-string v6, "getUserInformation, onCompleted, picture, error: "

    const-string v7, "getUserInformation, onCompleted, data: "

    const-string v8, "getUserInformation, onCompleted, response: "

    iget-object v9, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    const/4 v10, 0x0

    invoke-static {v9, v10}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fputmIsGettingUserInformation(Lcom/moba/unityplugin/ShareFacebook;Z)V

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v9

    if-eqz v9, :cond_0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/facebook/GraphResponse;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/GraphResponse;->getJSONObject()Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v10, "id"

    const-string v11, "name"

    const-string v12, ""

    if-eqz v9, :cond_1

    :try_start_1
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    :cond_1
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    :cond_2
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    :cond_3
    move-object v9, v12

    :goto_0
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    :cond_4
    move-object v13, v12

    :goto_1
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_2

    :cond_5
    move-object v14, v12

    :goto_2
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_3

    :cond_6
    move-object v15, v12

    :goto_3
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_7
    move-object v2, v12

    :goto_4
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v16

    if-eqz v16, :cond_8

    invoke-virtual/range {v16 .. v16}, Lcom/facebook/AccessToken;->getToken()Ljava/lang/String;

    move-result-object v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v18, v3

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {v16 .. v16}, Lcom/facebook/AccessToken;->getDataAccessExpirationTime()Ljava/util/Date;

    move-result-object v16

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-virtual/range {v16 .. v16}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object v3, v12

    move-object/from16 v12, v17

    goto :goto_5

    :cond_8
    move-object/from16 v18, v3

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object v3, v12

    :goto_5
    iget-object v6, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v6}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v6

    invoke-virtual {v6, v11, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v6, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v6}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v6

    invoke-virtual {v6, v5, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v5}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v10, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v5}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v4, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v4}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v4

    const-string v5, "local"

    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v2

    const-string/jumbo v4, "token"

    invoke-virtual {v2, v4, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v2

    const-string/jumbo v4, "tokenExpirationTime"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_9

    :try_start_3
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "data"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v2, "url"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v2

    const-string v3, "avatar"

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    :try_start_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_9

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v19

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_9
    :goto_6
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v20

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-static {v2}, Lcom/moba/unityplugin/ShareFacebook;->-$$Nest$fgetmDictinaryData(Lcom/moba/unityplugin/ShareFacebook;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    :cond_a
    iget-object v0, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {v0}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginSuccess()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object/from16 v18, v3

    :goto_7
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getUserInformation, onCompleted, error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v18

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iget-object v2, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/moba/unityplugin/ShareFacebook;->sendLoginFailed(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/moba/unityplugin/ShareFacebook$3;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-virtual {v0}, Lcom/moba/unityplugin/ShareFacebook;->logout()V

    :goto_8
    return-void
.end method

.class Lcom/muf/sdk/SDKVK$5;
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
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/SDKVK;


# direct methods
.method constructor <init>(Lcom/muf/sdk/SDKVK;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/SDKVK$5;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fail(Ljava/lang/Exception;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$5;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$14(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic success(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/muf/sdk/SDKVK$5;->success(Lorg/json/JSONObject;)V

    return-void
.end method

.method public success(Lorg/json/JSONObject;)V
    .locals 1

    :try_start_0
    const-string/jumbo v0, "response"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$5;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$13(Lcom/muf/sdk/SDKVK;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/muf/sdk/SDKVK$5;->this$0:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/muf/sdk/SDKVK;->access$14(Lcom/muf/sdk/SDKVK;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.class public Lcom/muf/sdk/VKUserCommand;
.super Lcom/vk/api/sdk/internal/ApiCommand;
.source "VKUserCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/VKUserCommand$ResponseApiParser;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/vk/api/sdk/internal/ApiCommand<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/vk/api/sdk/internal/ApiCommand;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/muf/sdk/VKUserCommand;->onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/vk/api/sdk/VKMethodCall$Builder;

    invoke-direct {v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;-><init>()V

    const-string/jumbo v2, "users.get"

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->method(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    const-string v2, "fields"

    const-string v3, "id,first_name,last_name,photo_big,photo_max,photo_medium,photo,photo_max_orig"

    invoke-virtual {v1, v2, v3}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    const-string v2, "5.131"

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->version(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->build()Lcom/vk/api/sdk/VKMethodCall;

    move-result-object v1

    new-instance v2, Lcom/muf/sdk/VKUserCommand$ResponseApiParser;

    invoke-direct {v2, p0, v0}, Lcom/muf/sdk/VKUserCommand$ResponseApiParser;-><init>(Lcom/muf/sdk/VKUserCommand;Lcom/muf/sdk/VKUserCommand$ResponseApiParser;)V

    invoke-virtual {p1, v1, v2}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onExecute, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SDKVK"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

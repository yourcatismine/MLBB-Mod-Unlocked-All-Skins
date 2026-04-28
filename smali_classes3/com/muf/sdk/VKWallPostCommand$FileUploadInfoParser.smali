.class Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;
.super Ljava/lang/Object;
.source "VKWallPostCommand.java"

# interfaces
.implements Lcom/vk/api/sdk/VKApiResponseParser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/VKWallPostCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileUploadInfoParser"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/vk/api/sdk/VKApiResponseParser<",
        "Lcom/muf/sdk/VKFileUploadInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/VKWallPostCommand;


# direct methods
.method private constructor <init>(Lcom/muf/sdk/VKWallPostCommand;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;->this$0:Lcom/muf/sdk/VKWallPostCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;)V

    return-void
.end method


# virtual methods
.method public parse(Ljava/lang/String;)Lcom/muf/sdk/VKFileUploadInfo;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "server"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "photo"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "hash"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/muf/sdk/VKFileUploadInfo;

    invoke-direct {v2, p1, v1, v0}, Lcom/muf/sdk/VKFileUploadInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FileUploadInfoParser, Exception:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VKWallPostCommand"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic parse(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;->parse(Ljava/lang/String;)Lcom/muf/sdk/VKFileUploadInfo;

    move-result-object p1

    return-object p1
.end method

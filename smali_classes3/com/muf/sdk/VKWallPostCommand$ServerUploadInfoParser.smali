.class Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;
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
    name = "ServerUploadInfoParser"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/vk/api/sdk/VKApiResponseParser<",
        "Lcom/muf/sdk/VKServerUploadInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/VKWallPostCommand;


# direct methods
.method private constructor <init>(Lcom/muf/sdk/VKWallPostCommand;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;->this$0:Lcom/muf/sdk/VKWallPostCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;)V

    return-void
.end method


# virtual methods
.method public parse(Ljava/lang/String;)Lcom/muf/sdk/VKServerUploadInfo;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "response"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string/jumbo v0, "upload_url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "album_id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string/jumbo v2, "user_id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    new-instance v2, Lcom/muf/sdk/VKServerUploadInfo;

    invoke-direct {v2, v0, v1, p1}, Lcom/muf/sdk/VKServerUploadInfo;-><init>(Ljava/lang/String;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ServerUploadInfoParser, Exception:"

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

    invoke-virtual {p0, p1}, Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;->parse(Ljava/lang/String;)Lcom/muf/sdk/VKServerUploadInfo;

    move-result-object p1

    return-object p1
.end method

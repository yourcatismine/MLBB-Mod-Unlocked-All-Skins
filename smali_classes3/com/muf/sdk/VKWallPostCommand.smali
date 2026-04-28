.class public Lcom/muf/sdk/VKWallPostCommand;
.super Lcom/vk/api/sdk/internal/ApiCommand;
.source "VKWallPostCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;,
        Lcom/muf/sdk/VKWallPostCommand$ResponseApiParser;,
        Lcom/muf/sdk/VKWallPostCommand$SaveInfoParser;,
        Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/vk/api/sdk/internal/ApiCommand<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field private static RETRY_COUNT:I = 0x3


# instance fields
.field private _friendsOnly:Z

.field private _fromGroup:Z

.field private _link:Ljava/lang/String;

.field private _message:Ljava/lang/String;

.field private _ownerId:I

.field private _photos:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;IZZ)V
    .locals 0

    invoke-direct {p0}, Lcom/vk/api/sdk/internal/ApiCommand;-><init>()V

    iput-object p1, p0, Lcom/muf/sdk/VKWallPostCommand;->_message:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/muf/sdk/VKWallPostCommand;->_friendsOnly:Z

    iput-boolean p6, p0, Lcom/muf/sdk/VKWallPostCommand;->_fromGroup:Z

    iput-object p2, p0, Lcom/muf/sdk/VKWallPostCommand;->_photos:Landroid/net/Uri;

    iput p4, p0, Lcom/muf/sdk/VKWallPostCommand;->_ownerId:I

    iput-object p3, p0, Lcom/muf/sdk/VKWallPostCommand;->_link:Ljava/lang/String;

    return-void
.end method

.method private getServerUploadInfo(Lcom/vk/api/sdk/VKApiManager;)Lcom/muf/sdk/VKServerUploadInfo;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/vk/api/sdk/VKMethodCall$Builder;

    invoke-direct {v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;-><init>()V

    const-string v2, "photos.getWallUploadServer"

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->method(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    const-string v2, "5.131"

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->version(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->build()Lcom/vk/api/sdk/VKMethodCall;

    move-result-object v1

    new-instance v2, Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;

    invoke-direct {v2, p0, v0}, Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$ServerUploadInfoParser;)V

    invoke-virtual {p1, v1, v2}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/muf/sdk/VKServerUploadInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getServerUploadInfo, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "VKWallPostCommand"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private uploadPhoto(Landroid/net/Uri;Lcom/muf/sdk/VKServerUploadInfo;Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/String;
    .locals 5

    const-string v0, "photo"

    const-string v1, "VKWallPostCommand"

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lcom/vk/api/sdk/VKHttpPostCall$Builder;

    invoke-direct {v3}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;-><init>()V

    iget-object p2, p2, Lcom/muf/sdk/VKServerUploadInfo;->_uploadUrl:Ljava/lang/String;

    invoke-virtual {v3, p2}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;->url(Ljava/lang/String;)Lcom/vk/api/sdk/VKHttpPostCall$Builder;

    move-result-object p2

    invoke-virtual {p2, v0, p1}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;->args(Ljava/lang/String;Landroid/net/Uri;)Lcom/vk/api/sdk/VKHttpPostCall$Builder;

    move-result-object p1

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    invoke-virtual {p2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;->timeout(J)Lcom/vk/api/sdk/VKHttpPostCall$Builder;

    move-result-object p1

    sget p2, Lcom/muf/sdk/VKWallPostCommand;->RETRY_COUNT:I

    invoke-virtual {p1, p2}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;->retryCount(I)Lcom/vk/api/sdk/VKHttpPostCall$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall$Builder;->build()Lcom/vk/api/sdk/VKHttpPostCall;

    move-result-object p1

    new-instance p2, Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;

    invoke-direct {p2, p0, v2}, Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$FileUploadInfoParser;)V

    invoke-virtual {p3, p1, v2, p2}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/muf/sdk/VKFileUploadInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "uploadPhoto1, Exception:"

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v2

    :goto_0
    :try_start_1
    new-instance p2, Lcom/vk/api/sdk/VKMethodCall$Builder;

    invoke-direct {p2}, Lcom/vk/api/sdk/VKMethodCall$Builder;-><init>()V

    const-string v3, "photos.saveWallPhoto"

    invoke-virtual {p2, v3}, Lcom/vk/api/sdk/VKMethodCall$Builder;->method(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object p2

    const-string/jumbo v3, "server"

    iget-object v4, p1, Lcom/muf/sdk/VKFileUploadInfo;->_server:Ljava/lang/String;

    invoke-virtual {p2, v3, v4}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object p2

    iget-object v3, p1, Lcom/muf/sdk/VKFileUploadInfo;->_photo:Ljava/lang/String;

    invoke-virtual {p2, v0, v3}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object p2

    const-string v0, "hash"

    iget-object p1, p1, Lcom/muf/sdk/VKFileUploadInfo;->_hash:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object p1

    const-string p2, "5.131"

    invoke-virtual {p1, p2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->version(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->build()Lcom/vk/api/sdk/VKMethodCall;

    move-result-object p1

    new-instance p2, Lcom/muf/sdk/VKWallPostCommand$SaveInfoParser;

    invoke-direct {p2, p0, v2}, Lcom/muf/sdk/VKWallPostCommand$SaveInfoParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$SaveInfoParser;)V

    invoke-virtual {p3, p1, p2}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/muf/sdk/VKSaveInfo;

    invoke-virtual {p1}, Lcom/muf/sdk/VKSaveInfo;->getAttachment()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "uploadPhoto2, Exception:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method


# virtual methods
.method protected onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/Integer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    new-instance v0, Lcom/vk/api/sdk/VKMethodCall$Builder;

    invoke-direct {v0}, Lcom/vk/api/sdk/VKMethodCall$Builder;-><init>()V

    const-string/jumbo v1, "wall.post"

    invoke-virtual {v0, v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->method(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/muf/sdk/VKWallPostCommand;->_friendsOnly:Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "friends_only"

    invoke-virtual {v1, v3, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/Object;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/muf/sdk/VKWallPostCommand;->_fromGroup:Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "from_group"

    invoke-virtual {v1, v3, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/Object;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    const-string v2, "5.131"

    invoke-virtual {v1, v2}, Lcom/vk/api/sdk/VKMethodCall$Builder;->version(Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    move-result-object v1

    const-string v2, "message"

    iget-object v3, p0, Lcom/muf/sdk/VKWallPostCommand;->_message:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    iget v1, p0, Lcom/muf/sdk/VKWallPostCommand;->_ownerId:I

    if-eqz v1, :cond_0

    const-string v2, "owner_id"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/Object;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    :cond_0
    iget-object v1, p0, Lcom/muf/sdk/VKWallPostCommand;->_photos:Landroid/net/Uri;

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lcom/muf/sdk/VKWallPostCommand;->getServerUploadInfo(Lcom/vk/api/sdk/VKApiManager;)Lcom/muf/sdk/VKServerUploadInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/muf/sdk/VKWallPostCommand;->_photos:Landroid/net/Uri;

    invoke-direct {p0, v2, v1, p1}, Lcom/muf/sdk/VKWallPostCommand;->uploadPhoto(Landroid/net/Uri;Lcom/muf/sdk/VKServerUploadInfo;Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/muf/sdk/VKWallPostCommand;->_link:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ","

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/muf/sdk/VKWallPostCommand;->_link:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1
    const-string v2, "attachments"

    invoke-virtual {v0, v2, v1}, Lcom/vk/api/sdk/VKMethodCall$Builder;->args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/VKMethodCall$Builder;

    :cond_2
    invoke-virtual {v0}, Lcom/vk/api/sdk/VKMethodCall$Builder;->build()Lcom/vk/api/sdk/VKMethodCall;

    move-result-object v0

    new-instance v1, Lcom/muf/sdk/VKWallPostCommand$ResponseApiParser;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/muf/sdk/VKWallPostCommand$ResponseApiParser;-><init>(Lcom/muf/sdk/VKWallPostCommand;Lcom/muf/sdk/VKWallPostCommand$ResponseApiParser;)V

    invoke-virtual {p1, v0, v1}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    return-object p1
.end method

.method protected bridge synthetic onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/muf/sdk/VKWallPostCommand;->onExecute(Lcom/vk/api/sdk/VKApiManager;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

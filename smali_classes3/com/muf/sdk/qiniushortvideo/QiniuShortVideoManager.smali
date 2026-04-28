.class public final Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;
.super Ljava/lang/Object;
.source "QiniuShortVideoManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "QiniuShortVideoManager"

.field private static mDebug:Z = true

.field private static mGameObjectName:Ljava/lang/String; = ""

.field private static mScreenRecordStateListener:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BitmapcreateImage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private static ConvertJson(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ConvertJson, Map, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "QiniuShortVideoManager"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object p0, v0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p0

    :goto_1
    return-object v0
.end method

.method private static ConvertJsonObject(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ConvertJson, Map, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "QiniuShortVideoManager"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-object p0, v0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p0

    :goto_1
    return-object v0
.end method

.method public static DeleteVideo(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeleteVideo, filePath: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "QiniuShortVideoManager"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "msg"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    const-string v1, "onDeleteSuccess"

    invoke-static {p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->ConvertJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static GenerateCompositionVideoWithTimeArray(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GenerateCompositionVideoWithTimeArray, filePath: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", times: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", outputFilePath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "parametersJson: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QiniuShortVideoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v1

    new-instance v6, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$3;

    invoke-direct {v6, p2}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$3;-><init>(Ljava/lang/String;)V

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->generateCompositionVideoWithTimeArray(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static GenerateCompositionVideoWithTimeArrayForNewPlayer(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->generateCompositionVideoWithTimeArrayForNewPlayer(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static GetVideosByCollectionName(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetVideosByCollectionName, collectionPath: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QiniuShortVideoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "msg"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "data"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    const-string v1, "onGetVideos"

    invoke-static {p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->ConvertJsonObject(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Init, gameObjectName: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parametersJson: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "QiniuShortVideoManager"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    sput-object p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    :cond_1
    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->init(Landroid/app/Activity;)V

    return-void
.end method

.method public static ReqeustScreenCapture(Landroid/app/Activity;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    new-instance v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$1;

    invoke-direct {v1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$1;-><init>()V

    invoke-virtual {v0, p0, v1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->reqeustScreenCapture(Landroid/app/Activity;Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;)V

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    invoke-static {p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->setDebug(Z)V

    return-void
.end method

.method public static SetNotificationParams(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->setNotificationParams(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static StartRecordScreen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StartRecordScreen, filePath: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parametersJson: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QiniuShortVideoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mScreenRecordStateListener:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    if-nez v0, :cond_2

    new-instance v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$2;

    invoke-direct {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager$2;-><init>()V

    sput-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mScreenRecordStateListener:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    :cond_2
    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    sget-object v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mScreenRecordStateListener:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;

    invoke-virtual {v0, p0, p1, v1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->startRecordScreen(Ljava/lang/String;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static StopRecordScreen()V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->stopRecordScreen()V

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->stopRecordScreenForegroundService()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Ljava/util/Map;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideoManager;->ConvertJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

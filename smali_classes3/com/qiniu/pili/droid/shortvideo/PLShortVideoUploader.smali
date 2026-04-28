.class public final Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;
.super Ljava/lang/Object;
.source "PLShortVideoUploader.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PLShortVideoUploader"


# instance fields
.field private volatile mIsCancelled:Z

.field private mRecorder:Lcom/qiniu/android/storage/Recorder;

.field private mUpLoadCancellationSignal:Lcom/qiniu/android/storage/UpCancellationSignal;

.field private mUpLoadCompletionHandler:Lcom/qiniu/android/storage/UpCompletionHandler;

.field private mUpLoadProgressHandler:Lcom/qiniu/android/storage/UpProgressHandler;

.field private mUploadManager:Lcom/qiniu/android/storage/UploadManager;

.field private mUploadOptions:Lcom/qiniu/android/storage/UploadOptions;

.field private mUploadProgressListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;

.field private mUploadResultListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mIsCancelled:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mRecorder:Lcom/qiniu/android/storage/Recorder;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadCancellationSignal:Lcom/qiniu/android/storage/UpCancellationSignal;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadProgressHandler:Lcom/qiniu/android/storage/UpProgressHandler;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadCompletionHandler:Lcom/qiniu/android/storage/UpCompletionHandler;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(Landroid/content/Context;)Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->upload_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    :try_start_0
    new-instance v0, Lcom/qiniu/android/storage/persistent/FileRecorder;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/qiniu/android/storage/persistent/FileRecorder;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mRecorder:Lcom/qiniu/android/storage/Recorder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PLShortVideoUploader"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$a;

    invoke-direct {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadManager:Lcom/qiniu/android/storage/UploadManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/android/storage/Configuration$Builder;

    invoke-direct {v0}, Lcom/qiniu/android/storage/Configuration$Builder;-><init>()V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getChunkSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/android/storage/Configuration$Builder;->chunkSize(I)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getPutThreshhold()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/android/storage/Configuration$Builder;->putThreshhold(I)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getConnectTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/android/storage/Configuration$Builder;->connectTimeout(I)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getResponseTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/android/storage/Configuration$Builder;->responseTimeout(I)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mRecorder:Lcom/qiniu/android/storage/Recorder;

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/android/storage/Configuration$Builder;->recorder(Lcom/qiniu/android/storage/Recorder;Lcom/qiniu/android/storage/KeyGenerator;)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object p1

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getZone()Lcom/qiniu/android/common/Zone;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/android/storage/Configuration$Builder;->zone(Lcom/qiniu/android/common/Zone;)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object p1

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->isHttpsEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/android/storage/Configuration$Builder;->useHttps(Z)Lcom/qiniu/android/storage/Configuration$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/android/storage/Configuration$Builder;->build()Lcom/qiniu/android/storage/Configuration;

    move-result-object p1

    new-instance v0, Lcom/qiniu/android/storage/UploadManager;

    invoke-direct {v0, p1}, Lcom/qiniu/android/storage/UploadManager;-><init>(Lcom/qiniu/android/storage/Configuration;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadManager:Lcom/qiniu/android/storage/UploadManager;

    :cond_0
    new-instance p1, Lcom/qiniu/android/storage/UploadOptions;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;->getParams()Ljava/util/Map;

    move-result-object v2

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadProgressHandler:Lcom/qiniu/android/storage/UpProgressHandler;

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadCancellationSignal:Lcom/qiniu/android/storage/UpCancellationSignal;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/qiniu/android/storage/UploadOptions;-><init>(Ljava/util/Map;Ljava/lang/String;ZLcom/qiniu/android/storage/UpProgressHandler;Lcom/qiniu/android/storage/UpCancellationSignal;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadOptions:Lcom/qiniu/android/storage/UploadOptions;

    return-void
.end method

.method static synthetic access$000(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mIsCancelled:Z

    return p0
.end method

.method static synthetic access$100(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadProgressListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadResultListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;

    return-object p0
.end method


# virtual methods
.method public cancelUpload()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "PLShortVideoUploader"

    const-string v2, "cancel upload"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mIsCancelled:Z

    return-void
.end method

.method public setUploadProgressListener(Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadProgressListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;

    return-void
.end method

.method public setUploadResultListener(Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadResultListener:Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;

    return-void
.end method

.method public startUpload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->startUpload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public startUpload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->upload_video:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->p:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "PLShortVideoUploader"

    const-string/jumbo v2, "start upload"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mIsCancelled:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadManager:Lcom/qiniu/android/storage/UploadManager;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUpLoadCompletionHandler:Lcom/qiniu/android/storage/UpCompletionHandler;

    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->mUploadOptions:Lcom/qiniu/android/storage/UploadOptions;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/android/storage/UploadManager;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/qiniu/android/storage/UpCompletionHandler;Lcom/qiniu/android/storage/UploadOptions;)V

    return-void
.end method

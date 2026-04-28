.class public Lcom/moba/sevenzip/SevenZipTask;
.super Ljava/lang/Object;
.source "SevenZipTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/sevenzip/SevenZipTask$TaskType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SevenZipTask"


# instance fields
.field private mAssetManager:Landroid/content/res/AssetManager;

.field private mBeginTime:J

.field private mBufSize:J

.field private mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

.field private mCurrentFileCount:I

.field private mCurrentFileLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mCurrentFileName:Ljava/lang/String;

.field private mCurrentFileSize:J

.field private mElapsedTimeMS:J

.field private mErrorCode:I

.field private mErrorMsg:Ljava/lang/String;

.field private mFilePath:Ljava/lang/String;

.field private mIsNativeOnErrorCalled:Z

.field private mMaxRetryCount:I

.field private mNativeCallback:Lcom/moba/sevenzip/ISevenZipNativeCallback;

.field private mOutputDir:Ljava/lang/String;

.field private mRetryCount:I

.field private mTaskId:J

.field private mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

.field private mTotalFileCount:I

.field private mTotalFileLock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAssetManager(Lcom/moba/sevenzip/SevenZipTask;)Landroid/content/res/AssetManager;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mAssetManager:Landroid/content/res/AssetManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mBeginTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmBufSize(Lcom/moba/sevenzip/SevenZipTask;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mBufSize:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mElapsedTimeMS:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNativeOnErrorCalled(Lcom/moba/sevenzip/SevenZipTask;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mIsNativeOnErrorCalled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mMaxRetryCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNativeCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipNativeCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mNativeCallback:Lcom/moba/sevenzip/ISevenZipNativeCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutputDir(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mOutputDir:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mRetryCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I
    .locals 0

    iget p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTotalFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    iget-object p0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentFileName(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentFileSize(Lcom/moba/sevenzip/SevenZipTask;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileSize:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mElapsedTimeMS:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmErrorCode(Lcom/moba/sevenzip/SevenZipTask;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmErrorMsg(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsNativeOnErrorCalled(Lcom/moba/sevenzip/SevenZipTask;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mIsNativeOnErrorCalled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRetryCount(Lcom/moba/sevenzip/SevenZipTask;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mRetryCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mextract(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/sevenzip/SevenZipTask;->extract()V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->INVALID:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    iput-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mAssetManager:Landroid/content/res/AssetManager;

    const-string v3, ""

    iput-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    iput-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mOutputDir:Ljava/lang/String;

    const-wide/32 v4, 0x1000000

    iput-wide v4, p0, Lcom/moba/sevenzip/SevenZipTask;->mBufSize:J

    iput-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    iput-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mNativeCallback:Lcom/moba/sevenzip/ISevenZipNativeCallback;

    iput-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mBeginTime:J

    iput-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mElapsedTimeMS:J

    const/4 v2, 0x0

    iput v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileCount:I

    new-instance v4, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v4}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v4, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileCount:I

    new-instance v4, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v4}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v4, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileSize:J

    iput-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileName:Ljava/lang/String;

    iput v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    iput-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mIsNativeOnErrorCalled:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mMaxRetryCount:I

    iput v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mRetryCount:I

    iput-wide p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    return-void
.end method

.method private extract()V
    .locals 5

    const-string v0, "SevenZipTask-extract"

    :try_start_0
    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask;->mNativeCallback:Lcom/moba/sevenzip/ISevenZipNativeCallback;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/sevenzip/SevenZipTask$1;

    invoke-direct {v1, p0}, Lcom/moba/sevenzip/SevenZipTask$1;-><init>(Lcom/moba/sevenzip/SevenZipTask;)V

    iput-object v1, p0, Lcom/moba/sevenzip/SevenZipTask;->mNativeCallback:Lcom/moba/sevenzip/ISevenZipNativeCallback;

    :cond_0
    new-instance v1, Lcom/moba/sevenzip/SevenZipTask$2;

    invoke-direct {v1, p0}, Lcom/moba/sevenzip/SevenZipTask$2;-><init>(Lcom/moba/sevenzip/SevenZipTask;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const v1, 0x1863c

    iput v1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "taskId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", taskType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", filePath: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", extract, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    const-string v1, "SevenZipTask"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 6

    const-string v0, "SevenZipTask, extractAsset, prepareOutputDir, is not directory: "

    const-string v1, "SevenZipTask, extractAsset, prepareOutputDir, dir: "

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    const-string v3, "SevenZipTask"

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "extractAsset, filePath: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", is extracting..."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/moba/sevenzip/SevenZipTask;->mBeginTime:J

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    iput-object v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const v2, 0x1863c

    iput v2, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    if-nez p1, :cond_2

    const p1, 0x1863e    # 1.39993E-40f

    :try_start_0
    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    const-string p1, "extractAsset, assetManager is null"

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p6, :cond_1

    invoke-interface {p6, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_1
    return-void

    :cond_2
    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mAssetManager:Landroid/content/res/AssetManager;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    const p1, 0x1863f    # 1.39994E-40f

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    const-string p1, "extractAsset, filePath is null or empty"

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p6, :cond_3

    invoke-interface {p6, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_3
    return-void

    :cond_4
    iput-object p2, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const p1, 0x18640    # 1.39995E-40f

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    const-string p1, "extractAsset, outputDir is null or empty"

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p6, :cond_5

    invoke-interface {p6, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_5
    return-void

    :cond_6
    :try_start_1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-nez p2, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Throwable: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_0
    iput-object p3, p0, Lcom/moba/sevenzip/SevenZipTask;->mOutputDir:Ljava/lang/String;

    iput-wide p4, p0, Lcom/moba/sevenzip/SevenZipTask;->mBufSize:J

    iput-object p6, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-direct {p0}, Lcom/moba/sevenzip/SevenZipTask;->extract()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "SevenZipTask, extractAsset, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    if-eqz p1, :cond_9

    invoke-interface {p1, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_9
    return-void
.end method

.method public extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 7

    const-wide/32 v4, 0x1000000

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/moba/sevenzip/SevenZipTask;->extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V

    return-void
.end method

.method public extractFile(Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 7

    const-string v0, "SevenZipTask, extractFile, prepareOutputDir, is not directory: "

    const-string v1, "SevenZipTask, extractFile, prepareOutputDir, dir: "

    const-string v2, "extractFile, filePath not exists: "

    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    const-string v4, "SevenZipTask"

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "extractFile, filePath: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", is extracting..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/moba/sevenzip/SevenZipTask;->mBeginTime:J

    sget-object v3, Lcom/moba/sevenzip/SevenZipTask$TaskType;->FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    iput-object v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const v3, 0x1863c

    iput v3, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    const p1, 0x1866f

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    const-string p1, "extractFile, filePath is null or empty"

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p5, :cond_1

    invoke-interface {p5, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_1
    return-void

    :cond_2
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    const p2, 0x18670

    iput p2, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p5, :cond_3

    invoke-interface {p5, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_3
    return-void

    :cond_4
    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const p1, 0x18671

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    const-string p1, "extractFile, outputDir is null or empty"

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    if-eqz p5, :cond_5

    invoke-interface {p5, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_5
    return-void

    :cond_6
    :try_start_1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Throwable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_0
    iput-object p2, p0, Lcom/moba/sevenzip/SevenZipTask;->mOutputDir:Ljava/lang/String;

    iput-wide p3, p0, Lcom/moba/sevenzip/SevenZipTask;->mBufSize:J

    iput-object p5, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    invoke-direct {p0}, Lcom/moba/sevenzip/SevenZipTask;->extract()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "taskId: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p3, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ", taskType: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ", filePath: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", extractFile, Throwable: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCallback:Lcom/moba/sevenzip/ISevenZipTaskCallback;

    if-eqz p1, :cond_9

    invoke-interface {p1, p0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V

    :cond_9
    return-void
.end method

.method public extractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V
    .locals 6

    const-wide/32 v3, 0x1000000

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/moba/sevenzip/SevenZipTask;->extractFile(Ljava/lang/String;Ljava/lang/String;JLcom/moba/sevenzip/ISevenZipTaskCallback;)V

    return-void
.end method

.method public getAssetManager()Landroid/content/res/AssetManager;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mAssetManager:Landroid/content/res/AssetManager;

    return-object v0
.end method

.method public getBufSize()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mBufSize:J

    return-wide v0
.end method

.method public getCurrentFileCount()I
    .locals 2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileCount:I

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0
.end method

.method public getCurrentFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentFileSize()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mCurrentFileSize:J

    return-wide v0
.end method

.method public getElapsedTimeMS()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mElapsedTimeMS:J

    return-wide v0
.end method

.method public getErrorCode()I
    .locals 1

    iget v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorCode:I

    return v0
.end method

.method public getErrorMsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mErrorMsg:Ljava/lang/String;

    return-object v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getId()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskId:J

    return-wide v0
.end method

.method public getMaxRetryCount()I
    .locals 1

    iget v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mMaxRetryCount:I

    return v0
.end method

.method public getOutputDir()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mOutputDir:Ljava/lang/String;

    return-object v0
.end method

.method public getRetryCount()I
    .locals 1

    iget v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mRetryCount:I

    return v0
.end method

.method public getTotalFileCount()I
    .locals 2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileCount:I

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask;->mTotalFileLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0
.end method

.method public getType()Lcom/moba/sevenzip/SevenZipTask$TaskType;
    .locals 1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask;->mTaskType:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    return-object v0
.end method

.method public setMaxRetryCount(I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mMaxRetryCount:I

    return-void
.end method

.method public setRetryCount(I)V
    .locals 0

    iput p1, p0, Lcom/moba/sevenzip/SevenZipTask;->mRetryCount:I

    return-void
.end method

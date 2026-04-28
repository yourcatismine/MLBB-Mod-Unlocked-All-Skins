.class final Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;
.super Ljava/lang/Object;
.source "Wallpaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/Wallpaper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VideoGenerateThread"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Wallpaper-VideoGenerateThread"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

.field private mDebug:Z

.field private mFPS:I

.field private mHeight:I

.field private mId:I

.field private mImageFilePaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mProgress:F

.field private final mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field private mVideoOutputFilePath:Ljava/lang/String;

.field private mWidth:I

.field private mWorkingThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;IIILcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "III",
            "Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mContext:Landroid/content/Context;

    iput v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    iput-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mImageFilePaths:Ljava/util/List;

    iput-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mVideoOutputFilePath:Ljava/lang/String;

    iput v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWidth:I

    iput v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mHeight:I

    const/16 v0, 0x1e

    iput v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mFPS:I

    iput-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgress:F

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mContext:Landroid/content/Context;

    iput p2, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    iput-object p3, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mImageFilePaths:Ljava/util/List;

    iput-object p4, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mVideoOutputFilePath:Ljava/lang/String;

    iput p5, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWidth:I

    iput p6, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mHeight:I

    iput p7, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mFPS:I

    iput-object p8, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mVideoOutputFilePath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    return p0
.end method

.method static synthetic access$10(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->onCompleted(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mFPS:I

    return p0
.end method

.method static synthetic access$3(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mImageFilePaths:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWidth:I

    return p0
.end method

.method static synthetic access$5(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mHeight:I

    return p0
.end method

.method static synthetic access$6(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$7(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->resizeBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    return p0
.end method

.method static synthetic access$9(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->onProgress(F)V

    return-void
.end method

.method private onCompleted(ZLjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-interface {v0, v1, p1, p2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;->onCompletedNotify(IZLjava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    :cond_0
    return-void
.end method

.method private onProgress(F)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    iput p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgress:F

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    iget v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgress:F

    invoke-interface {p1, v0, v1}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;->onProgressNotify(IF)V

    :cond_0
    return-void
.end method

.method private resizeBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 8

    :try_start_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    float-to-int v5, v0

    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v2, p1, v0

    if-lez v2, :cond_0

    div-float v2, p1, v0

    div-float/2addr v0, v2

    invoke-virtual {v6, v2, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    float-to-int p1, p1

    div-float/2addr v0, v1

    float-to-int v0, v0

    mul-int/lit8 v0, v0, 0x2

    move v2, p1

    move v4, v0

    goto :goto_0

    :cond_0
    div-float/2addr p1, v1

    float-to-int p1, p1

    mul-int/lit8 p1, p1, 0x2

    const/4 v0, 0x0

    move v4, p1

    const/4 v2, 0x0

    :goto_0
    const/4 v7, 0x1

    move-object v1, p2

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-boolean v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", resizeBitmap, Throwable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Wallpaper-VideoGenerateThread"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-object p2
.end method


# virtual methods
.method public cancel()V
    .locals 6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    if-eqz v1, :cond_4

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_1

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    goto/16 :goto_2

    :cond_1
    iget-boolean v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    const-string v2, "id: "

    const-string v3, "Wallpaper-VideoGenerateThread"

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", cancel, waiting for working thread to finish, sleep..."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_3

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    iget-boolean v4, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", cancel, interrupt Throwable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    const-wide/16 v4, 0x64

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    iget-boolean v4, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", cancel, sleep Throwable: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method public getProgress()F
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    iget v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgress:F

    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mProgressLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return v0
.end method

.method public getVideoOutputFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mVideoOutputFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    return-void
.end method

.method public start()V
    .locals 3

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$1;-><init>(Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Wallpaper-VideoGenerateThread-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-boolean v1, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", start Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Wallpaper-VideoGenerateThread"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->onCompleted(ZLjava/lang/String;)V

    :goto_0
    return-void
.end method

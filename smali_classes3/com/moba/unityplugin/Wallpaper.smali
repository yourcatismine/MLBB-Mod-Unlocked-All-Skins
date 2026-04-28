.class public final Lcom/moba/unityplugin/Wallpaper;
.super Ljava/lang/Object;
.source "Wallpaper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/Wallpaper$CompletedCallback;,
        Lcom/moba/unityplugin/Wallpaper$ProgressCallback;,
        Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Wallpaper"

.field private static final kDefaultThreadCount:I = 0x4

.field private static final kVideoWallpaperCacheFileName:Ljava/lang/String; = "MobileLegendsVideoWallpaperCache.mp4"

.field private static final kVideoWallpaperFileName:Ljava/lang/String; = "MobileLegendsVideoWallpaper.mp4"

.field private static mInstance:Lcom/moba/unityplugin/Wallpaper;

.field private static mWorkingCount:J


# instance fields
.field private mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

.field private mDebug:Z

.field private mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

.field private mVideoGenerateThreadCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

.field private mVideoGenerateThreads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;",
            ">;"
        }
    .end annotation
.end field

.field private mWorkingThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreadCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/Wallpaper;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    return p0
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/Wallpaper;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/Wallpaper;->onProgress(F)V

    return-void
.end method

.method static synthetic access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$3(Lcom/moba/unityplugin/Wallpaper;Landroid/content/Context;Ljava/util/List;Ljava/io/File;IIIILcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)Z
    .locals 0

    invoke-direct/range {p0 .. p9}, Lcom/moba/unityplugin/Wallpaper;->createVideo(Landroid/content/Context;Ljava/util/List;Ljava/io/File;IIIILcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    return-object p0
.end method

.method private createVideo(Landroid/content/Context;Ljava/util/List;Ljava/io/File;IIIILcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)Z
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "IIII",
            "Lcom/moba/unityplugin/Wallpaper$ProgressCallback;",
            "Lcom/moba/unityplugin/Wallpaper$CompletedCallback;",
            ")Z"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p2

    const-string v8, ".mp4"

    if-eqz v0, :cond_7

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v10, 0x1

    if-gez p7, :cond_1

    const/4 v11, 0x1

    goto :goto_0

    :cond_1
    move/from16 v11, p7

    :goto_0
    iget-boolean v1, v7, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    const-string v12, ", videoOutputFile: "

    const-string v13, "Wallpaper"

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createVideo, imagesCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", width: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, p4

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p5

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fps: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", threadCount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move/from16 v15, p4

    move/from16 v14, p5

    move/from16 v6, p6

    :goto_1
    invoke-static/range {p3 .. p3}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V

    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float v2, v11

    div-float v3, v1, v2

    new-instance v5, Lcom/moba/unityplugin/Wallpaper$2;

    move-object v1, v5

    move-object/from16 v2, p0

    move-object/from16 v4, p8

    move-object v9, v5

    move-object/from16 v5, p3

    move-object/from16 v6, p9

    invoke-direct/range {v1 .. v6}, Lcom/moba/unityplugin/Wallpaper$2;-><init>(Lcom/moba/unityplugin/Wallpaper;FLcom/moba/unityplugin/Wallpaper$ProgressCallback;Ljava/io/File;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)V

    iput-object v9, v7, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreadCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    :try_start_0
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    div-int v2, v1, v11

    const/4 v3, 0x0

    :goto_2
    if-lt v3, v11, :cond_3

    const/4 v9, 0x1

    goto/16 :goto_4

    :cond_3
    add-int/lit8 v4, v3, 0x1

    mul-int v5, v3, v2

    add-int/lit8 v6, v11, -0x1

    if-ge v3, v6, :cond_4

    add-int v3, v5, v2

    sub-int/2addr v3, v10

    goto :goto_3

    :cond_4
    add-int/lit8 v3, v1, -0x1

    :goto_3
    invoke-interface {v0, v5, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v17

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    iget-boolean v9, v7, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v9, :cond_5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "createVideo, create VideoGenerateThread, theadId: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", fromIndex: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", toIndex: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", count: "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    new-instance v3, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    iget-object v5, v7, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreadCreatedCallback:Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;

    move-object v14, v3

    move-object/from16 v15, p1

    move/from16 v16, v4

    move-object/from16 v18, v6

    move/from16 v19, p4

    move/from16 v20, p5

    move/from16 v21, p6

    move-object/from16 v22, v5

    invoke-direct/range {v14 .. v22}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;-><init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;IIILcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;)V

    iget-boolean v5, v7, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    invoke-virtual {v3, v5}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->setDebug(Z)V

    iget-object v5, v7, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move/from16 v15, p4

    move/from16 v14, p5

    move v3, v4

    const/4 v10, 0x1

    goto/16 :goto_2

    :catchall_0
    move-exception v0

    iget-boolean v1, v7, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createVideo, create VideoGenerateThread Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const/4 v9, 0x0

    :goto_4
    return v9

    :cond_7
    :goto_5
    const/4 v1, 0x0

    return v1
.end method

.method public static getInstance()Lcom/moba/unityplugin/Wallpaper;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/Wallpaper;->mInstance:Lcom/moba/unityplugin/Wallpaper;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/Wallpaper;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/Wallpaper;->mInstance:Lcom/moba/unityplugin/Wallpaper;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/Wallpaper;

    invoke-direct {v1}, Lcom/moba/unityplugin/Wallpaper;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/Wallpaper;->mInstance:Lcom/moba/unityplugin/Wallpaper;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/Wallpaper;->mInstance:Lcom/moba/unityplugin/Wallpaper;

    return-object v0
.end method

.method private onCompleted(ZLjava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1, p2}, Lcom/moba/unityplugin/Wallpaper$CompletedCallback;->onNotify(ZLjava/lang/String;)V

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    :cond_0
    return-void
.end method

.method private onProgress(F)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/Wallpaper$ProgressCallback;->onNotify(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-virtual {v2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->cancel()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mVideoGenerateThreads:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    if-eqz v1, :cond_6

    :cond_2
    :goto_2
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_3

    iput-object v0, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    goto :goto_4

    :cond_3
    iget-boolean v1, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    const-string v2, "Wallpaper"

    if-eqz v1, :cond_4

    const-string v1, "cancel, waiting for working thread to finish, sleep..."

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_5

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    iget-boolean v3, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "cancel, interrupt Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    const-wide/16 v3, 0x64

    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    iget-boolean v3, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "cancel, sleep Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    :goto_4
    return-void
.end method

.method public createLiveWallpaper(Landroid/content/Context;Ljava/lang/String;Lcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)V
    .locals 19

    move-object/from16 v15, p0

    const-string v14, "Wallpaper"

    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/Wallpaper;->cancel()V

    move-object/from16 v0, p3

    iput-object v0, v15, Lcom/moba/unityplugin/Wallpaper;->mProgressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    move-object/from16 v0, p4

    iput-object v0, v15, Lcom/moba/unityplugin/Wallpaper;->mCompletedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v2, p2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-boolean v2, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createLiveWallpaper, parameters Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    move-object v2, v1

    :goto_0
    const/4 v13, 0x0

    if-nez v2, :cond_1

    const-string v0, "parameters is null"

    invoke-direct {v15, v13, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_1
    :try_start_1
    const-string v0, "FPS"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    iget-boolean v3, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, fps Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_14

    :cond_3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :try_start_2
    const-string/jumbo v0, "width"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    iget-boolean v3, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, width Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto/16 :goto_13

    :cond_5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    :try_start_3
    const-string v0, "height"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    iget-boolean v3, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, height Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    goto/16 :goto_12

    :cond_7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    :try_start_4
    const-string v0, "fileType"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    move-object v5, v0

    goto :goto_4

    :catchall_4
    move-exception v0

    iget-boolean v3, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, fileType Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    move-object v5, v1

    :goto_4
    if-eqz v5, :cond_18

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto/16 :goto_11

    :cond_9
    :try_start_5
    const-string v0, "frameCount"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    iget-boolean v3, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, frameCount Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    move-object v0, v1

    :goto_5
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b

    goto/16 :goto_10

    :cond_b
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :try_start_6
    const-string v0, "folderPath"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    move-object v6, v0

    goto :goto_6

    :catchall_6
    move-exception v0

    iget-boolean v4, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v4, :cond_c

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "createLiveWallpaper, folderPath Throwable: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    move-object v6, v1

    :goto_6
    if-eqz v6, :cond_16

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_f

    :cond_d
    :try_start_7
    const-string v0, "fileNamePrefix"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object v4, v0

    goto :goto_7

    :catchall_7
    move-exception v0

    iget-boolean v4, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "createLiveWallpaper, fileNamePrefix Throwable: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    move-object v4, v1

    :goto_7
    if-eqz v4, :cond_15

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto/16 :goto_e

    :cond_f
    :try_start_8
    const-string/jumbo v0, "threadCount"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    move v12, v0

    goto :goto_8

    :catchall_8
    move-exception v0

    iget-boolean v1, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v1, :cond_10

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "createLiveWallpaper, threadCount Throwable: "

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const/4 v0, 0x4

    const/4 v12, 0x4

    :goto_8
    const-string v1, ""

    :try_start_9
    const-string/jumbo v0, "useCache"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    :try_start_a
    const-string v0, "cacheIdentifier"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    if-nez v2, :cond_11

    move-object v8, v0

    goto :goto_a

    :catchall_9
    move-exception v0

    goto :goto_9

    :catchall_a
    move-exception v0

    const/4 v7, 0x0

    :goto_9
    iget-boolean v2, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v2, :cond_11

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "createLiveWallpaper, useCache Throwable: "

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    move-object v8, v1

    :goto_a
    iget-boolean v0, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v0, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createLiveWallpaper, threadCount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", useCache: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", cacheIdentifier: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", frameCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", folderPath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fileNamePrefix: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    invoke-virtual/range {p0 .. p1}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperFolderPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :try_start_b
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_b

    :catchall_b
    move-exception v0

    iget-boolean v1, v15, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v1, :cond_13

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v13, "createLiveWallpaper, videoFolder Throwable: "

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    :goto_b
    :try_start_c
    new-instance v0, Ljava/lang/Thread;

    new-instance v13, Lcom/moba/unityplugin/Wallpaper$1;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_e

    move-object v1, v13

    move-object/from16 v16, v2

    move-object/from16 v2, p0

    move/from16 v17, v7

    move-object/from16 v7, p1

    move-object v15, v13

    move/from16 v13, v17

    move-object/from16 v18, v14

    move-object/from16 v14, v16

    :try_start_d
    invoke-direct/range {v1 .. v14}, Lcom/moba/unityplugin/Wallpaper$1;-><init>(Lcom/moba/unityplugin/Wallpaper;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;IIIIZLjava/lang/String;)V

    invoke-direct {v0, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    move-object/from16 v1, p0

    :try_start_e
    iput-object v0, v1, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Wallpaper-createLiveWallpaper-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v3, Lcom/moba/unityplugin/Wallpaper;->mWorkingCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    sput-wide v5, Lcom/moba/unityplugin/Wallpaper;->mWorkingCount:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/moba/unityplugin/Wallpaper;->mWorkingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_d

    :catchall_c
    move-exception v0

    goto :goto_c

    :catchall_d
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_c

    :catchall_e
    move-exception v0

    move-object/from16 v18, v14

    move-object v1, v15

    :goto_c
    iget-boolean v2, v1, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    if-eqz v2, :cond_14

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createLiveWallpaper, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v18

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    :goto_d
    return-void

    :cond_15
    :goto_e
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "fileNamePrefix is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_16
    :goto_f
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "folderPath is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_17
    :goto_10
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "frameCount is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_18
    :goto_11
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "fileType is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_19
    :goto_12
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "height is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_1a
    :goto_13
    move-object v1, v15

    const/4 v2, 0x0

    const-string/jumbo v0, "width is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void

    :cond_1b
    :goto_14
    move-object v1, v15

    const/4 v2, 0x0

    const-string v0, "fps is null or empty"

    invoke-direct {v1, v2, v0}, Lcom/moba/unityplugin/Wallpaper;->onCompleted(ZLjava/lang/String;)V

    return-void
.end method

.method public getWallpaperCacheFolderPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wallpaper/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, "Wallpaper"

    :goto_0
    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->GetCacheDir(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getWallpaperFolderPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-string v0, "Wallpaper"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->GetFilesDir(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getWallpaperVideoCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 1

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperCacheFolderPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "MobileLegendsVideoWallpaperCache.mp4"

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getWallpaperVideoFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperFolderPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "MobileLegendsVideoWallpaper.mp4"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/Wallpaper;->mDebug:Z

    return-void
.end method

.class public final Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;
.super Ljava/lang/Object;
.source "QiniuShortVideo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;,
        Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;
    }
.end annotation


# static fields
.field private static final REQUEST_SYSTEM_RECORD_SCREEN:I = 0x2134

.field private static final TAG:Ljava/lang/String; = "QiniuShortVideo"

.field private static mDebug:Z

.field private static mInstance:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;


# instance fields
.field durationMS:J

.field isRuningComposition:Z

.field private mActivity:Landroid/app/Activity;

.field private mIsInitialized:Z

.field private mRequestScreenPermissionListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;

.field private mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

.field private mVideoGenerateListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

.field private nContent:Ljava/lang/String;

.field private nTitle:Ljava/lang/String;

.field npEndTimeMS:J

.field npInputFilePath:Ljava/lang/String;

.field npOutputFilePath:Ljava/lang/String;

.field npParametersJson:Ljava/lang/String;

.field npStartTimeMS:J

.field npTimePerFile:I

.field npVideoPage:I

.field private recordScreenServiceIntent:Landroid/content/Intent;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mRequestScreenPermissionListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mVideoGenerateListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    iput-wide v2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iput v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    iput-wide v2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    const/16 v0, 0xa

    iput v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npTimePerFile:I

    iput-boolean v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    const-string/jumbo v0, "title"

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nTitle:Ljava/lang/String;

    const-string v0, "content"

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nContent:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    return v0
.end method

.method static synthetic access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mVideoGenerateListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method public static getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;
    .locals 1

    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mInstance:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    if-nez v0, :cond_0

    new-instance v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-direct {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;-><init>()V

    sput-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mInstance:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    :cond_0
    sget-object v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mInstance:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    return-object v0
.end method

.method public static onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    const/16 v0, 0x2134

    if-ne p0, v0, :cond_1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object p0

    iget-object p0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mRequestScreenPermissionListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;

    if-eqz p0, :cond_5

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object p0

    iget-object p0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mRequestScreenPermissionListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0, p1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;->onResult(Z)V

    goto :goto_1

    :cond_1
    const/16 v0, 0x7d8

    if-ne p0, v0, :cond_5

    const-string v0, "QiniuShortVideo"

    if-nez p2, :cond_3

    sget-boolean p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p0, :cond_2

    const-string p0, "onActivityResult, intent is null"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->stopRecordScreen()V

    return-void

    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_4

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v0

    invoke-direct {v0, p0, p1, p2}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->startRecordScreenForegroundService(IILandroid/content/Intent;)V

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->getInstance()Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    move-result-object v1

    invoke-virtual {v1, p0, p1, p2}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->startRecordScreen(IILandroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_5

    sget-boolean p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p0, :cond_5

    const-string p0, "onActivityResult, recording..."

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    return-void
.end method

.method private startRecordScreenForegroundService(IILandroid/content/Intent;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    const-class v2, Lcom/muf/sdk/qiniushortvideo/RecordScreenService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    const-string v1, "requestCode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    const-string/jumbo v0, "resultCode"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    const-string p2, "data"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    const-string p2, "n_title"

    iget-object p3, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nTitle:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    const-string p2, "n_content"

    iget-object p3, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nContent:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    iget-object p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public generateCompositionVideoWithTimeArray(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    const-string v6, "GenerateFps"

    const-string v7, "GenerateBitrate"

    const-string v8, "GenerateSizeHeight"

    const-string v9, "GenerateSizeWidth"

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    const-string v10, "QiniuShortVideo"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v11, "generateCompositionVideoWithTimeArray, inputFilePath: "

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", timeArray: "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v11, v3

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", outputFilePath: "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_8

    :cond_1
    if-eqz v3, :cond_16

    array-length v0, v3

    if-gtz v0, :cond_2

    goto/16 :goto_8

    :cond_2
    if-eqz v4, :cond_16

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_8

    :cond_3
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-direct {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide v11

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v13, "generateCompositionVideoWithTimeArray, durationMS: "

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const-wide/16 v13, 0x0

    cmp-long v0, v11, v13

    if-gtz v0, :cond_6

    if-eqz v5, :cond_5

    const/4 v0, -0x1

    invoke-interface {v5, v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onFailed(I)V

    :cond_5
    return-void

    :cond_6
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v15, 0x0

    :goto_0
    array-length v0, v3

    const-string v14, ", endTimeMS: "

    const-wide/16 v17, 0x3e8

    if-ge v15, v0, :cond_f

    aget-object v0, v3, v15

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_7

    goto/16 :goto_5

    :cond_7
    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    array-length v4, v0

    const/4 v3, 0x2

    if-ge v4, v3, :cond_8

    goto/16 :goto_5

    :cond_8
    const/4 v3, 0x0

    :try_start_0
    aget-object v4, v0, v3

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    mul-long v3, v3, v17

    cmp-long v16, v3, v11

    if-ltz v16, :cond_9

    goto/16 :goto_5

    :cond_9
    const/16 v16, 0x1

    aget-object v0, v0, v16

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v19
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->signum(J)I

    mul-long v19, v19, v17

    add-long v19, v3, v19

    cmp-long v0, v19, v11

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    if-lez v0, :cond_a

    move-wide v6, v11

    goto :goto_1

    :cond_a
    move-wide/from16 v6, v19

    :goto_1
    cmp-long v0, v3, v6

    if-ltz v0, :cond_b

    goto/16 :goto_6

    :cond_b
    :try_start_1
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-direct {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v0, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    sget-boolean v16, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v16, :cond_c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v20, v8

    :try_start_2
    const-string v8, "generateCompositionVideoWithTimeArray, i: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", startTimeMS: "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", durationMS: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_c
    move-object/from16 v20, v8

    :goto_2
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    :goto_3
    move-object/from16 v20, v8

    :goto_4
    sget-boolean v2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v2, :cond_e

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "generateCompositionVideoWithTimeArray, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :cond_d
    :goto_5
    move-object/from16 v21, v6

    move-object/from16 v22, v7

    :goto_6
    move-object/from16 v20, v8

    :cond_e
    :goto_7
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v8, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    goto/16 :goto_0

    :cond_f
    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v20, v8

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_11

    if-eqz v5, :cond_10

    const/4 v0, -0x2

    invoke-interface {v5, v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onFailed(I)V

    :cond_10
    return-void

    :cond_11
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_14

    const/4 v2, 0x0

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v2

    sub-long v6, v2, v17

    invoke-virtual {v0, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    sget-boolean v4, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v4, :cond_12

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "generateCompositionVideoWithTimeArray, i: 0, startTimeMS: "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v11

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v11

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    new-instance v4, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getVideoPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v4, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_13

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, i: 1, startTimeMS: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    iput-object v5, v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mVideoGenerateListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    const/16 v0, 0x7bc

    const/16 v2, 0x2d0

    const/16 v3, 0x3e8

    :try_start_3
    new-instance v4, Lorg/json/JSONObject;

    move-object/from16 v5, p4

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_15

    move-object/from16 v5, v20

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_15

    move-object/from16 v6, v22

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_15

    move-object/from16 v7, v21

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_15

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_15
    new-instance v4, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;

    iget-object v5, v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;-><init>(Landroid/content/Context;)V

    new-instance v5, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v6, v1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    mul-int/lit16 v3, v3, 0x400

    invoke-virtual {v5, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    new-instance v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;

    invoke-direct {v0, v1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;-><init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)V

    move-object/from16 v2, p3

    invoke-virtual {v4, v13, v2, v5, v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->composeVideoRanges(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    :cond_16
    :goto_8
    return-void
.end method

.method public generateCompositionVideoWithTimeArrayForNewPlayer(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    iput-wide v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iput p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npTimePerFile:I

    iput-object p4, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npParametersJson:Ljava/lang/String;

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npOutputFilePath:Ljava/lang/String;

    const/4 v2, 0x0

    iput v2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    iput-boolean v2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "generateCompositionVideoWithTimeArrayForNewPlayer inputFilePath="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " timePerFile="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " outputFilePath="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " parametersJson="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v2, "QiniuShortVideo"

    invoke-static {v2, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    const/16 p4, 0xa

    if-ge p2, p4, :cond_1

    return-void

    :cond_1
    if-eqz p3, :cond_5

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-direct {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide p3

    iput-wide p3, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "generateCompositionVideoWithTimeArrayForNewPlayer, durationMS: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-wide p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    cmp-long p3, p1, v0

    if-gtz p3, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "generateCompositionVideoWithTimeArrayForNewPlayer too short!!, durationMS: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;

    invoke-direct {p2, p0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;-><init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_5
    :goto_0
    return-void
.end method

.method public init(Landroid/app/Activity;)V
    .locals 3

    iget-boolean v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z

    const-string v1, "QiniuShortVideo"

    if-eqz v0, :cond_1

    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_0

    const-string p1, "init, initialized"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEnv;->init(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "init, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public reqeustScreenCapture(Landroid/app/Activity;Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;)V
    .locals 1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    :cond_0
    iput-object p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mRequestScreenPermissionListener:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$RequestScreenPermissionListener;

    :try_start_0
    const-string p2, "media_projection"

    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p2}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p2

    const/16 v0, 0x2134

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "reqeustScreenCapture, Throwable: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "QiniuShortVideo"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public setNotificationParams(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nTitle:Ljava/lang/String;

    iput-object p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->nContent:Ljava/lang/String;

    return-void
.end method

.method public startRecordScreen(Ljava/lang/String;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V
    .locals 10

    const-string/jumbo v0, "startRecordScreen, width: "

    iget-boolean v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z

    const-string v2, "QiniuShortVideo"

    if-nez v1, :cond_1

    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "startRecordScreen, not initialized"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    if-nez v1, :cond_7

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    iget-object v3, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    invoke-direct {v1, v3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;-><init>(Landroid/app/Activity;)V

    iput-object v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    invoke-virtual {v1, p3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->setRecordStateListener(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecordStateListener;)V

    new-instance p3, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    invoke-direct {p3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const-string v4, "RecordWidth"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "RecordHeight"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "RecordFps"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    iget v7, p2, Landroid/util/DisplayMetrics;->densityDpi:I

    if-lez v4, :cond_2

    if-gtz v5, :cond_3

    :cond_2
    iget v4, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    :cond_3
    const-string p2, "RecordBitrate"

    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setRecordFile(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setInputAudioEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setSize(II)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setDpi(I)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    move-result-object v8

    invoke-virtual {v8, v6}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setFps(I)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    if-lez p2, :cond_4

    mul-int/lit16 v8, p2, 0x400

    invoke-virtual {p3, v8}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;

    :cond_4
    const-string v8, "isNewPlayerVideo"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    invoke-direct {v3}, Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;-><init>()V

    move-object v1, v3

    :cond_5
    sget-boolean v3, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v3, :cond_6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", height: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", dpi: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", fps: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bitrate: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " * 1024, filePath: "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :try_start_1
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    invoke-virtual {p1, p3, v1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->prepare(Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorderSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)Z

    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->requestScreenRecord()V

    goto :goto_0

    :cond_7
    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_8

    const-string/jumbo p1, "startRecordScreen, mScreenRecorder is not null"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_0
    return-void
.end method

.method public startRecordScreen(IILandroid/content/Intent;)Z
    .locals 3

    iget-boolean v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z

    const/4 v1, 0x0

    const-string v2, "QiniuShortVideo"

    if-nez v0, :cond_1

    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "startRecordScreen, not initialized"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v1

    :cond_1
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    if-nez v0, :cond_3

    sget-boolean p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "startRecordScreen, mScreenRecorder is null"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v1

    :cond_3
    invoke-virtual {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->onActivityResult(IILandroid/content/Intent;)Z

    move-result p1

    sget-boolean p2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "startRecordScreen, isReady: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    if-eqz p1, :cond_5

    iget-object p2, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->start()V

    :cond_5
    return p1
.end method

.method public stopRecordScreen()V
    .locals 2

    iget-boolean v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mIsInitialized:Z

    const-string v1, "QiniuShortVideo"

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_0

    const-string/jumbo v0, "stopRecordScreen, not initialized"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "stopRecordScreen, mScreenRecorder is null"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    sget-boolean v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mDebug:Z

    if-eqz v0, :cond_4

    const-string/jumbo v0, "stopRecordScreen"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;->stop()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mScreenRecorder:Lcom/qiniu/pili/droid/shortvideo/PLScreenRecorder;

    return-void
.end method

.method protected stopRecordScreenForegroundService()V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->recordScreenServiceIntent:Landroid/content/Intent;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

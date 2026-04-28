.class Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;
.super Ljava/lang/Object;
.source "QiniuShortVideo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->generateCompositionVideoWithTimeArrayForNewPlayer(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;


# direct methods
.method constructor <init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "GenerateFps"

    const-string v2, "GenerateBitrate"

    const-string v3, "GenerateSizeHeight"

    const-string v4, "GenerateSizeWidth"

    :goto_0
    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v5, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    iget-object v7, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v7, v7, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    const-string v9, "QiniuShortVideo"

    cmp-long v10, v5, v7

    if-gez v10, :cond_4

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-boolean v5, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    if-eqz v5, :cond_0

    const-wide/16 v5, 0x32

    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_0
    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v6, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    iget-object v8, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget v8, v8, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npTimePerFile:I

    const/16 v10, 0x3e8

    mul-int/lit16 v8, v8, 0x3e8

    int-to-long v11, v8

    add-long/2addr v6, v11

    iput-wide v6, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v5, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iget-object v7, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v7, v7, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    cmp-long v11, v5, v7

    if-ltz v11, :cond_1

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v6, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->durationMS:J

    iput-wide v6, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "generateCompositionVideoWithTimeArrayForNewPlayer MakeVideo page:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget v6, v6, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " Start:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v6, v6, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "End:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v6, v6, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v5, 0x7bc

    const/16 v6, 0x2d0

    :try_start_1
    new-instance v7, Lorg/json/JSONObject;

    iget-object v8, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v8, v8, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npParametersJson:Ljava/lang/String;

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_2

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_2

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_2

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_2

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :cond_2
    :goto_1
    new-instance v7, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;

    iget-object v8, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v8}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$200(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;-><init>(Landroid/content/Context;)V

    new-instance v8, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v11, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v11}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$200(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Landroid/app/Activity;

    move-result-object v11

    invoke-direct {v8, v11}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    mul-int/lit16 v10, v10, 0x400

    invoke-virtual {v8, v10}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const/4 v5, 0x1

    invoke-virtual {v8, v5}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setHWCodecEnabled(Z)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object v11, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v11, v11, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    invoke-direct {v10, v11}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;-><init>(Ljava/lang/String;)V

    iget-object v11, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v11, v11, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iget-object v13, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v13, v13, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x2

    div-long/2addr v11, v13

    iget-object v13, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v13, v13, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    const-wide/16 v15, 0x3e8

    cmp-long v17, v13, v15

    iget-object v13, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v13, v13, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    if-lez v17, :cond_3

    sub-long/2addr v13, v15

    :cond_3
    invoke-virtual {v10, v13, v14}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object v13, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v13, v13, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    add-long/2addr v13, v11

    invoke-virtual {v10, v13, v14}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    new-instance v13, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object v14, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v14, v14, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    invoke-direct {v13, v14}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;-><init>(Ljava/lang/String;)V

    iget-object v14, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v14, v14, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    add-long/2addr v14, v11

    invoke-virtual {v13, v14, v15}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setStartTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object v11, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v11, v11, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    invoke-virtual {v13, v11, v12}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->setEndTime(J)Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "generateCompositionVideoWithTimeArray, videoRange1:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v14

    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v14

    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " videoRange2:"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v14

    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v13

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v10, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;

    invoke-direct {v10, v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;-><init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;)V

    iget-object v11, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v11, v11, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    const-string v13, "NEW_PLAYER_VIDEO__"

    invoke-virtual {v11, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    iget-object v13, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v13, v13, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    const-string v14, ".mp4"

    invoke-virtual {v13, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v5, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    add-int/lit8 v11, v11, 0x12

    invoke-virtual {v5, v11, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget v5, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "generateCompositionVideoWithTimeArray, name: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v12, v12, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npOutputFilePath:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/NewPlayerVideo/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "generateCompositionVideoWithTimeArray, outPut: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v7, v6, v5, v8, v10}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoComposer;->composeVideoRanges(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    const/4 v6, 0x1

    iput-boolean v6, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-wide v7, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npEndTimeMS:J

    iput-wide v7, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npStartTimeMS:J

    iget-object v5, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget v7, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    add-int/2addr v7, v6

    iput v7, v5, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npVideoPage:I

    goto/16 :goto_0

    :cond_4
    :try_start_2
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v2, v2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "generateCompositionVideoWithTimeArray, deleteFile Success: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v2, v2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, deleteFile Failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    iget-object v2, v2, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->npInputFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    return-void
.end method

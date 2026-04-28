.class public Lcom/ss/bytertc/engine/live/LiveTranscoding;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;,
        Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;,
        Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;,
        Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;
    }
.end annotation


# static fields
.field public static final ACTION_CHANGED:Ljava/lang/String; = "layoutChanged"

.field public static final ACTION_START:Ljava/lang/String; = "started"

.field public static final ACTION_STOPPED:Ljava/lang/String; = "stopped"

.field private static final TAG:Ljava/lang/String; = "LiveTranscoding"


# instance fields
.field private action:Ljava/lang/String;

.field private advancedConfig:Lorg/json/JSONObject;

.field private audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

.field private authInfo:Lorg/json/JSONObject;

.field private layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

.field private mixType:I

.field private roomId:Ljava/lang/String;

.field private url:Ljava/lang/String;

.field private userId:Ljava/lang/String;

.field private video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->action:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->mixType:I

    return-void
.end method

.method public static getDefualtLiveTranscode()Lcom/ss/bytertc/engine/live/LiveTranscoding;
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;-><init>()V

    const-string v1, "H264"

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setCodec(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/16 v2, 0x1e

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setFps(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/16 v2, 0x3c

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setGop(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/16 v2, 0x258

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setKBitRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/16 v2, 0x280

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setHeight(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/16 v2, 0x168

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setWidth(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->setLowLatency(Z)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    new-instance v1, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-direct {v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;-><init>()V

    const-string v3, "AAC"

    invoke-virtual {v1, v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->setCodec(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    move-result-object v3

    const v4, 0xac44

    invoke-virtual {v3, v4}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->setSampleRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->setChannels(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->setKBitRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    move-result-object v2

    sget-object v3, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_LC:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->setAacProfile(Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    new-instance v2, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;

    invoke-direct {v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;-><init>()V

    const-string v3, "#000000"

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->backgroundColor(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->appData(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;

    new-instance v3, Lcom/ss/bytertc/engine/live/LiveTranscoding;

    invoke-direct {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding;-><init>()V

    invoke-virtual {v3, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setAudio(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)V

    invoke-virtual {v3, v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setVideo(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)V

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;->builder()Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setLayout(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setUrl(Ljava/lang/String;)V

    return-object v3
.end method


# virtual methods
.method public getAudio()Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    return-object v0
.end method

.method public getLayout()Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    return-object v0
.end method

.method public getMixType()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->mixType:I

    return v0
.end method

.method public getTranscodeMessage()Lorg/json/JSONObject;
    .locals 18

    move-object/from16 v1, p0

    const-string/jumbo v0, "transcode"

    const-string v2, "bitRate"

    const-string v3, "codec"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v12, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v12}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1400(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "fps"

    iget-object v13, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1500(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I

    move-result v13

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v12, "gop"

    iget-object v13, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1600(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I

    move-result v13

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v12, "lowLatency"

    iget-object v13, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1700(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)Z

    move-result v13

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v12, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v12}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1800(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I

    move-result v12

    invoke-virtual {v4, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v12, "width"

    iget-object v13, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$1900(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I

    move-result v13

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v12, "height"

    iget-object v13, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->access$2000(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I

    move-result v13

    invoke-virtual {v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v12, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-static {v12}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->access$2100(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->access$2200(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I

    move-result v3

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "sampleRate"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->access$2300(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I

    move-result v3

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "channels"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->access$2400(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I

    move-result v3

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "profile"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->access$2500(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "bgnd"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$200(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    invoke-static {v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    invoke-static {v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    move-result-object v2

    array-length v3, v2

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v3, :cond_0

    aget-object v13, v2, v12

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v15, "uid"

    move-object/from16 v16, v2

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "roomID"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$400(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v2, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "x"

    move/from16 v17, v3

    move-object v15, v4

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$500(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v3

    invoke-virtual {v14, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v2, "y"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$600(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v3

    invoke-virtual {v14, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v2, "w"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$700(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v3

    invoke-virtual {v14, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "h"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$800(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v3

    invoke-virtual {v14, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v2, "zorder"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$900(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v3

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "alpha"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v3

    invoke-virtual {v14, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "contentControl"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1100(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v3

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "renderMode"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1200(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v3

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "local_user"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$2600(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Z

    move-result v3

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string/jumbo v2, "screen"

    invoke-static {v13}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Z

    move-result v3

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v12, v12, 0x1

    move-object v4, v15

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto/16 :goto_0

    :cond_0
    move-object v15, v4

    const-string v2, "canvas"

    invoke-virtual {v6, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "regions"

    invoke-virtual {v6, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "app_data"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    invoke-static {v3}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->access$100(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "url"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->url:Ljava/lang/String;

    invoke-virtual {v9, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v10, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "video"

    move-object v3, v15

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "audio"

    invoke-virtual {v10, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "layout"

    invoke-virtual {v10, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "advancedConfig"

    iget-object v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->advancedConfig:Lorg/json/JSONObject;

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->authInfo:Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    const-string v3, "authInfo"

    invoke-virtual {v10, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string v2, "mixingType"

    iget v3, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->mixType:I

    invoke-virtual {v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v2, "type"

    invoke-virtual {v11, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "roomId"

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->roomId:Ljava/lang/String;

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "userId"

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->userId:Ljava/lang/String;

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "action"

    iget-object v2, v1, Lcom/ss/bytertc/engine/live/LiveTranscoding;->action:Ljava/lang/String;

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "transcodeMeta"

    invoke-virtual {v11, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v11

    :catch_0
    move-exception v0

    const-string v2, "LiveTranscoding"

    const-string v3, "get json message happen exception"

    invoke-static {v2, v3, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getVideo()Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    return-object v0
.end method

.method public setAction(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->action:Ljava/lang/String;

    return-void
.end method

.method public setAdvancedConfig(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->advancedConfig:Lorg/json/JSONObject;

    return-void
.end method

.method public setAudio(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->audio:Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;

    return-void
.end method

.method public setAuthInfo(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->authInfo:Lorg/json/JSONObject;

    return-void
.end method

.method public setLayout(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->layout:Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;

    return-void
.end method

.method public setMixType(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->mixType:I

    return-void
.end method

.method public setRoomId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->roomId:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->url:Ljava/lang/String;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->userId:Ljava/lang/String;

    return-void
.end method

.method public setVideo(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding;->video:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;

    return-void
.end method

.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;,
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;,
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;,
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    }
.end annotation


# static fields
.field public static final ACTION_CHANGED:Ljava/lang/String; = "layoutChanged"

.field public static final ACTION_START:Ljava/lang/String; = "started"

.field public static final ACTION_STOPPED:Ljava/lang/String; = "stopped"

.field private static final TAG:Ljava/lang/String; = "PublicStreaming"


# instance fields
.field private action:Ljava/lang/String;

.field private audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

.field private layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

.field private publicStreamId:Ljava/lang/String;

.field private roomId:Ljava/lang/String;

.field private userId:Ljava/lang/String;

.field private video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->action:Ljava/lang/String;

    return-void
.end method

.method public static getDefualtPublicStreaming(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;-><init>()V

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->setFps(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    move-result-object v1

    const/16 v2, 0x1f4

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->setKBitRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    move-result-object v1

    const/16 v2, 0x280

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->setHeight(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    move-result-object v1

    const/16 v2, 0x168

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->setWidth(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    new-instance v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    invoke-direct {v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;-><init>()V

    const v2, 0xac44

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->setSampleRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->setChannels(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->setKBitRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    new-instance v2, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;

    invoke-direct {v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;-><init>()V

    const-string v3, "#000000"

    invoke-virtual {v2, v3}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundColor(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->backgroundImage(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;

    new-instance v3, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-direct {v3}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;-><init>()V

    invoke-virtual {v3, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAudio(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)V

    invoke-virtual {v3, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setVideo(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)V

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;->build()Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setLayout(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)V

    invoke-virtual {v3, p0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setPublicStreamId(Ljava/lang/String;)V

    return-object v3
.end method


# virtual methods
.method public getAudio()Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    return-object v0
.end method

.method public getLayout()Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    return-object v0
.end method

.method public getPublicStreamMessage()Lorg/json/JSONObject;
    .locals 23

    move-object/from16 v1, p0

    const-string v0, "h"

    const-string/jumbo v2, "w"

    const-string/jumbo v3, "y"

    const-string/jumbo v4, "x"

    const-string v5, "bitrate"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v13, "fps"

    iget-object v14, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    invoke-static {v14}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->access$2200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I

    move-result v14

    invoke-virtual {v6, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->access$2300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I

    move-result v13

    invoke-virtual {v6, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v13, "width"

    iget-object v14, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    invoke-static {v14}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->access$2400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I

    move-result v14

    invoke-virtual {v6, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v13, "height"

    iget-object v14, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    invoke-static {v14}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->access$2500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I

    move-result v14

    invoke-virtual {v6, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->access$2600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I

    move-result v13

    invoke-virtual {v7, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v5, "sampleRate"

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->access$2700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I

    move-result v13

    invoke-virtual {v7, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "channels"

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->access$2800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I

    move-result v13

    invoke-virtual {v7, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "bgColor"

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "bgImage"

    iget-object v13, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v13}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v5, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v5}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    move-result-object v5
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v13, "roomId"

    const-string/jumbo v14, "userId"

    if-eqz v5, :cond_1

    :try_start_1
    iget-object v5, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v5}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    move-result-object v5

    array-length v15, v5

    const/16 v16, 0x0

    move-object/from16 v17, v12

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v15, :cond_0

    aget-object v16, v5, v12

    move-object/from16 v18, v5

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    move/from16 v19, v15

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v20, v7

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v13, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "alternateImage"

    move-object/from16 v21, v14

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v7, v13

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v13

    invoke-virtual {v5, v4, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v13

    invoke-virtual {v5, v3, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v13

    invoke-virtual {v5, v2, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v13

    invoke-virtual {v5, v0, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v13, "zorder"

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v14

    invoke-virtual {v5, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v13, "alpha"

    move-object v14, v6

    move-object/from16 v22, v7

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v6

    invoke-virtual {v5, v13, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v6, "streamType"

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "mediaType"

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "renderMode"

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v6

    invoke-static {v6}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v6

    invoke-virtual {v15, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v6

    invoke-static {v6}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v6

    invoke-virtual {v15, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v6

    invoke-static {v6}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v6

    invoke-virtual {v15, v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v6

    invoke-static {v6}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v6

    invoke-virtual {v15, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v6, "sourceCrop"

    invoke-virtual {v5, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v10, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v12, v12, 0x1

    move-object v6, v14

    move-object/from16 v5, v18

    move/from16 v15, v19

    move-object/from16 v7, v20

    move-object/from16 v14, v21

    move-object/from16 v13, v22

    goto/16 :goto_0

    :cond_0
    move-object/from16 v20, v7

    goto :goto_1

    :cond_1
    move-object/from16 v20, v7

    move-object/from16 v17, v12

    :goto_1
    move-object/from16 v22, v13

    move-object/from16 v21, v14

    move-object v14, v6

    const-string v0, "canvas"

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "regions"

    invoke-virtual {v8, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "layoutMode"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)I

    move-result v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "interpolationMode"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    invoke-static {v2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->access$100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)I

    move-result v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v0, "video"

    invoke-virtual {v11, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "audio"

    move-object/from16 v2, v20

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "layout"

    invoke-virtual {v11, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "type"

    const-string v2, "publicstream"

    move-object/from16 v3, v17

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "publicStreamID"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->publicStreamId:Ljava/lang/String;

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->roomId:Ljava/lang/String;

    move-object/from16 v2, v22

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->userId:Ljava/lang/String;

    move-object/from16 v2, v21

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "action"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->action:Ljava/lang/String;

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "publicStreamMeta"

    invoke-virtual {v3, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v3

    :catch_0
    move-exception v0

    const-string v2, "PublicStreaming"

    const-string v3, "get json message happen exception"

    invoke-static {v2, v3, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getVideo()Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    return-object v0
.end method

.method public setAction(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->action:Ljava/lang/String;

    return-void
.end method

.method public setAudio(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->audio:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;

    return-void
.end method

.method public setLayout(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->layout:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;

    return-void
.end method

.method public setPublicStreamId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->publicStreamId:Ljava/lang/String;

    return-void
.end method

.method public setRoomId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->roomId:Ljava/lang/String;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->userId:Ljava/lang/String;

    return-void
.end method

.method public setVideo(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->video:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;

    return-void
.end method

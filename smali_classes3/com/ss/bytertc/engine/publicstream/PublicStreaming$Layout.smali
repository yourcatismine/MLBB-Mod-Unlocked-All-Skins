.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Layout"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;,
        Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Builder;
    }
.end annotation


# instance fields
.field private backgroundColor:Ljava/lang/String;

.field private backgroundImage:Ljava/lang/String;

.field private interpolationMode:I

.field private layoutMode:I

.field private regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    return-object p0
.end method

.method static synthetic access$002(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->interpolationMode:I

    return p0
.end method

.method static synthetic access$102(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;I)I
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->interpolationMode:I

    return p1
.end method

.method static synthetic access$200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->layoutMode:I

    return p0
.end method

.method static synthetic access$202(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;I)I
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->layoutMode:I

    return p1
.end method

.method static synthetic access$300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundImage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundImage:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundColor:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundColor:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public getBackgroundColor()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundColor:Ljava/lang/String;

    return-object v0
.end method

.method public getBackgroundImage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundImage:Ljava/lang/String;

    return-object v0
.end method

.method public getInterpolationMode()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->interpolationMode:I

    return v0
.end method

.method public getLayoutMode()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->layoutMode:I

    return v0
.end method

.method public getRegions()[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    return-object v0
.end method

.method public setBackgroundColor(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundColor:Ljava/lang/String;

    return-void
.end method

.method public setBackgroundImage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundImage:Ljava/lang/String;

    return-void
.end method

.method public setInterpolationMode(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->interpolationMode:I

    return-void
.end method

.method public setLayoutMode(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->layoutMode:I

    return-void
.end method

.method public setRegions([Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "h"

    const-string/jumbo v2, "w"

    const-string/jumbo v3, "y"

    const-string/jumbo v4, "x"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v8, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->regions:[Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;

    if-eqz v8, :cond_0

    array-length v9, v8

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v9, :cond_0

    aget-object v11, v8, v10

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v14, "userId"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v14, "roomId"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v14, "alternateImage"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v14

    invoke-virtual {v12, v4, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v14

    invoke-virtual {v12, v3, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v14

    invoke-virtual {v12, v2, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v14

    invoke-virtual {v12, v0, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v14, "zorder"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v15

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v14, "alpha"

    move-object v15, v8

    move/from16 v16, v9

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D

    move-result-wide v8

    invoke-virtual {v12, v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v8, "streamType"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v9

    invoke-virtual {v12, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v8, "mediaType"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$1900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v9

    invoke-virtual {v12, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v8, "renderMode"

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I

    move-result v9

    invoke-virtual {v12, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v8

    invoke-static {v8}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v8

    invoke-virtual {v13, v4, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v8

    invoke-static {v8}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v8

    invoke-virtual {v13, v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v8

    invoke-static {v8}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v8

    invoke-virtual {v13, v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {v11}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    move-result-object v8

    invoke-static {v8}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D

    move-result-wide v8

    invoke-virtual {v13, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v8, "sourceCrop"

    invoke-virtual {v12, v8, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v6, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v10, v10, 0x1

    move-object v8, v15

    move/from16 v9, v16

    goto/16 :goto_0

    :cond_0
    const-string v0, "regions"

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "bgColor"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundColor:Ljava/lang/String;

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "bgImage"

    iget-object v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->backgroundImage:Ljava/lang/String;

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "canvas"

    invoke-virtual {v5, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "layoutMode"

    iget v2, v1, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;->layoutMode:I

    invoke-virtual {v5, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    const-string v2, "PublicStreaming"

    const-string v3, "create layout json message happens exception"

    invoke-static {v2, v3, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

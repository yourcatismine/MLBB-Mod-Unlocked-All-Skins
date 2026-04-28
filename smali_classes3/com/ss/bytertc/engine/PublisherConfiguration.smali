.class public Lcom/ss/bytertc/engine/PublisherConfiguration;
.super Ljava/lang/Object;
.source "PublisherConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PublisherConfiguration"


# instance fields
.field private mJsonObject:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor <init>(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "owner"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget-boolean v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->owner:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "lifecycle"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->lifecycle:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "defaultLayout"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->defaultLayout:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string/jumbo v1, "width"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->width:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "height"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->height:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "framerate"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->framerate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "bitrate"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->kBitrate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "mosaicStream"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget-object v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->mosaicStream:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "extraInfo"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget-object v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->extraInfo:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "audiosamplerate"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->audiosamplerate:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "audiobitrate"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object v2

    iget v2, v2, Lcom/ss/bytertc/engine/PublisherParameters;->audioKBitrate:I

    mul-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string v1, "audiochannels"

    invoke-static {p1}, Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;->access$000(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)Lcom/ss/bytertc/engine/PublisherParameters;

    move-result-object p1

    iget p1, p1, Lcom/ss/bytertc/engine/PublisherParameters;->audiochannels:I

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    const-string p1, "PublisherConfiguration"

    const-string v0, "failed to create PublisherConfiguration"

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic constructor <init>(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;Lcom/ss/bytertc/engine/PublisherConfiguration$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/PublisherConfiguration;-><init>(Lcom/ss/bytertc/engine/PublisherConfiguration$Builder;)V

    return-void
.end method


# virtual methods
.method public toJsonString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/PublisherConfiguration;->validate()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public validate()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/PublisherConfiguration;->mJsonObject:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.class public Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;
.super Ljava/lang/Object;
.source "LocalAudioPropertiesInfo.java"


# instance fields
.field public audioPropertiesInfo:Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;

.field public streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;->audioPropertiesInfo:Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;

    return-void
.end method

.method private static create(III[FI)Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;-><init>(II[FI)V

    new-instance p1, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;

    invoke-static {p0}, Lcom/ss/bytertc/engine/data/StreamIndex;->fromId(I)Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p0

    invoke-direct {p1, p0, v0}, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;-><init>(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;)V

    return-object p1
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalAudioPropertiesInfo{streamIndex=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\'audioPropertiesInfo=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/LocalAudioPropertiesInfo;->audioPropertiesInfo:Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/AudioPropertiesInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

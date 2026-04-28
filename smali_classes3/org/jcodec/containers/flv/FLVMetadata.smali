.class public Lorg/jcodec/containers/flv/FLVMetadata;
.super Ljava/lang/Object;
.source "FLVMetadata.java"


# instance fields
.field private audiochannels:D

.field private audiocodecid:Ljava/lang/String;

.field private audiodatarate:D

.field private audiodevice:Ljava/lang/String;

.field private audioinputvolume:D

.field private audiosamplerate:D

.field private avclevel:D

.field private avcprofile:D

.field private creationdate:Ljava/util/Date;

.field private duration:D

.field private framerate:D

.field private height:D

.field private presetname:Ljava/lang/String;

.field private videocodecid:Ljava/lang/String;

.field private videodatarate:D

.field private videodevice:Ljava/lang/String;

.field private videokeyframe_frequency:D

.field private width:D


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/platform/Platform;->getDeclaredFields(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :try_start_0
    instance-of v4, v3, Ljava/lang/Double;

    if-eqz v4, :cond_0

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v2, p0, v3, v4}, Ljava/lang/reflect/Field;->setDouble(Ljava/lang/Object;D)V

    goto :goto_1

    :cond_0
    instance-of v4, v3, Ljava/lang/Boolean;

    if-eqz v4, :cond_1

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    goto :goto_1

    :cond_1
    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getAudiochannels()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audiochannels:D

    return-wide v0
.end method

.method public getAudiocodecid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audiocodecid:Ljava/lang/String;

    return-object v0
.end method

.method public getAudiodatarate()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audiodatarate:D

    return-wide v0
.end method

.method public getAudiodevice()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audiodevice:Ljava/lang/String;

    return-object v0
.end method

.method public getAudioinputvolume()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audioinputvolume:D

    return-wide v0
.end method

.method public getAudiosamplerate()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->audiosamplerate:D

    return-wide v0
.end method

.method public getAvclevel()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->avclevel:D

    return-wide v0
.end method

.method public getAvcprofile()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->avcprofile:D

    return-wide v0
.end method

.method public getCreationdate()Ljava/util/Date;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->creationdate:Ljava/util/Date;

    return-object v0
.end method

.method public getDuration()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->duration:D

    return-wide v0
.end method

.method public getFramerate()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->framerate:D

    return-wide v0
.end method

.method public getHeight()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->height:D

    return-wide v0
.end method

.method public getPresetname()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->presetname:Ljava/lang/String;

    return-object v0
.end method

.method public getVideocodecid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->videocodecid:Ljava/lang/String;

    return-object v0
.end method

.method public getVideodatarate()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->videodatarate:D

    return-wide v0
.end method

.method public getVideodevice()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->videodevice:Ljava/lang/String;

    return-object v0
.end method

.method public getVideokeyframe_frequency()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->videokeyframe_frequency:D

    return-wide v0
.end method

.method public getWidth()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVMetadata;->width:D

    return-wide v0
.end method

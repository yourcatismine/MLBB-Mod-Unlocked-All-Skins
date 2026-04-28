.class public Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FixPtsProcessor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor$Factory;
    }
.end annotation


# static fields
.field private static final CORRECTION_PACE:D = 0.33


# instance fields
.field private audioTagsInQueue:I

.field private lastPtsAudio:D

.field private lastPtsVideo:D

.field private tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/flv/FLVTag;",
            ">;"
        }
    .end annotation
.end field

.field private videoTagsInQueue:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->tags:Ljava/util/List;

    return-void
.end method

.method private audioFrameDuration(Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;)D
    .locals 4

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$1;->$SwitchMap$org$jcodec$common$Codec:[I

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getAudioFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result p1

    int-to-double v0, p1

    const-wide/high16 v2, 0x4092000000000000L    # 1152.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    :goto_0
    div-double/2addr v2, v0

    return-wide v2

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Audio codec:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not supported."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getAudioFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result p1

    int-to-double v0, p1

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0
.end method

.method private processOneTag(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->tags:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/flv/FLVTag;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    sget-object v3, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    const-wide v4, 0x408f400000000000L    # 1000.0

    if-ne v2, v3, :cond_0

    iget-wide v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-virtual {v1, v3}, Lorg/jcodec/containers/flv/FLVTag;->setPts(I)V

    iget-wide v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v4

    check-cast v4, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;

    invoke-direct {v0, v4}, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioFrameDuration(Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;)D

    move-result-wide v4

    add-double/2addr v2, v4

    iput-wide v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    iget v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioTagsInQueue:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioTagsInQueue:I

    :goto_0
    move-object/from16 v2, p1

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v2

    sget-object v3, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v2, v3, :cond_1

    iget v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioTagsInQueue:I

    int-to-double v2, v2

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v6

    const v6, 0xbb80

    iget v7, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->videoTagsInQueue:I

    mul-int v7, v7, v6

    int-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v6

    iget-wide v6, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    mul-double v6, v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v5, v4

    invoke-virtual {v1, v5}, Lorg/jcodec/containers/flv/FLVTag;->setPts(I)V

    iget-wide v4, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    const-wide v6, 0x3ff547ae147ae148L    # 1.33

    mul-double v6, v6, v2

    const-wide v8, 0x3fe570a3d70a3d70L    # 0.6699999999999999

    mul-double v8, v8, v2

    iget-wide v10, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    sub-double/2addr v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    iget-wide v12, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    iget-wide v14, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    sub-double/2addr v12, v14

    mul-double v10, v10, v12

    add-double/2addr v2, v10

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    add-double/2addr v4, v2

    iput-wide v4, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    iget v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->videoTagsInQueue:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->videoTagsInQueue:I

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsAudio:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    iget-wide v2, v0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->lastPtsVideo:D

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-virtual {v1, v3}, Lorg/jcodec/containers/flv/FLVTag;->setPts(I)V

    goto/16 :goto_0

    :goto_1
    invoke-virtual {v2, v1}, Lorg/jcodec/containers/flv/FLVWriter;->addPacket(Lorg/jcodec/containers/flv/FLVTag;)V

    return-void
.end method


# virtual methods
.method public finish(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->tags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->processOneTag(Lorg/jcodec/containers/flv/FLVWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public hasOutput()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->tags:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    iget p1, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioTagsInQueue:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->audioTagsInQueue:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object p1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne p1, v0, :cond_1

    iget p1, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->videoTagsInQueue:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->videoTagsInQueue:I

    :cond_1
    :goto_0
    iget-object p1, p0, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->tags:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x258

    if-ge p1, v0, :cond_2

    return v2

    :cond_2
    invoke-direct {p0, p2}, Lorg/jcodec/containers/flv/FLVTool$FixPtsProcessor;->processOneTag(Lorg/jcodec/containers/flv/FLVWriter;)V

    return v2
.end method

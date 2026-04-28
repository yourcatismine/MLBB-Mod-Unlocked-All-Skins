.class final Lorg/jcodec/movtool/SetFPS$1;
.super Ljava/lang/Object;
.source "SetFPS.java"

# interfaces
.implements Lorg/jcodec/movtool/MP4Edit;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/movtool/SetFPS;->main1([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$newFPS:Lorg/jcodec/common/model/RationalLarge;


# direct methods
.method constructor <init>(Lorg/jcodec/common/model/RationalLarge;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/movtool/SetFPS$1;->val$newFPS:Lorg/jcodec/common/model/RationalLarge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lorg/jcodec/containers/mp4/boxes/MovieBox;)V
    .locals 14

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getVideoTrack()Lorg/jcodec/containers/mp4/boxes/TrakBox;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getStts()Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox;->getEntries()[Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;

    move-result-object v1

    array-length v2, v1

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v6, v3

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v2, :cond_0

    aget-object v9, v1, v8

    invoke-virtual {v9}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v10

    int-to-long v10, v10

    add-long/2addr v6, v10

    invoke-virtual {v9}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleCount()I

    move-result v10

    invoke-virtual {v9}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v9

    mul-int v10, v10, v9

    int-to-long v9, v10

    add-long/2addr v3, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lorg/jcodec/movtool/SetFPS$1;->val$newFPS:Lorg/jcodec/common/model/RationalLarge;

    new-instance v8, Lorg/jcodec/common/model/RationalLarge;

    invoke-direct {v8, v3, v4, v6, v7}, Lorg/jcodec/common/model/RationalLarge;-><init>(JJ)V

    invoke-virtual {v2, v8}, Lorg/jcodec/common/model/RationalLarge;->multiply(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/model/RationalLarge;->scalarClip()J

    move-result-wide v8

    long-to-int v2, v8

    const/16 v8, 0x19

    if-lt v2, v8, :cond_1

    invoke-virtual {v0, v2}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setTimescale(I)V

    goto :goto_2

    :cond_1
    new-instance v8, Lorg/jcodec/common/model/RationalLarge;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v9

    int-to-long v9, v9

    mul-long v9, v9, v3

    invoke-direct {v8, v9, v10, v6, v7}, Lorg/jcodec/common/model/RationalLarge;-><init>(JJ)V

    iget-object v6, p0, Lorg/jcodec/movtool/SetFPS$1;->val$newFPS:Lorg/jcodec/common/model/RationalLarge;

    invoke-virtual {v8, v6}, Lorg/jcodec/common/model/RationalLarge;->divideBy(Lorg/jcodec/common/model/RationalLarge;)Lorg/jcodec/common/model/RationalLarge;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jcodec/common/model/RationalLarge;->scalar()D

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Applying multiplier to sample durations: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    array-length v8, v1

    :goto_1
    if-ge v5, v8, :cond_2

    aget-object v9, v1, v5

    invoke-virtual {v9}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->getSampleDuration()I

    move-result v10

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v6

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    mul-double v10, v10, v12

    double-to-int v10, v10

    invoke-virtual {v9, v10}, Lorg/jcodec/containers/mp4/boxes/TimeToSampleBox$TimeToSampleEntry;->setSampleDuration(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v1

    mul-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setTimescale(I)V

    :goto_2
    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v1

    if-eq v2, v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Changing timescale to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->getTimescale()I

    move-result v1

    int-to-long v1, v1

    mul-long v3, v3, v1

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->getTimescale()I

    move-result v1

    int-to-long v1, v1

    div-long/2addr v3, v1

    invoke-virtual {p1, v3, v4}, Lorg/jcodec/containers/mp4/boxes/MovieBox;->setDuration(J)V

    invoke-virtual {v0, v3, v4}, Lorg/jcodec/containers/mp4/boxes/TrakBox;->setDuration(J)V

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Already at "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jcodec/movtool/SetFPS$1;->val$newFPS:Lorg/jcodec/common/model/RationalLarge;

    invoke-virtual {v0}, Lorg/jcodec/common/model/RationalLarge;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "fps, not changing."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public applyToFragment(Lorg/jcodec/containers/mp4/boxes/MovieBox;[Lorg/jcodec/containers/mp4/boxes/MovieFragmentBox;)V
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unsupported"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

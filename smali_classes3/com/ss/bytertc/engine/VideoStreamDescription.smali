.class public Lcom/ss/bytertc/engine/VideoStreamDescription;
.super Ljava/lang/Object;
.source "VideoStreamDescription.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;,
        Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;,
        Lcom/ss/bytertc/engine/VideoStreamDescription$CodecMode;,
        Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;
    }
.end annotation


# instance fields
.field public encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

.field public frameRate:I

.field public maxKbps:I

.field public scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

.field public videoSize:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    return-void
.end method

.method public constructor <init>(IIIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iput p3, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    iput p4, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    return-void
.end method

.method public constructor <init>(IIIIIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p6, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    iput-object p6, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    sget-object p6, Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;->MaintainFramerate:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    iput-object p6, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    new-instance p6, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p6, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p6, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iput p3, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    iput p4, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    invoke-static {p8}, Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;->convertFromInt(I)Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    return-void
.end method

.method private static create(IIIII)Lcom/ss/bytertc/engine/VideoStreamDescription;
    .locals 7

    new-instance v6, Lcom/ss/bytertc/engine/VideoStreamDescription;

    move-object v0, v6

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ss/bytertc/engine/VideoStreamDescription;-><init>(IIIII)V

    return-object v6
.end method


# virtual methods
.method public isValid()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    if-eqz v0, :cond_1

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_1

    iget v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoStreamDescription{videoSize="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", frameRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxKbps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", scaleMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", encodePreference="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

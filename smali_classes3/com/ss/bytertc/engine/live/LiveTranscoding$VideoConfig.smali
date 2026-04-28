.class public Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;
    }
.end annotation


# instance fields
.field private bitRate:I

.field private codec:Ljava/lang/String;

.field private fps:I

.field private gop:I

.field private height:I

.field private lowLatency:Z

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "H264"

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->codec:Ljava/lang/String;

    const/16 v0, 0x1e

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->fps:I

    const/16 v0, 0x3c

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->gop:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->lowLatency:Z

    const v0, 0x7a120

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->bitRate:I

    const/16 v0, 0x168

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->width:I

    const/16 v0, 0x280

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->height:I

    return-void
.end method

.method static synthetic access$1400(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->codec:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->fps:I

    return p0
.end method

.method static synthetic access$1600(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->gop:I

    return p0
.end method

.method static synthetic access$1700(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->lowLatency:Z

    return p0
.end method

.method static synthetic access$1800(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->bitRate:I

    return p0
.end method

.method static synthetic access$1900(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->width:I

    return p0
.end method

.method static synthetic access$2000(Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->height:I

    return p0
.end method


# virtual methods
.method public setCodec(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->codec:Ljava/lang/String;

    return-object p0
.end method

.method public setFps(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->fps:I

    return-object p0
.end method

.method public setGop(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->gop:I

    return-object p0
.end method

.method public setHeight(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->height:I

    return-object p0
.end method

.method public setKBitRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/high16 v0, 0x200000

    if-le p1, v0, :cond_1

    const/high16 p1, 0x200000

    :cond_1
    mul-int/lit16 p1, p1, 0x3e8

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->bitRate:I

    return-object p0
.end method

.method public setLowLatency(Z)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->lowLatency:Z

    return-object p0
.end method

.method public setWidth(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;->width:I

    return-object p0
.end method

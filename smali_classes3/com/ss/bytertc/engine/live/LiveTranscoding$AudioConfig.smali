.class public Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioConfig"
.end annotation


# instance fields
.field private aacProfile:Ljava/lang/String;

.field private bitRate:I

.field private channels:I

.field private codec:Ljava/lang/String;

.field private sampleRate:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "AAC"

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->codec:Ljava/lang/String;

    const/16 v0, 0x3e80

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->bitRate:I

    const v0, 0xac44

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->sampleRate:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->channels:I

    sget-object v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_LC:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->getValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->aacProfile:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2100(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->codec:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->bitRate:I

    return p0
.end method

.method static synthetic access$2300(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->sampleRate:I

    return p0
.end method

.method static synthetic access$2400(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->channels:I

    return p0
.end method

.method static synthetic access$2500(Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->aacProfile:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public setAacProfile(Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
    .locals 0

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->aacProfile:Ljava/lang/String;

    return-object p0
.end method

.method public setChannels(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->channels:I

    return-object p0
.end method

.method public setCodec(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->codec:Ljava/lang/String;

    return-object p0
.end method

.method public setKBitRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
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

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->bitRate:I

    return-object p0
.end method

.method public setSampleRate(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AudioConfig;->sampleRate:I

    return-object p0
.end method

.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioConfig"
.end annotation


# instance fields
.field private bitRate:I

.field private channels:I

.field private sampleRate:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e80

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->bitRate:I

    const v0, 0xac44

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->sampleRate:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->channels:I

    return-void
.end method

.method static synthetic access$2600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->bitRate:I

    return p0
.end method

.method static synthetic access$2700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->sampleRate:I

    return p0
.end method

.method static synthetic access$2800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->channels:I

    return p0
.end method


# virtual methods
.method public setChannels(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->channels:I

    return-object p0
.end method

.method public setKBitRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;
    .locals 0

    mul-int/lit16 p1, p1, 0x3e8

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->bitRate:I

    return-object p0
.end method

.method public setSampleRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$AudioConfig;->sampleRate:I

    return-object p0
.end method

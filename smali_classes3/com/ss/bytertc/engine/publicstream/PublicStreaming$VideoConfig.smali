.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoConfig"
.end annotation


# instance fields
.field private bitRate:I

.field private fps:I

.field private height:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->fps:I

    const v0, 0x7a120

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->bitRate:I

    const/16 v0, 0x168

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->width:I

    const/16 v0, 0x280

    iput v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->height:I

    return-void
.end method

.method static synthetic access$2200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->fps:I

    return p0
.end method

.method static synthetic access$2300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->bitRate:I

    return p0
.end method

.method static synthetic access$2400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->width:I

    return p0
.end method

.method static synthetic access$2500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->height:I

    return p0
.end method


# virtual methods
.method public setFps(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->fps:I

    return-object p0
.end method

.method public setHeight(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->height:I

    return-object p0
.end method

.method public setKBitRate(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    .locals 0

    mul-int/lit16 p1, p1, 0x3e8

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->bitRate:I

    return-object p0
.end method

.method public setWidth(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$VideoConfig;->width:I

    return-object p0
.end method

.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SourceCrop"
.end annotation


# instance fields
.field private HeightProportion:D

.field private LocationX:D

.field private LocationY:D

.field private WidthProportion:D


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationX:D

    return-wide v0
.end method

.method static synthetic access$502(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationX:D

    return-wide p1
.end method

.method static synthetic access$600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationY:D

    return-wide v0
.end method

.method static synthetic access$602(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationY:D

    return-wide p1
.end method

.method static synthetic access$700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->WidthProportion:D

    return-wide v0
.end method

.method static synthetic access$702(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->WidthProportion:D

    return-wide p1
.end method

.method static synthetic access$800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->HeightProportion:D

    return-wide v0
.end method

.method static synthetic access$802(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->HeightProportion:D

    return-wide p1
.end method


# virtual methods
.method public setHeightProportion(D)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->HeightProportion:D

    return-object p0
.end method

.method public setLocationX(D)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationX:D

    return-object p0
.end method

.method public setLocationY(D)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->LocationY:D

    return-object p0
.end method

.method public setWidthProportion(D)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->WidthProportion:D

    return-object p0
.end method

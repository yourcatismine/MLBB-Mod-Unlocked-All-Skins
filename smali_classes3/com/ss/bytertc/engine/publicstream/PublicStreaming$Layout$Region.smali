.class public Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
.super Ljava/lang/Object;
.source "PublicStreaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Region"
.end annotation


# instance fields
.field private alpha:D

.field private alternateImage:Ljava/lang/String;

.field private h:D

.field private mediaType:I

.field private renderMode:I

.field private roomId:Ljava/lang/String;

.field private sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

.field private streamType:I

.field private userId:Ljava/lang/String;

.field private w:D

.field private x:D

.field private y:D

.field private zorder:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    return-void
.end method

.method static synthetic access$1000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->roomId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->alternateImage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->x:D

    return-wide v0
.end method

.method static synthetic access$1300(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->y:D

    return-wide v0
.end method

.method static synthetic access$1400(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->w:D

    return-wide v0
.end method

.method static synthetic access$1500(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->h:D

    return-wide v0
.end method

.method static synthetic access$1600(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->zorder:I

    return p0
.end method

.method static synthetic access$1700(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->alpha:D

    return-wide v0
.end method

.method static synthetic access$1800(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->streamType:I

    return p0
.end method

.method static synthetic access$1900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->mediaType:I

    return p0
.end method

.method static synthetic access$2000(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->renderMode:I

    return p0
.end method

.method static synthetic access$2100(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    return-object p0
.end method

.method static synthetic access$900(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->userId:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public alpha(D)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->alpha:D

    return-object p0
.end method

.method public mediaType(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->mediaType:I

    return-object p0
.end method

.method public position(DD)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->x:D

    iput-wide p3, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->y:D

    return-object p0
.end method

.method public renderMode(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->renderMode:I

    return-object p0
.end method

.method public roomId(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->roomId:Ljava/lang/String;

    return-object p0
.end method

.method public size(DD)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->w:D

    iput-wide p3, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->h:D

    return-object p0
.end method

.method public sourceCropPosition(DD)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    invoke-static {v0, p1, p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$502(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D

    iget-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    invoke-static {p1, p3, p4}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$602(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D

    return-object p0
.end method

.method public sourceCropSize(DD)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    invoke-static {v0, p1, p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$702(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D

    iget-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->sourceCrop:Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;

    invoke-static {p1, p3, p4}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;->access$802(Lcom/ss/bytertc/engine/publicstream/PublicStreaming$SourceCrop;D)D

    return-object p0
.end method

.method public streamType(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->streamType:I

    return-object p0
.end method

.method public userId(Ljava/lang/String;)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->userId:Ljava/lang/String;

    return-object p0
.end method

.method public zorder(I)Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/publicstream/PublicStreaming$Layout$Region;->zorder:I

    return-object p0
.end method

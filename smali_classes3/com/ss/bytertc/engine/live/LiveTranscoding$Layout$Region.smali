.class public Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Region"
.end annotation


# instance fields
.field private alpha:D

.field private contentControl:I

.field private h:D

.field private localUser:Z

.field private renderMode:I

.field private roomId:Ljava/lang/String;

.field private screenStream:Z

.field private uid:Ljava/lang/String;

.field private w:D

.field private x:D

.field private y:D

.field private zorder:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->localUser:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->screenStream:Z

    return-void
.end method

.method static synthetic access$1000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->alpha:D

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->contentControl:I

    return p0
.end method

.method static synthetic access$1200(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->renderMode:I

    return p0
.end method

.method static synthetic access$1300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->screenStream:Z

    return p0
.end method

.method static synthetic access$2600(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->localUser:Z

    return p0
.end method

.method static synthetic access$300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->uid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->roomId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->x:D

    return-wide v0
.end method

.method static synthetic access$600(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->y:D

    return-wide v0
.end method

.method static synthetic access$700(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->w:D

    return-wide v0
.end method

.method static synthetic access$800(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->h:D

    return-wide v0
.end method

.method static synthetic access$900(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->zorder:I

    return p0
.end method


# virtual methods
.method public alpha(D)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->alpha:D

    return-object p0
.end method

.method public contentControl(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->contentControl:I

    return-object p0
.end method

.method public isLocalUser()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->localUser:Z

    return v0
.end method

.method public isScreenStream()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->screenStream:Z

    return v0
.end method

.method public position(DD)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->x:D

    iput-wide p3, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->y:D

    return-object p0
.end method

.method public renderMode(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->renderMode:I

    return-object p0
.end method

.method public roomId(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->roomId:Ljava/lang/String;

    return-object p0
.end method

.method public setLocalUser(Z)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->localUser:Z

    return-object p0
.end method

.method public setScreenStream(Z)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->screenStream:Z

    return-object p0
.end method

.method public size(DD)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->w:D

    iput-wide p3, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->h:D

    return-object p0
.end method

.method public uid(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->uid:Ljava/lang/String;

    return-object p0
.end method

.method public zorder(I)Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->zorder:I

    return-object p0
.end method

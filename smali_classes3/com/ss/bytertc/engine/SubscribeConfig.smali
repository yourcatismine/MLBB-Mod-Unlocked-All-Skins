.class public Lcom/ss/bytertc/engine/SubscribeConfig;
.super Ljava/lang/Object;
.source "SubscribeConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;
    }
.end annotation


# instance fields
.field public isScreen:Z

.field public subAudio:Z

.field public subVideo:Z

.field public sub_height:I

.field public sub_video_index:I

.field public sub_width:I

.field public svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

.field public videoIndex:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    sget-object v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    sget-object v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    if-eqz p1, :cond_0

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iget v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    iget-object v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iget v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iget v0, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iget p1, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    iput p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    :cond_0
    return-void
.end method

.method public constructor <init>(ZZZI)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    sget-object v2, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iput p4, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    sget-object p1, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iput v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    return-void
.end method

.method public constructor <init>(ZZZII)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    sget-object v2, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iput p4, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->convertFromInt(I)Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iput v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    return-void
.end method

.method public constructor <init>(ZZZIIIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    sget-object v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-object v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iput p4, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    invoke-static {p5}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->convertFromInt(I)Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iput p6, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iput p7, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iput p8, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    return-void
.end method

.method private static create(ZZZIIIII)Lcom/ss/bytertc/engine/SubscribeConfig;
    .locals 10

    new-instance v9, Lcom/ss/bytertc/engine/SubscribeConfig;

    move-object v0, v9

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/ss/bytertc/engine/SubscribeConfig;-><init>(ZZZIIIII)V

    return-object v9
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    check-cast p1, Lcom/ss/bytertc/engine/SubscribeConfig;

    iget-boolean v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iget-boolean v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iget-boolean v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iget-boolean v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    iget v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    iget-object v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iget v3, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iget p1, p1, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SubscribeConfig{isScreen="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", subVideo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", subAudio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", videoIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", svcLayer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sub_width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sub_height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sub_video_index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

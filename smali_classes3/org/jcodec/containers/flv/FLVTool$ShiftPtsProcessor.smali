.class public Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShiftPtsProcessor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor$Factory;
    }
.end annotation


# static fields
.field private static final FLAG_BY:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_WRAP_AROUND:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final HALF_WRAP_AROUND_VALUE:I = 0x40000000

.field private static final WRAP_AROUND_VALUE:J = 0x80000000L


# instance fields
.field private expectWrapAround:Z

.field private firstPtsSeen:Z

.field private prevPts:I

.field private ptsDelta:J

.field private savedTags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/flv/FLVTag;",
            ">;"
        }
    .end annotation
.end field

.field private shiftBy:Ljava/lang/Integer;

.field private shiftTo:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "to"

    const-string v2, "Shift first pts to this value, and all subsequent pts accordingly."

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "by"

    const-string v2, "Shift all pts by this value."

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_BY:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "wrap-around"

    const-string v2, "Expect wrap around of timestamps."

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_WRAP_AROUND:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>(ILjava/lang/Integer;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p3, Ljava/util/LinkedList;

    invoke-direct {p3}, Ljava/util/LinkedList;-><init>()V

    iput-object p3, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->savedTags:Ljava/util/List;

    iput p1, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftTo:I

    iput-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftBy:Ljava/lang/Integer;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->expectWrapAround:Z

    return-void
.end method

.method static synthetic access$200()Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_TO:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method

.method static synthetic access$300()Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_BY:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method

.method static synthetic access$400()Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->FLAG_WRAP_AROUND:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-object v0
.end method

.method private emptySavedTags(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->savedTags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->savedTags:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/flv/FLVTag;

    invoke-direct {p0, v0, p1}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->writePacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writePacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    int-to-long v0, v0

    iget-wide v2, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    add-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Preventing negative pts for tag @"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftBy:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    move-wide v0, v2

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftTo:I

    int-to-long v0, v0

    goto :goto_0

    :cond_1
    const-wide v2, 0x80000000L

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "PTS wrap around @"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPosition()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    int-to-long v2, v2

    sub-long v2, v0, v2

    iput-wide v2, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    :cond_2
    :goto_0
    long-to-int v1, v0

    invoke-virtual {p1, v1}, Lorg/jcodec/containers/flv/FLVTag;->setPts(I)V

    invoke-virtual {p2, p1}, Lorg/jcodec/containers/flv/FLVWriter;->addPacket(Lorg/jcodec/containers/flv/FLVTag;)V

    return-void
.end method


# virtual methods
.method public finish(Lorg/jcodec/containers/flv/FLVWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->emptySavedTags(Lorg/jcodec/containers/flv/FLVWriter;)V

    return-void
.end method

.method public hasOutput()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public processPacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/flv/FLVTag$Type;->VIDEO:Lorg/jcodec/containers/flv/FLVTag$Type;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag$VideoTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v0

    check-cast v0, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;

    invoke-virtual {v0}, Lorg/jcodec/containers/flv/FLVTag$AvcVideoTagHeader;->getAvcPacketType()B

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v1

    sget-object v4, Lorg/jcodec/containers/flv/FLVTag$Type;->AUDIO:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-ne v1, v4, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag$AudioTagHeader;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v1

    sget-object v4, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    if-ne v1, v4, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getTagHeader()Lorg/jcodec/containers/flv/FLVTag$TagHeader;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;

    invoke-virtual {v1}, Lorg/jcodec/containers/flv/FLVTag$AacAudioTagHeader;->getPacketType()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getType()Lorg/jcodec/containers/flv/FLVTag$Type;

    move-result-object v4

    sget-object v5, Lorg/jcodec/containers/flv/FLVTag$Type;->SCRIPT:Lorg/jcodec/containers/flv/FLVTag$Type;

    if-eq v4, v5, :cond_2

    if-nez v0, :cond_2

    if-nez v1, :cond_2

    const/4 v2, 0x1

    :cond_2
    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->expectWrapAround:Z

    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    iget v1, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->prevPts:I

    if-ge v0, v1, :cond_4

    int-to-long v0, v1

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v4

    int-to-long v4, v4

    sub-long/2addr v0, v4

    const-wide/32 v4, 0x40000000

    cmp-long v6, v0, v4

    if-lez v6, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wrap around detected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->prevPts:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    const/high16 v1, -0x40000000    # -2.0f

    if-ge v0, v1, :cond_3

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    const-wide v4, 0x100000000L

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    if-ltz v0, :cond_4

    iget-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    const-wide v4, 0x80000000L

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    :cond_4
    :goto_2
    if-eqz v2, :cond_5

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->prevPts:I

    :cond_5
    iget-boolean v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->firstPtsSeen:Z

    if-eqz v0, :cond_6

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->writePacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)V

    goto :goto_4

    :cond_6
    if-nez v2, :cond_7

    iget-object p2, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->savedTags:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftBy:Ljava/lang/Integer;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v2

    int-to-long v4, v2

    add-long/2addr v0, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gez v2, :cond_9

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v0

    neg-int v0, v0

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    goto :goto_3

    :cond_8
    iget v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->shiftTo:I

    invoke-virtual {p1}, Lorg/jcodec/containers/flv/FLVTag;->getPts()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->ptsDelta:J

    :cond_9
    :goto_3
    iput-boolean v3, p0, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->firstPtsSeen:Z

    invoke-direct {p0, p2}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->emptySavedTags(Lorg/jcodec/containers/flv/FLVWriter;)V

    invoke-direct {p0, p1, p2}, Lorg/jcodec/containers/flv/FLVTool$ShiftPtsProcessor;->writePacket(Lorg/jcodec/containers/flv/FLVTag;Lorg/jcodec/containers/flv/FLVWriter;)V

    :goto_4
    return v3
.end method

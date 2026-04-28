.class Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;
.super Lorg/jcodec/containers/mps/MTSUtils$TSReader;
.source "MTSMediaInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/codecs/mpeg12/MTSMediaInfo;->getMediaInfo(Ljava/io/File;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private pmtBuffer:Ljava/nio/ByteBuffer;

.field private pmtDone:Z

.field private pmtPid:I

.field final synthetic this$0:Lorg/jcodec/codecs/mpeg12/MTSMediaInfo;

.field final synthetic val$pids:Ljava/util/Map;

.field final synthetic val$pmtSections:Ljava/util/List;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/jcodec/codecs/mpeg12/MTSMediaInfo;ZLjava/util/List;Ljava/util/Map;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->this$0:Lorg/jcodec/codecs/mpeg12/MTSMediaInfo;

    iput-object p3, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pmtSections:Ljava/util/List;

    iput-object p4, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    iput-object p5, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$result:Ljava/util/List;

    invoke-direct {p0, p2}, Lorg/jcodec/containers/mps/MTSUtils$TSReader;-><init>(Z)V

    const/4 p1, -0x1

    iput p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtPid:I

    return-void
.end method


# virtual methods
.method protected onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z
    .locals 1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    invoke-static {p3}, Lorg/jcodec/containers/mps/MTSUtils;->parsePAT(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtPid:I

    goto/16 :goto_2

    :cond_0
    iget p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtPid:I

    const/4 p7, 0x0

    if-ne p1, p6, :cond_6

    iget-boolean p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtDone:Z

    if-nez p6, :cond_6

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    if-nez p1, :cond_1

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0x3ff

    add-int/lit8 p1, p1, 0x3

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p4

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p5

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {p1, p3, p4}, Lorg/jcodec/common/io/NIOUtils;->writeL(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;I)V

    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/containers/mps/MTSUtils;->parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;

    move-result-object p1

    iget-object p3, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pmtSections:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lorg/jcodec/containers/mps/psi/PMTSection;->getStreams()[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p3

    const/4 p4, 0x0

    :goto_1
    array-length p5, p3

    if-ge p4, p5, :cond_4

    aget-object p5, p3, p4

    iget-object p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-virtual {p5}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p6, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_3

    iget-object p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-virtual {p5}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    new-instance v0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;-><init>()V

    invoke-interface {p6, p5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lorg/jcodec/containers/mps/psi/PMTSection;->getSectionNumber()I

    move-result p3

    invoke-virtual {p1}, Lorg/jcodec/containers/mps/psi/PMTSection;->getLastSectionNumber()I

    move-result p1

    if-ne p3, p1, :cond_5

    const/4 p7, 0x1

    :cond_5
    iput-boolean p7, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtDone:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->pmtBuffer:Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_6
    iget-object p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p6, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_7

    :try_start_0
    iget-object p6, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;

    invoke-virtual {p6, p3, p4, p5}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->analyseBuffer(Ljava/nio/ByteBuffer;J)V
    :try_end_0
    .catch Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MediaInfoDone; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    iget-object p3, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$result:Ljava/util/List;

    iget-object p4, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {p4, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;

    invoke-virtual {p4}, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;->getInfos()Ljava/util/List;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object p3, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/MTSMediaInfo$1;->val$pids:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_7

    return p7

    :cond_7
    :goto_2
    return p2
.end method

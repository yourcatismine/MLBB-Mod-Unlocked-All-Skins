.class Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;
.super Lorg/jcodec/containers/mps/MTSUtils$TSReader;
.source "MTSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MTSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PMTExtractor"
.end annotation


# instance fields
.field private pmt:Lorg/jcodec/containers/mps/psi/PMTSection;

.field private pmtGuid:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MTSUtils$TSReader;-><init>(Z)V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->pmtGuid:I

    return-void
.end method


# virtual methods
.method public getPmt()Lorg/jcodec/containers/mps/psi/PMTSection;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->pmt:Lorg/jcodec/containers/mps/psi/PMTSection;

    return-object v0
.end method

.method public onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z
    .locals 0

    if-nez p1, :cond_0

    invoke-static {p3}, Lorg/jcodec/containers/mps/MTSUtils;->parsePAT(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->pmtGuid:I

    goto :goto_0

    :cond_0
    iget p2, p0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->pmtGuid:I

    const/4 p4, -0x1

    if-eq p2, p4, :cond_1

    if-ne p1, p2, :cond_1

    invoke-static {p3}, Lorg/jcodec/containers/mps/MTSUtils;->parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSUtils$PMTExtractor;->pmt:Lorg/jcodec/containers/mps/psi/PMTSection;

    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

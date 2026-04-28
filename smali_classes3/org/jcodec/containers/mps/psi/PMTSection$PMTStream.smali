.class public Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;
.super Ljava/lang/Object;
.source "PMTSection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/psi/PMTSection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PMTStream"
.end annotation


# instance fields
.field private descriptors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private pid:I

.field private streamType:Lorg/jcodec/containers/mps/MTSStreamType;

.field private streamTypeTag:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->streamTypeTag:I

    iput p2, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->pid:I

    iput-object p3, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->descriptors:Ljava/util/List;

    invoke-static {p1}, Lorg/jcodec/containers/mps/MTSStreamType;->fromTag(I)Lorg/jcodec/containers/mps/MTSStreamType;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->streamType:Lorg/jcodec/containers/mps/MTSStreamType;

    return-void
.end method


# virtual methods
.method public getDesctiptors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->descriptors:Ljava/util/List;

    return-object v0
.end method

.method public getPid()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->pid:I

    return v0
.end method

.method public getStreamType()Lorg/jcodec/containers/mps/MTSStreamType;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->streamType:Lorg/jcodec/containers/mps/MTSStreamType;

    return-object v0
.end method

.method public getStreamTypeTag()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->streamTypeTag:I

    return v0
.end method

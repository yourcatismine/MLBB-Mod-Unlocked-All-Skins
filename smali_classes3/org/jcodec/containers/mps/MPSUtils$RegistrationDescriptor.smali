.class public Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;
.super Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;
.source "MPSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RegistrationDescriptor"
.end annotation


# instance fields
.field private additionalFormatIdentifiers:Lorg/jcodec/common/IntArrayList;

.field private formatIdentifier:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;-><init>()V

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;->additionalFormatIdentifiers:Lorg/jcodec/common/IntArrayList;

    return-void
.end method


# virtual methods
.method public getAdditionalFormatIdentifiers()Lorg/jcodec/common/IntArrayList;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;->additionalFormatIdentifiers:Lorg/jcodec/common/IntArrayList;

    return-object v0
.end method

.method public getFormatIdentifier()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;->formatIdentifier:I

    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 2

    invoke-super {p0, p1}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;->parse(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;->formatIdentifier:I

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSUtils$RegistrationDescriptor;->additionalFormatIdentifiers:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.class public Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;
.super Lcom/ss/bytertc/engine/video/VideoFrame;
.source "DirectBufferVideoFrame.java"


# instance fields
.field private colorSpace:Lcom/ss/bytertc/engine/data/ColorSpace;

.field private dataOfPlanes:[Ljava/nio/ByteBuffer;

.field private eglContext:Landroid/opengl/EGLContext;

.field private externalDataInfo:Ljava/nio/ByteBuffer;

.field private frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

.field private height:I

.field private pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

.field private rotation:Lcom/ss/bytertc/engine/data/VideoRotation;

.field private strideOfPlanes:[I

.field private supplementaryInfo:Ljava/nio/ByteBuffer;

.field private textureID:I

.field private textureMatrix:[F

.field private timestampUs:J

.field private width:I


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)V
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->colorSpace:Lcom/ss/bytertc/engine/data/ColorSpace;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureID:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureMatrix:[F

    iput-object v1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    sget-object v1, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame$1;->$SwitchMap$com$ss$bytertc$engine$data$VideoPixelFormat:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    const/4 v0, 0x3

    :goto_0
    new-array p1, v0, [Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    new-array p1, v0, [I

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->strideOfPlanes:[I

    return-void
.end method

.method private convert2DirectBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    return-object v0
.end method


# virtual methods
.method public getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->colorSpace:Lcom/ss/bytertc/engine/data/ColorSpace;

    return-object v0
.end method

.method public getEGLContext()Landroid/opengl/EGLContext;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    return-object v0
.end method

.method public getExternalDataInfo()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->externalDataInfo:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->height:I

    return v0
.end method

.method public getNumberOfPlanes()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    array-length v0, v0

    return v0
.end method

.method public getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->pixelFormat:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    return-object v0
.end method

.method public getPlaneData(I)Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getPlaneLineSize(I)I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->strideOfPlanes:[I

    aget p1, v0, p1

    return p1
.end method

.method public getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->rotation:Lcom/ss/bytertc/engine/data/VideoRotation;

    return-object v0
.end method

.method public getSupplementaryInfo()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->supplementaryInfo:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getTextureID()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureID:I

    return v0
.end method

.method public getTextureMatrix()[F
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureMatrix:[F

    return-object v0
.end method

.method public getTimeStampUs()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->timestampUs:J

    return-wide v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->width:I

    return v0
.end method

.method public setColorSpace(Lcom/ss/bytertc/engine/data/ColorSpace;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->colorSpace:Lcom/ss/bytertc/engine/data/ColorSpace;

    return-void
.end method

.method public setEGLContext(Landroid/opengl/EGLContext;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->eglContext:Landroid/opengl/EGLContext;

    return-void
.end method

.method public setExternalDataInfo(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->convert2DirectBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->externalDataInfo:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->height:I

    return-void
.end method

.method public setPlaneData(ILjava/nio/ByteBuffer;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    array-length v0, v0

    if-lt p1, v0, :cond_1

    return-void

    :cond_1
    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->convert2DirectBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    aput-object p2, v0, p1

    return-void
.end method

.method public setPlaneStride(II)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->dataOfPlanes:[Ljava/nio/ByteBuffer;

    array-length v0, v0

    if-lt p1, v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->strideOfPlanes:[I

    aput p2, v0, p1

    return-void
.end method

.method public setReleaseCallback(Ljava/lang/Runnable;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->setReleaseCallback(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setRotation(Lcom/ss/bytertc/engine/data/VideoRotation;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->rotation:Lcom/ss/bytertc/engine/data/VideoRotation;

    return-void
.end method

.method public setSupplementaryInfo(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->convert2DirectBuffer(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->supplementaryInfo:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setTextureID(I)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->frameType:Lcom/ss/bytertc/engine/data/VideoFrameType;

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureID:I

    return-void
.end method

.method public setTextureMatrix([F)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->textureMatrix:[F

    return-void
.end method

.method public setTimeStampUs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->timestampUs:J

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->width:I

    return-void
.end method

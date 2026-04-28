.class public Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;
.super Ljava/lang/Object;
.source "WebrtcTextureBufferWrapper.java"

# interfaces
.implements Lcom/ss/bytertc/engine/video/ITextureBuffer;
.implements Lorg/webrtc/VideoFrame$TextureBuffer;


# instance fields
.field webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;


# direct methods
.method public constructor <init>(Lorg/webrtc/TextureBufferImpl;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    return-void
.end method


# virtual methods
.method public cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/webrtc/TextureBufferImpl;->cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    return-object p1
.end method

.method public cropAndScaleWithFilter(IIIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lorg/webrtc/TextureBufferImpl;->cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic getBufferType()I
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$TextureBuffer$-CC;->$default$getBufferType(Lorg/webrtc/VideoFrame$TextureBuffer;)I

    move-result v0

    return v0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getHeight()I

    move-result v0

    return v0
.end method

.method public getScaleFilter()Lorg/webrtc/FilterType;
    .locals 1

    sget-object v0, Lorg/webrtc/FilterType;->Origin:Lorg/webrtc/FilterType;

    return-object v0
.end method

.method public getTextureId()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getTextureId()I

    move-result v0

    return v0
.end method

.method public getTransformMatrix()Landroid/graphics/Matrix;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getTransformMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    sget-object v0, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    move-result-object v0

    return-object v0
.end method

.method public getTypeGlTarget()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->getGlTarget()I

    move-result v0

    return v0
.end method

.method public getUnscaledHeight()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getUnscaledHeight()I

    move-result v0

    return v0
.end method

.method public getUnscaledWidth()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getUnscaledWidth()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getWidth()I

    move-result v0

    return v0
.end method

.method public nativeGetTransFormMatrix()[F
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->getTransformMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-static {v0}, Lorg/webrtc/RendererCommon;->convertMatrixFromAndroidGraphicsMatrix(Landroid/graphics/Matrix;)[F

    move-result-object v0

    return-object v0
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->release()V

    return-void
.end method

.method public retain()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->retain()V

    return-void
.end method

.method public scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/webrtc/TextureBufferImpl;->scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    return-object p1
.end method

.method public toI420()Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/WebrtcTextureBufferWrapper;->webrtcTextureBuffer:Lorg/webrtc/TextureBufferImpl;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/webrtc/TextureBufferImpl;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic toNV12()Lorg/webrtc/VideoFrame$NV12Buffer;
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$Buffer$-CC;->$default$toNV12(Lorg/webrtc/VideoFrame$Buffer;)Lorg/webrtc/VideoFrame$NV12Buffer;

    move-result-object v0

    return-object v0
.end method

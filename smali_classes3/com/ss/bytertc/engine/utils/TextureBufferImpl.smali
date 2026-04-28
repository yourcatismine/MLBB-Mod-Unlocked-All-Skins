.class public Lcom/ss/bytertc/engine/utils/TextureBufferImpl;
.super Ljava/lang/Object;
.source "TextureBufferImpl.java"

# interfaces
.implements Lorg/webrtc/VideoFrame$TextureBuffer;
.implements Lcom/ss/bytertc/engine/utils/EglContextCarrier;
.implements Lcom/ss/bytertc/engine/video/ITextureBuffer;


# instance fields
.field private final height:I

.field private final id:I

.field private mEglBaseContext:Lorg/webrtc/EglBase$Context;

.field private refCount:I

.field private final refCountLock:Ljava/lang/Object;

.field private final releaseCallback:Ljava/lang/Runnable;

.field private scaleFilter:Lorg/webrtc/FilterType;

.field private final textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field private final transformMatrix:Landroid/graphics/Matrix;

.field private final type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

.field private final width:I

.field private yuvImage:Landroid/graphics/YuvImage;


# direct methods
.method public constructor <init>(IIIILcom/ss/bytertc/engine/utils/TextureHelper;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCountLock:Ljava/lang/Object;

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    sget-object p1, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->getGlTarget()I

    move-result p1

    if-ne p3, p1, :cond_0

    sget-object p1, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->OES:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    :goto_0
    iput p4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Matrix;->reset()V

    iput-object p5, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance p1, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;

    invoke-direct {p1, p0, p5, p4}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;-><init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;Lcom/ss/bytertc/engine/utils/TextureHelper;I)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->releaseCallback:Ljava/lang/Runnable;

    const/4 p1, 0x1

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    return-void
.end method

.method public constructor <init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCountLock:Ljava/lang/Object;

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iput p4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    iput-object p5, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    iput-object p6, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput-object p7, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->releaseCallback:Ljava/lang/Runnable;

    const/4 p1, 0x1

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    return-void
.end method


# virtual methods
.method public cropAndScale(IIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 9

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->retain()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iget v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    add-int/2addr p2, p4

    sub-int p2, v1, p2

    int-to-float p1, p1

    iget v2, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    int-to-float p2, p2

    int-to-float v1, v1

    div-float/2addr p2, v1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    int-to-float p1, p3

    iget p2, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    int-to-float p2, p4

    iget p3, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    int-to-float p3, p3

    div-float/2addr p2, p3

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->scaleFilter:Lorg/webrtc/FilterType;

    new-instance v6, Landroid/graphics/Matrix;

    iget-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    invoke-direct {v6, p1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    invoke-virtual {v6, v0}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    new-instance p1, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    iget-object v4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iget v5, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    iget-object v7, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v8, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$2;

    invoke-direct {v8, p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$2;-><init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;)V

    move-object v1, p1

    move v2, p5

    move v3, p6

    invoke-direct/range {v1 .. v8}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    return-object p1
.end method

.method public cropAndScaleWithFilter(IIIIIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 11

    move-object v0, p0

    move v1, p4

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iget v3, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    add-int v4, p2, v1

    sub-int v4, v3, v4

    move v5, p1

    int-to-float v5, v5

    iget v6, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    int-to-float v4, v4

    int-to-float v3, v3

    div-float/2addr v4, v3

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    move v3, p3

    int-to-float v3, v3

    iget v4, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v1, v1

    iget v4, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Matrix;->preScale(FF)Z

    invoke-static/range {p7 .. p7}, Lorg/webrtc/FilterType;->fromValue(I)Lorg/webrtc/FilterType;

    move-result-object v1

    iput-object v1, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->scaleFilter:Lorg/webrtc/FilterType;

    new-instance v8, Landroid/graphics/Matrix;

    iget-object v1, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    invoke-direct {v8, v1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    invoke-virtual {v8, v2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    new-instance v1, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    iget-object v6, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iget v7, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    iget-object v9, v0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v10, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$3;

    invoke-direct {v10, p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$3;-><init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;)V

    move-object v3, v1

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-direct/range {v3 .. v10}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    return-object v1
.end method

.method public synthetic getBufferType()I
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$TextureBuffer$-CC;->$default$getBufferType(Lorg/webrtc/VideoFrame$TextureBuffer;)I

    move-result v0

    return v0
.end method

.method public getEglBaseContext()Lorg/webrtc/EglBase$Context;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->mEglBaseContext:Lorg/webrtc/EglBase$Context;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    return v0
.end method

.method public getNativeEglContext()J
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->getNativeEglContext()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getScaleFilter()Lorg/webrtc/FilterType;
    .locals 1

    sget-object v0, Lorg/webrtc/FilterType;->Origin:Lorg/webrtc/FilterType;

    return-object v0
.end method

.method public getTextureHelper()Lcom/ss/bytertc/engine/utils/TextureHelper;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    return-object v0
.end method

.method public getTextureId()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    return v0
.end method

.method public getTransformMatrix()Landroid/graphics/Matrix;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getType()Lorg/webrtc/VideoFrame$TextureBuffer$Type;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    return-object v0
.end method

.method public getTypeGlTarget()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->getGlTarget()I

    move-result v0

    return v0
.end method

.method public getUnscaledHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    return v0
.end method

.method public getUnscaledWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    return v0
.end method

.method public nativeGetTransFormMatrix()[F
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->transformMatrix:Landroid/graphics/Matrix;

    invoke-static {v0}, Lorg/webrtc/RendererCommon;->convertMatrixFromAndroidGraphicsMatrix(Landroid/graphics/Matrix;)[F

    move-result-object v0

    return-object v0
.end method

.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCountLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->releaseCallback:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public retain()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCountLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->refCount:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public saveMyBitmap(Ljava/lang/String;[BII)V
    .locals 6

    const-string/jumbo p3, "texturebuffer"

    const-string/jumbo p4, "saveMyBitmap"

    invoke-static {p3, p4}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p3}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    new-instance p3, Landroid/graphics/YuvImage;

    const/16 v2, 0x11

    iget v3, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    iget v4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    const/4 v5, 0x0

    move-object v0, p3

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Landroid/graphics/YuvImage;-><init>([BIII[I)V

    :try_start_2
    new-instance p2, Landroid/graphics/Rect;

    iget p4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->width:I

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->height:I

    const/4 v1, 0x0

    invoke-direct {p2, v1, v1, p4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 p4, 0x32

    invoke-virtual {p3, p2, p4, p1}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_1

    :catch_3
    move-exception p2

    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_2

    :catch_4
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public scaleAndFill(IIII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 8

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getWidth()I

    move-result v0

    mul-int v0, v0, p2

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getHeight()I

    move-result v1

    div-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getHeight()I

    move-result v1

    mul-int v1, v1, p1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getWidth()I

    move-result v2

    div-int/2addr v1, v2

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    int-to-float v2, v1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v5, v0, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    add-int/2addr p4, v1

    sub-int p4, p2, p4

    div-int/2addr p3, p1

    int-to-float p3, p3

    div-int/2addr p4, p2

    int-to-float p4, p4

    invoke-virtual {v5, p3, p4}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    new-instance p3, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    iget-object v3, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->type:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iget v4, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->id:I

    iget-object v6, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v7, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$4;

    invoke-direct {v7, p0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$4;-><init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;)V

    move-object v0, p3

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Lcom/ss/bytertc/engine/utils/TextureHelper;Ljava/lang/Runnable;)V

    return-object p3
.end method

.method public setEglBaseContext(Lorg/webrtc/EglBase$Context;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->mEglBaseContext:Lorg/webrtc/EglBase$Context;

    return-void
.end method

.method public setTransFormMatrix([F)V
    .locals 0

    invoke-static {p1}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    return-void
.end method

.method public toI420()Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-virtual {v0, p0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->textureToYuv(Lorg/webrtc/VideoFrame$TextureBuffer;)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic toNV12()Lorg/webrtc/VideoFrame$NV12Buffer;
    .locals 1

    invoke-static {p0}, Lorg/webrtc/VideoFrame$Buffer$-CC;->$default$toNV12(Lorg/webrtc/VideoFrame$Buffer;)Lorg/webrtc/VideoFrame$NV12Buffer;

    move-result-object v0

    return-object v0
.end method

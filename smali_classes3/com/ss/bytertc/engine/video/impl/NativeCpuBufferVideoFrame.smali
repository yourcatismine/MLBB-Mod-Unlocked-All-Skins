.class public Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;
.super Lcom/ss/bytertc/engine/video/VideoFrame;
.source "NativeCpuBufferVideoFrame.java"


# instance fields
.field private nativeHandle:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/video/VideoFrame;-><init>()V

    iput-wide p1, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    new-instance p1, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;)V

    invoke-virtual {p0, p1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->setReleaseCallback(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static native nativeFreeVideoFrame(J)V
.end method

.method private static native nativeGetColorSpace(J)Lcom/ss/bytertc/engine/data/ColorSpace;
.end method

.method private static native nativeGetExternalDataInfo(J)Ljava/nio/ByteBuffer;
.end method

.method private static native nativeGetHeight(J)I
.end method

.method private static native nativeGetNumberOfPlanes(J)I
.end method

.method private static native nativeGetPixelFormat(J)Lcom/ss/bytertc/engine/data/VideoPixelFormat;
.end method

.method private static native nativeGetPlaneData(JI)Ljava/nio/ByteBuffer;
.end method

.method private static native nativeGetPlaneLineSize(JI)I
.end method

.method private static native nativeGetRotation(J)Lcom/ss/bytertc/engine/data/VideoRotation;
.end method

.method private static native nativeGetSupplementaryInfo(J)Ljava/nio/ByteBuffer;
.end method

.method private static native nativeGetTimeStampUs(J)J
.end method

.method private static native nativeGetVideoFrameType(J)Lcom/ss/bytertc/engine/data/VideoFrameType;
.end method

.method private static native nativeGetWidth(J)I
.end method


# virtual methods
.method public getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetColorSpace(J)Lcom/ss/bytertc/engine/data/ColorSpace;

    move-result-object v0

    return-object v0
.end method

.method public getEGLContext()Landroid/opengl/EGLContext;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getExternalDataInfo()Ljava/nio/ByteBuffer;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetExternalDataInfo(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetVideoFrameType(J)Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetHeight(J)I

    move-result v0

    return v0
.end method

.method public getNumberOfPlanes()I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetNumberOfPlanes(J)I

    move-result v0

    return v0
.end method

.method public getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetPixelFormat(J)Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    return-object v0
.end method

.method public getPlaneData(I)Ljava/nio/ByteBuffer;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetPlaneData(JI)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getPlaneLineSize(I)I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetPlaneLineSize(JI)I

    move-result p1

    return p1
.end method

.method public getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetRotation(J)Lcom/ss/bytertc/engine/data/VideoRotation;

    move-result-object v0

    return-object v0
.end method

.method public getSupplementaryInfo()Ljava/nio/ByteBuffer;
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetSupplementaryInfo(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getTextureID()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTextureMatrix()[F
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [F

    return-object v0
.end method

.method public getTimeStampUs()J
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-wide v2

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetTimeStampUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getWidth()I
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeGetWidth(J)I

    move-result v0

    return v0
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-video-impl-NativeCpuBufferVideoFrame()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeFreeVideoFrame(J)V

    iput-wide v2, p0, Lcom/ss/bytertc/engine/video/impl/NativeCpuBufferVideoFrame;->nativeHandle:J

    :cond_0
    return-void
.end method

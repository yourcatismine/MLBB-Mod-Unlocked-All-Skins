.class public Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
.super Ljava/lang/Object;
.source "GLTextureVideoFrameBuilder.java"


# instance fields
.field private final frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-direct {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;-><init>(Lcom/ss/bytertc/engine/data/VideoPixelFormat;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    return-void
.end method


# virtual methods
.method public build()Lcom/ss/bytertc/engine/video/VideoFrame;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    return-object v0
.end method

.method public setColorSpace(Lcom/ss/bytertc/engine/data/ColorSpace;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setColorSpace(Lcom/ss/bytertc/engine/data/ColorSpace;)V

    return-object p0
.end method

.method public setEGLContext(Landroid/opengl/EGLContext;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setEGLContext(Landroid/opengl/EGLContext;)V

    return-object p0
.end method

.method public setExternalDataInfo(Ljava/nio/ByteBuffer;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setExternalDataInfo(Ljava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public setHeight(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setHeight(I)V

    return-object p0
.end method

.method public setReleaseCallback(Ljava/lang/Runnable;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setReleaseCallback(Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public setRotation(Lcom/ss/bytertc/engine/data/VideoRotation;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setRotation(Lcom/ss/bytertc/engine/data/VideoRotation;)V

    return-object p0
.end method

.method public setSupplementaryInfo(Ljava/nio/ByteBuffer;)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setSupplementaryInfo(Ljava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public setTextureID(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setTextureID(I)V

    return-object p0
.end method

.method public setTextureMatrix([F)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setTextureMatrix([F)V

    return-object p0
.end method

.method public setTimeStampUs(J)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1, p2}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setTimeStampUs(J)V

    return-object p0
.end method

.method public setWidth(I)Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/builder/GLTextureVideoFrameBuilder;->frame:Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/video/impl/DirectBufferVideoFrame;->setWidth(I)V

    return-object p0
.end method

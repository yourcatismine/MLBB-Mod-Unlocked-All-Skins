.class public abstract Lcom/ss/bytertc/engine/video/IVideoProcessor;
.super Ljava/lang/Object;
.source "IVideoProcessor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGLEnvInitiated()V
    .locals 0

    return-void
.end method

.method public onGLEnvRelease()V
    .locals 0

    return-void
.end method

.method public abstract processVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lcom/ss/bytertc/engine/video/VideoFrame;
.end method

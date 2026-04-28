.class Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;
.super Ljava/lang/Object;
.source "RTCVideoProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TextureHelperRef"
.end annotation


# instance fields
.field mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field private refCount:I


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureHelper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    const/4 p1, 0x1

    iput p1, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->refCount:I

    return-void
.end method

.method static create(IILorg/webrtc/EglBase;)Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;
    .locals 1

    const-string v0, "RTCVideoProcessorTextureHelper"

    invoke-interface {p2}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p2

    invoke-static {v0, p2, p0, p1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;II)Lcom/ss/bytertc/engine/utils/TextureHelper;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p1, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;

    invoke-direct {p1, p0}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;-><init>(Lcom/ss/bytertc/engine/utils/TextureHelper;)V

    return-object p1
.end method


# virtual methods
.method public release()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->refCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->refCount:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->dispose()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->mTextureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public retain()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->refCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor$TextureHelperRef;->refCount:I

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

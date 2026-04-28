.class Lcom/ss/bytertc/engine/utils/TextureHelper$3;
.super Ljava/lang/Object;
.source "TextureHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/TextureHelper;->textureToYuv(Lorg/webrtc/VideoFrame$TextureBuffer;)Lorg/webrtc/VideoFrame$I420Buffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field final synthetic val$result:[Lorg/webrtc/VideoFrame$I420Buffer;

.field final synthetic val$textureBuffer:Lorg/webrtc/VideoFrame$TextureBuffer;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureHelper;[Lorg/webrtc/VideoFrame$I420Buffer;Lorg/webrtc/VideoFrame$TextureBuffer;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->val$result:[Lorg/webrtc/VideoFrame$I420Buffer;

    iput-object p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->val$textureBuffer:Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$702(Lcom/ss/bytertc/engine/utils/TextureHelper;Z)Z

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$800(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/YuvConverter;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v1, Lorg/webrtc/YuvConverter;

    invoke-direct {v1}, Lorg/webrtc/YuvConverter;-><init>()V

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$802(Lcom/ss/bytertc/engine/utils/TextureHelper;Lorg/webrtc/YuvConverter;)Lorg/webrtc/YuvConverter;

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v1, Lorg/webrtc/GlRectDrawer;

    invoke-direct {v1}, Lorg/webrtc/GlRectDrawer;-><init>()V

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$002(Lcom/ss/bytertc/engine/utils/TextureHelper;Lorg/webrtc/GlRectDrawer;)Lorg/webrtc/GlRectDrawer;

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->val$result:[Lorg/webrtc/VideoFrame$I420Buffer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$800(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/YuvConverter;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->val$textureBuffer:Lorg/webrtc/VideoFrame$TextureBuffer;

    invoke-virtual {v1, v2}, Lorg/webrtc/YuvConverter;->convert(Lorg/webrtc/VideoFrame$TextureBuffer;)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0, v2}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$702(Lcom/ss/bytertc/engine/utils/TextureHelper;Z)Z

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$900(Lcom/ss/bytertc/engine/utils/TextureHelper;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$1000(Lcom/ss/bytertc/engine/utils/TextureHelper;)V

    :cond_2
    return-void
.end method

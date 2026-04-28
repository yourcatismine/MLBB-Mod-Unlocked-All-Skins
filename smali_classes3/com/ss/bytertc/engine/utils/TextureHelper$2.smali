.class Lcom/ss/bytertc/engine/utils/TextureHelper$2;
.super Ljava/lang/Object;
.source "TextureHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/TextureHelper;->yuvToTexture(Lorg/webrtc/VideoFrame$I420Buffer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field final synthetic val$i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

.field final synthetic val$targetTextureId:I


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureHelper;ILorg/webrtc/VideoFrame$I420Buffer;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->val$targetTextureId:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->val$i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$500(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "TextureHelper construct"

    invoke-static {v0}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$100(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v0

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v0, 0x8ce0

    iget v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->val$targetTextureId:I

    const/16 v3, 0xde1

    const/4 v4, 0x0

    invoke-static {v1, v0, v3, v2, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$500(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    move-result-object v0

    iget-object v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->val$i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    invoke-virtual {v0, v2}, Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;->uploadFromBuffer(Lorg/webrtc/VideoFrame$I420Buffer;)[I

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v5

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$500(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper$YuvUploader;->getYuvTextures()[I

    move-result-object v6

    invoke-static {}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$600()[F

    move-result-object v7

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v8

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v12

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$2;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v13

    invoke-virtual/range {v5 .. v13}, Lorg/webrtc/GlRectDrawer;->drawYuv([I[FIIIIII)V

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    const-string v0, "TextureHelper drawTexture"

    invoke-static {v0}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mTextureDrawer and mYuvUploader can not null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

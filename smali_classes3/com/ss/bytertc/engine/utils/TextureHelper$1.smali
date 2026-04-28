.class Lcom/ss/bytertc/engine/utils/TextureHelper$1;
.super Ljava/lang/Object;
.source "TextureHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/TextureHelper;->drawTexture(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field final synthetic val$srcTextureId:I

.field final synthetic val$targetTextureId:I

.field final synthetic val$textureType:I


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureHelper;III)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$targetTextureId:I

    iput p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$textureType:I

    iput p4, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$srcTextureId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    new-instance v1, Lorg/webrtc/GlRectDrawer;

    invoke-direct {v1}, Lorg/webrtc/GlRectDrawer;-><init>()V

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$002(Lcom/ss/bytertc/engine/utils/TextureHelper;Lorg/webrtc/GlRectDrawer;)Lorg/webrtc/GlRectDrawer;

    :cond_0
    const-string v0, "TextureHelper construct"

    invoke-static {v0}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$100(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v0

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v0, 0x8ce0

    iget v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$targetTextureId:I

    const/16 v3, 0xde1

    const/4 v4, 0x0

    invoke-static {v1, v0, v3, v2, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$textureType:I

    const/16 v2, 0xa

    if-eq v0, v2, :cond_2

    const/16 v2, 0xb

    if-eq v0, v2, :cond_1

    const-string v0, "TextureHelper"

    const-string v2, "draw texture type error"

    invoke-static {v0, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v5

    iget v6, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$srcTextureId:I

    invoke-static {}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$200()[F

    move-result-object v7

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v8

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v12

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v13

    invoke-virtual/range {v5 .. v13}, Lorg/webrtc/GlRectDrawer;->drawOes(I[FIIIIII)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$000(Lcom/ss/bytertc/engine/utils/TextureHelper;)Lorg/webrtc/GlRectDrawer;

    move-result-object v5

    iget v6, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->val$srcTextureId:I

    invoke-static {}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$200()[F

    move-result-object v7

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v8

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$300(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v12

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->access$400(Lcom/ss/bytertc/engine/utils/TextureHelper;)I

    move-result v13

    invoke-virtual/range {v5 .. v13}, Lorg/webrtc/GlRectDrawer;->drawRgb(I[FIIIIII)V

    :goto_0
    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    const-string v0, "TextureHelper drawTexture"

    invoke-static {v0}, Lorg/webrtc/GlUtil;->checkNoGLES2Error(Ljava/lang/String;)V

    return-void
.end method

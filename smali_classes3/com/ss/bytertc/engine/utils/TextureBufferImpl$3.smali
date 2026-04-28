.class Lcom/ss/bytertc/engine/utils/TextureBufferImpl$3;
.super Ljava/lang/Object;
.source "TextureBufferImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->cropAndScaleWithFilter(IIIIIII)Lorg/webrtc/VideoFrame$Buffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/utils/TextureBufferImpl;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$3;->this$0:Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/utils/TextureBufferImpl;->release()V

    return-void
.end method

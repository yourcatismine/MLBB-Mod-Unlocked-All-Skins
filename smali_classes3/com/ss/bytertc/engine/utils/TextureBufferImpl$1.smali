.class Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;
.super Ljava/lang/Object;
.source "TextureBufferImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/utils/TextureBufferImpl;-><init>(IIIILcom/ss/bytertc/engine/utils/TextureHelper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

.field final synthetic val$id:I

.field final synthetic val$textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/utils/TextureBufferImpl;Lcom/ss/bytertc/engine/utils/TextureHelper;I)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;->this$0:Lcom/ss/bytertc/engine/utils/TextureBufferImpl;

    iput-object p2, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;->val$textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput p3, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;->val$textureHelper:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iget v1, p0, Lcom/ss/bytertc/engine/utils/TextureBufferImpl$1;->val$id:I

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/TextureHelper;->releaseTextureID(I)V

    return-void
.end method

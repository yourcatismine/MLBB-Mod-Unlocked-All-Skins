.class public final synthetic Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/utils/TextureHelper;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iput p2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$1:I

    iput p3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$2:I

    iput p4, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$3:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$0:Lcom/ss/bytertc/engine/utils/TextureHelper;

    iget v1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$1:I

    iget v2, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$2:I

    iget v3, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda7;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/utils/TextureHelper;->lambda$generateTexture$6$com-ss-bytertc-engine-utils-TextureHelper(III)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

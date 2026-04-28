.class public final synthetic Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/utils/TextureHelper$$ExternalSyntheticLambda0;->f$0:I

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/TextureHelper;->lambda$releaseTextureID$5(I)V

    return-void
.end method

.class public final synthetic Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/utils/VideoFrameConverter;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    iput p2, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;->f$0:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    iget v1, p0, Lcom/ss/bytertc/engine/utils/VideoFrameConverter$$ExternalSyntheticLambda1;->f$1:I

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->lambda$convert2WebrtcTextureFrame$0$com-ss-bytertc-engine-utils-VideoFrameConverter(I)V

    return-void
.end method

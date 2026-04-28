.class public final synthetic Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$$ExternalSyntheticLambda2;->f$0:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;

    invoke-static {v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->lambda$convertToJavaI420Buffer$2(Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$ByteBufferHolder;)V

    return-void
.end method

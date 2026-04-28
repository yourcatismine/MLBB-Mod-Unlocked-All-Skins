.class public abstract Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;
.super Ljava/lang/Object;
.source "IExternalVideoEncoderEventHandler.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract OnRateUpdate(Lcom/ss/bytertc/engine/data/StreamIndex;III)V
.end method

.method public abstract OnRequestKeyFrame(Lcom/ss/bytertc/engine/data/StreamIndex;I)V
.end method

.method public abstract OnStart(Lcom/ss/bytertc/engine/data/StreamIndex;)V
.end method

.method public abstract OnStop(Lcom/ss/bytertc/engine/data/StreamIndex;)V
.end method

.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoteStreamSwitch"
.end annotation


# instance fields
.field public after_enable:Z

.field public after_video_index:I

.field public before_enable:Z

.field public before_video_index:I

.field public isScreen:Z

.field public reason:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

.field public uid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->uid:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->uid:Ljava/lang/String;

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->before_video_index:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->before_video_index:I

    iget v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->after_video_index:I

    iput v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->after_video_index:I

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->before_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->before_enable:Z

    iget-boolean v0, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->after_enable:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->after_enable:Z

    iget p1, p1, Lcom/ss/bytertc/engine/InternalRemoteStreamSwitch;->reason:I

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->getFallbackOrRecoverReason(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->reason:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    return-void
.end method

.method private getFallbackOrRecoverReason(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;
    .locals 0

    packed-switch p1, :pswitch_data_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_UNKNOWN:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_PUBLISH_RECOVER_BY_PERFORMANCE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_PUBLISH_RECOVER_BY_BANDWIDTH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_PUBLISH_FALLBACK_BY_PERFORMANCE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_3
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_PUBLISH_FALLBACK_BY_BANDWIDTH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_4
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_SUBSCRIBE_RECOVER_BY_PERFORMANCE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_5
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_SUBSCRIBE_RECOVER_BY_BANDWIDTH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_6
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_SUBSCRIBE_FALLBACK_BY_PERFORMANCE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    goto :goto_0

    :pswitch_7
    sget-object p1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;->FALLBACK_OR_RECOVER_REASON_SUBSCRIBE_FALLBACK_BY_BANDWIDTH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    :goto_0
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteStreamSwitch{uid=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', isScreen=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->isScreen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\', before_video_index=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->before_video_index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', after_video_index=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->after_video_index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\', before_enable=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->before_enable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\', after_enable=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->after_enable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\', reason=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteStreamSwitch;->reason:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$FallbackOrRecoverReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

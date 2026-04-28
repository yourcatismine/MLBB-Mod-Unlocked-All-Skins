.class public final synthetic Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/CameraCapturer;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/CameraCapturer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda6;->f$0:Lorg/webrtc/CameraCapturer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda6;->f$0:Lorg/webrtc/CameraCapturer;

    invoke-virtual {v0}, Lorg/webrtc/CameraCapturer;->lambda$turnOffFlashLight$2$org-webrtc-CameraCapturer()V

    return-void
.end method

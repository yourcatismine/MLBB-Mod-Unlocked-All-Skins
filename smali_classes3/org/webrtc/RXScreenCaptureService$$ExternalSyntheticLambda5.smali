.class public final synthetic Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/RXScreenCaptureService;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/RXScreenCaptureService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda5;->f$0:Lorg/webrtc/RXScreenCaptureService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXScreenCaptureService$$ExternalSyntheticLambda5;->f$0:Lorg/webrtc/RXScreenCaptureService;

    invoke-virtual {v0}, Lorg/webrtc/RXScreenCaptureService;->lambda$startAudioCapture$4$org-webrtc-RXScreenCaptureService()V

    return-void
.end method

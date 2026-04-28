.class public final synthetic Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/ScreenAudioCaptureAndroidManager;

.field public final synthetic f$1:Landroid/media/projection/MediaProjection;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager;Landroid/media/projection/MediaProjection;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;->f$0:Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    iput-object p2, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;->f$1:Landroid/media/projection/MediaProjection;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;->f$0:Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    iget-object v1, p0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$$ExternalSyntheticLambda2;->f$1:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;->lambda$startAudioCapture$0$org-webrtc-ScreenAudioCaptureAndroidManager(Landroid/media/projection/MediaProjection;)V

    return-void
.end method

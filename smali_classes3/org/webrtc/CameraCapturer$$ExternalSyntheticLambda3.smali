.class public final synthetic Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/CameraCapturer;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/CameraCapturer;ZLjava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/CameraCapturer;

    iput-boolean p2, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$1:Z

    iput-object p3, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/CameraCapturer;

    iget-boolean v1, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$1:Z

    iget-object v2, p0, Lorg/webrtc/CameraCapturer$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v1, v2}, Lorg/webrtc/CameraCapturer;->lambda$enableFollowGravity$6$org-webrtc-CameraCapturer(ZLjava/util/concurrent/atomic/AtomicInteger;)V

    return-void
.end method

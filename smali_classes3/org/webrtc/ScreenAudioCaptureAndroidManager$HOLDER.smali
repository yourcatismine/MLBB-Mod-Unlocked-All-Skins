.class final Lorg/webrtc/ScreenAudioCaptureAndroidManager$HOLDER;
.super Ljava/lang/Object;
.source "ScreenAudioCaptureAndroidManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/ScreenAudioCaptureAndroidManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HOLDER"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/webrtc/ScreenAudioCaptureAndroidManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/webrtc/ScreenAudioCaptureAndroidManager;-><init>(Lorg/webrtc/ScreenAudioCaptureAndroidManager$1;)V

    sput-object v0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$HOLDER;->INSTANCE:Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lorg/webrtc/ScreenAudioCaptureAndroidManager;
    .locals 1

    sget-object v0, Lorg/webrtc/ScreenAudioCaptureAndroidManager$HOLDER;->INSTANCE:Lorg/webrtc/ScreenAudioCaptureAndroidManager;

    return-object v0
.end method

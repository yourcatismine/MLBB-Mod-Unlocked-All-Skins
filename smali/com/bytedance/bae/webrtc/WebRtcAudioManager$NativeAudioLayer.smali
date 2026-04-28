.class final Lcom/bytedance/bae/webrtc/WebRtcAudioManager$NativeAudioLayer;
.super Ljava/lang/Object;
.source "WebRtcAudioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/WebRtcAudioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NativeAudioLayer"
.end annotation


# static fields
.field public static final kAndroidAAudioAudio:I = 0x8

.field public static final kAndroidJavaAudio:I = 0x5

.field public static final kAndroidJavaInputAndAAudioOutputAudio:I = 0x9

.field public static final kAndroidJavaInputAndOpenSLESOutputAudio:I = 0x7

.field public static final kAndroidOpenSLESAudio:I = 0x6

.field public static final kPlatformDefaultAudio:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

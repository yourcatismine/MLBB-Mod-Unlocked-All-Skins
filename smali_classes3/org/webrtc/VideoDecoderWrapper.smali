.class Lorg/webrtc/VideoDecoderWrapper;
.super Ljava/lang/Object;
.source "VideoDecoderWrapper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(JLorg/webrtc/VideoFrame;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/webrtc/VideoDecoderWrapper;->nativeOnDecodedFrame(JLorg/webrtc/VideoFrame;)V

    return-void
.end method

.method static synthetic access$100(JJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/webrtc/VideoDecoderWrapper;->nativeOnDecoderInited(JJ)V

    return-void
.end method

.method static synthetic access$200(JLorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/webrtc/VideoDecoderWrapper;->nativeOnMediaCodecStatus(JLorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V

    return-void
.end method

.method static createDecoderCallback(J)Lorg/webrtc/VideoDecoder$Callback;
    .locals 1

    new-instance v0, Lorg/webrtc/VideoDecoderWrapper$1;

    invoke-direct {v0, p0, p1}, Lorg/webrtc/VideoDecoderWrapper$1;-><init>(J)V

    return-object v0
.end method

.method private static native nativeOnDecodedFrame(JLorg/webrtc/VideoFrame;)V
.end method

.method private static native nativeOnDecoderInited(JJ)V
.end method

.method private static native nativeOnMediaCodecStatus(JLorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V
.end method

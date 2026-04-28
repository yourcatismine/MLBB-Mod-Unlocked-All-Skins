.class Lorg/webrtc/VideoDecoderWrapper$1;
.super Ljava/lang/Object;
.source "VideoDecoderWrapper.java"

# interfaces
.implements Lorg/webrtc/VideoDecoder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/webrtc/VideoDecoderWrapper;->createDecoderCallback(J)Lorg/webrtc/VideoDecoder$Callback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$nativeDecoder:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    iput-wide p1, p0, Lorg/webrtc/VideoDecoderWrapper$1;->val$nativeDecoder:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecodedFrame(Lorg/webrtc/VideoFrame;)V
    .locals 5

    iget-wide v0, p0, Lorg/webrtc/VideoDecoderWrapper$1;->val$nativeDecoder:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1}, Lorg/webrtc/VideoDecoderWrapper;->access$000(JLorg/webrtc/VideoFrame;)V

    :cond_0
    return-void
.end method

.method public onDecoderInited(J)V
    .locals 5

    iget-wide v0, p0, Lorg/webrtc/VideoDecoderWrapper$1;->val$nativeDecoder:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {v0, v1, p1, p2}, Lorg/webrtc/VideoDecoderWrapper;->access$100(JJ)V

    :cond_0
    return-void
.end method

.method public onMediaCodecStatus(Lorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V
    .locals 5

    iget-wide v0, p0, Lorg/webrtc/VideoDecoderWrapper$1;->val$nativeDecoder:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/webrtc/VideoDecoderWrapper$1;->val$nativeDecoder:J

    invoke-static {v0, v1, p1, p2}, Lorg/webrtc/VideoDecoderWrapper;->access$200(JLorg/webrtc/VideoCodecStatus;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

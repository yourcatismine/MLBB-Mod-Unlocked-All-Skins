.class public Lorg/webrtc/VideoEncoder$CodecSpecificInfo;
.super Ljava/lang/Object;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CodecSpecificInfo"
.end annotation


# instance fields
.field public codec_standard:Lorg/webrtc/RXVideoCodecStandard;


# direct methods
.method public constructor <init>(Lorg/webrtc/RXVideoCodecStandard;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoEncoder$CodecSpecificInfo;->codec_standard:Lorg/webrtc/RXVideoCodecStandard;

    return-void
.end method

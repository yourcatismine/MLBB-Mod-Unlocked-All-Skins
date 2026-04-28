.class Lorg/jcodec/api/transcode/SinkImpl$RawAudioEncoder;
.super Ljava/lang/Object;
.source "SinkImpl.java"

# interfaces
.implements Lorg/jcodec/common/AudioEncoder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/SinkImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RawAudioEncoder"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/api/transcode/SinkImpl$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/api/transcode/SinkImpl$RawAudioEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encode(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    return-object p1
.end method

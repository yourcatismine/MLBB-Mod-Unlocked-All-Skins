.class public Lorg/jcodec/common/CodecMeta;
.super Ljava/lang/Object;
.source "CodecMeta.java"


# instance fields
.field private codecPrivate:Ljava/nio/ByteBuffer;

.field private fourcc:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/CodecMeta;->fourcc:Ljava/lang/String;

    iput-object p2, p0, Lorg/jcodec/common/CodecMeta;->codecPrivate:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public getCodecPrivate()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/CodecMeta;->codecPrivate:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getFourcc()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/CodecMeta;->fourcc:Ljava/lang/String;

    return-object v0
.end method

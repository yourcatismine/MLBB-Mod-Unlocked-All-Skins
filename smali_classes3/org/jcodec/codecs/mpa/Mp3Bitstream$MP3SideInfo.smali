.class Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;
.super Ljava/lang/Object;
.source "Mp3Bitstream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpa/Mp3Bitstream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MP3SideInfo"
.end annotation


# instance fields
.field granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

.field mainDataBegin:I

.field privateBits:I

.field scfsi:[[Z


# direct methods
.method constructor <init>()V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    new-array v1, v0, [[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    new-array v2, v0, [Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    new-instance v3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    invoke-direct {v3}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;-><init>()V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    invoke-direct {v3}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;-><init>()V

    const/4 v5, 0x1

    aput-object v3, v2, v5

    aput-object v2, v1, v4

    new-array v0, v0, [Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    new-instance v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    invoke-direct {v2}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;-><init>()V

    aput-object v2, v0, v4

    new-instance v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    invoke-direct {v2}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;-><init>()V

    aput-object v2, v0, v5

    aput-object v0, v1, v5

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    return-void

    :array_0
    .array-data 4
        0x2
        0x4
    .end array-data
.end method

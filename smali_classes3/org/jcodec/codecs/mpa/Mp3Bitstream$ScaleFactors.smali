.class Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
.super Ljava/lang/Object;
.source "Mp3Bitstream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpa/Mp3Bitstream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ScaleFactors"
.end annotation


# instance fields
.field large:[I

.field small:[[I


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x17

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    return-void

    :array_0
    .array-data 4
        0x3
        0xd
    .end array-data
.end method

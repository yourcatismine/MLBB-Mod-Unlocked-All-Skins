.class Lorg/jcodec/codecs/png/PNGDecoder$PLTE;
.super Ljava/lang/Object;
.source "PNGDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/png/PNGDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PLTE"
.end annotation


# instance fields
.field private palette:[I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/codecs/png/PNGDecoder$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;-><init>()V

    return-void
.end method

.method static synthetic access$600(Lorg/jcodec/codecs/png/PNGDecoder$PLTE;)[I
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->palette:[I

    return-object p0
.end method


# virtual methods
.method public parse(Ljava/nio/ByteBuffer;I)V
    .locals 4

    rem-int/lit8 v0, p2, 0x3

    if-nez v0, :cond_2

    const/16 v0, 0x300

    if-gt p2, v0, :cond_2

    div-int/lit8 p2, p2, 0x3

    new-array v0, p2, [I

    iput-object v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->palette:[I

    const/4 v0, 0x0

    :goto_0
    const/high16 v1, -0x1000000

    if-ge v0, p2, :cond_0

    iget-object v2, p0, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->palette:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v1, v3

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    const/16 p2, 0x100

    if-ge v0, p2, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->palette:[I

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    return-void

    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Invalid data"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

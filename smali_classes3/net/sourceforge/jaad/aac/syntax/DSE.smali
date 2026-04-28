.class Lnet/sourceforge/jaad/aac/syntax/DSE;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "DSE.java"


# instance fields
.field private dataStreamBytes:[B


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    return-void
.end method


# virtual methods
.method decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    const/16 v1, 0x8

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_0

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    if-eqz v0, :cond_1

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->byteAlign()V

    :cond_1
    new-array v0, v2, [B

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/DSE;->dataStreamBytes:[B

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/DSE;->dataStreamBytes:[B

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

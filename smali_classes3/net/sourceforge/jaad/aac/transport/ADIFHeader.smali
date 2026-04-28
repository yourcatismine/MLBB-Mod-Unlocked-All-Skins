.class public final Lnet/sourceforge/jaad/aac/transport/ADIFHeader;
.super Ljava/lang/Object;
.source "ADIFHeader.java"


# static fields
.field private static final ADIF_ID:J = 0x41444946L


# instance fields
.field private adifBufferFullness:[I

.field private bitrate:I

.field private bitstreamType:Z

.field private copyrightID:[B

.field private copyrightIDPresent:Z

.field private home:Z

.field private id:J

.field private originalCopy:Z

.field private pceCount:I

.field private pces:[Lnet/sourceforge/jaad/aac/syntax/PCE;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v0, v0, [B

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->copyrightID:[B

    return-void
.end method

.method private decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->id:J

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->copyrightIDPresent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0x9

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->copyrightID:[B

    const/16 v3, 0x8

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->originalCopy:Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->home:Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->bitstreamType:Z

    const/16 v0, 0x17

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->bitrate:I

    const/4 v0, 0x4

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pceCount:I

    new-array v2, v0, [Lnet/sourceforge/jaad/aac/syntax/PCE;

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pces:[Lnet/sourceforge/jaad/aac/syntax/PCE;

    new-array v0, v0, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->adifBufferFullness:[I

    :goto_1
    iget v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pceCount:I

    if-ge v1, v0, :cond_2

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->bitstreamType:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->adifBufferFullness:[I

    const/4 v2, -0x1

    aput v2, v0, v1

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->adifBufferFullness:[I

    const/16 v2, 0x14

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    aput v2, v0, v1

    :goto_2
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pces:[Lnet/sourceforge/jaad/aac/syntax/PCE;

    new-instance v2, Lnet/sourceforge/jaad/aac/syntax/PCE;

    invoke-direct {v2}, Lnet/sourceforge/jaad/aac/syntax/PCE;-><init>()V

    aput-object v2, v0, v1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pces:[Lnet/sourceforge/jaad/aac/syntax/PCE;

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/PCE;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static isPresent(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-interface {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->peekBits(I)I

    move-result p0

    int-to-long v0, p0

    const-wide/32 v2, 0x41444946    # 5.409990393E-315

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static readHeader(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)Lnet/sourceforge/jaad/aac/transport/ADIFHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    new-instance v0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;-><init>()V

    invoke-direct {v0, p0}, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    return-object v0
.end method


# virtual methods
.method public getFirstPCE()Lnet/sourceforge/jaad/aac/syntax/PCE;
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/transport/ADIFHeader;->pces:[Lnet/sourceforge/jaad/aac/syntax/PCE;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

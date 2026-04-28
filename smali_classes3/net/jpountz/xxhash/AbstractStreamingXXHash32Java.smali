.class abstract Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;
.super Lnet/jpountz/xxhash/StreamingXXHash32;
.source "AbstractStreamingXXHash32Java.java"


# instance fields
.field memSize:I

.field final memory:[B

.field totalLen:J

.field v1:I

.field v2:I

.field v3:I

.field v4:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/jpountz/xxhash/StreamingXXHash32;-><init>(I)V

    const/16 p1, 0x10

    new-array p1, p1, [B

    iput-object p1, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->memory:[B

    invoke-virtual {p0}, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->reset()V

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 3

    iget v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->seed:I

    const v1, -0x61c8864f

    add-int/2addr v0, v1

    const v2, -0x7a143589

    add-int/2addr v0, v2

    iput v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->v1:I

    iget v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->seed:I

    add-int/2addr v0, v2

    iput v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->v2:I

    iget v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->seed:I

    const/4 v2, 0x0

    add-int/2addr v0, v2

    iput v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->v3:I

    iget v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->seed:I

    sub-int/2addr v0, v1

    iput v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->v4:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->totalLen:J

    iput v2, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash32Java;->memSize:I

    return-void
.end method

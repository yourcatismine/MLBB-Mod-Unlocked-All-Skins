.class abstract Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;
.super Lnet/jpountz/xxhash/StreamingXXHash64;
.source "AbstractStreamingXXHash64Java.java"


# instance fields
.field memSize:I

.field final memory:[B

.field totalLen:J

.field v1:J

.field v2:J

.field v3:J

.field v4:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/jpountz/xxhash/StreamingXXHash64;-><init>(J)V

    const/16 p1, 0x20

    new-array p1, p1, [B

    iput-object p1, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->memory:[B

    invoke-virtual {p0}, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->reset()V

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 6

    iget-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->seed:J

    const-wide v2, -0x61c8864e7a143579L

    add-long/2addr v0, v2

    const-wide v4, -0x3d4d51c2d82b14b1L    # -2.053955963005931E13

    add-long/2addr v0, v4

    iput-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->v1:J

    iget-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->seed:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->v2:J

    iget-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->seed:J

    const-wide/16 v4, 0x0

    add-long/2addr v0, v4

    iput-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->v3:J

    iget-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->seed:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->v4:J

    iput-wide v4, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->totalLen:J

    const/4 v0, 0x0

    iput v0, p0, Lnet/jpountz/xxhash/AbstractStreamingXXHash64Java;->memSize:I

    return-void
.end method

.class public Lcom/bytedance/crash/upload/b;
.super Ljava/io/FilterOutputStream;
.source "CountableOutputStream.java"


# instance fields
.field public mCount:J

.field public mLastCount:J


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    iput-wide v0, p0, Lcom/bytedance/crash/upload/b;->mLastCount:J

    return-void
.end method


# virtual methods
.method public count()J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    iget-wide v2, p0, Lcom/bytedance/crash/upload/b;->mLastCount:J

    sub-long v2, v0, v2

    iput-wide v0, p0, Lcom/bytedance/crash/upload/b;->mLastCount:J

    return-wide v2
.end method

.method public length()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    return-wide v0
.end method

.method public write(I)V
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    iget-object v0, p0, Lcom/bytedance/crash/upload/b;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public write([BII)V
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/crash/upload/b;->mCount:J

    iget-object v0, p0, Lcom/bytedance/crash/upload/b;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.class public Lcom/bytedance/apm/block/trace/c$a;
.super Ljava/lang/Object;
.source "FrameTracer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/trace/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public blockCount:I

.field public blockDuration:J

.field public frameBlockCount:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/block/trace/c$a;->frameBlockCount:I

    iput v0, p0, Lcom/bytedance/apm/block/trace/c$a;->blockCount:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/block/trace/c$a;->blockDuration:J

    return-void
.end method


# virtual methods
.method public collect(JZ)V
    .locals 2

    if-eqz p3, :cond_0

    iget p3, p0, Lcom/bytedance/apm/block/trace/c$a;->frameBlockCount:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/bytedance/apm/block/trace/c$a;->frameBlockCount:I

    :cond_0
    iget p3, p0, Lcom/bytedance/apm/block/trace/c$a;->blockCount:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/bytedance/apm/block/trace/c$a;->blockCount:I

    iget-wide v0, p0, Lcom/bytedance/apm/block/trace/c$a;->blockDuration:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/block/trace/c$a;->blockDuration:J

    return-void
.end method

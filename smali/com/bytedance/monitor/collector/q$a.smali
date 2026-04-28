.class Lcom/bytedance/monitor/collector/q$a;
.super Ljava/lang/Object;
.source "SamplingStackUtil.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/bytedance/monitor/collector/q$a;",
        ">;"
    }
.end annotation


# instance fields
.field a:Z

.field b:I

.field c:J

.field d:J

.field e:J

.field f:J

.field g:J


# direct methods
.method public constructor <init>(ZIJJJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/q$a;->a:Z

    iput p2, p0, Lcom/bytedance/monitor/collector/q$a;->b:I

    iput-wide p3, p0, Lcom/bytedance/monitor/collector/q$a;->c:J

    iput-wide p5, p0, Lcom/bytedance/monitor/collector/q$a;->d:J

    iput-wide p7, p0, Lcom/bytedance/monitor/collector/q$a;->e:J

    iput-wide p9, p0, Lcom/bytedance/monitor/collector/q$a;->f:J

    sub-long/2addr p7, p5

    const-wide/32 p1, 0xf4240

    div-long/2addr p7, p1

    iput-wide p7, p0, Lcom/bytedance/monitor/collector/q$a;->g:J

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/bytedance/monitor/collector/q$a;)I
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/q$a;->d:J

    iget-wide v2, p1, Lcom/bytedance/monitor/collector/q$a;->d:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    cmp-long p1, v0, v2

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/monitor/collector/q$a;

    invoke-virtual {p0, p1}, Lcom/bytedance/monitor/collector/q$a;->compareTo(Lcom/bytedance/monitor/collector/q$a;)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/bytedance/monitor/collector/q$a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/bytedance/monitor/collector/q$a;->a:Z

    if-eqz v2, :cond_0

    const-string v2, "sys"

    goto :goto_0

    :cond_0
    const-string v2, "app"

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/q$a;->c:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/q$a;->d:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/q$a;->e:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/q$a;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

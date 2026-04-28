.class public Lcom/bytedance/apm/entity/k;
.super Ljava/lang/Object;
.source "TrafficLogEntity.java"


# instance fields
.field private a:J

.field private b:I

.field private c:I

.field private d:I

.field private e:J

.field private f:J


# direct methods
.method public constructor <init>(JIIIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/k;->a:J

    iput p4, p0, Lcom/bytedance/apm/entity/k;->b:I

    iput p5, p0, Lcom/bytedance/apm/entity/k;->c:I

    iput p3, p0, Lcom/bytedance/apm/entity/k;->d:I

    iput-wide p6, p0, Lcom/bytedance/apm/entity/k;->e:J

    return-void
.end method

.method public constructor <init>(JIIIJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/k;->a:J

    iput p4, p0, Lcom/bytedance/apm/entity/k;->b:I

    iput p5, p0, Lcom/bytedance/apm/entity/k;->c:I

    iput p3, p0, Lcom/bytedance/apm/entity/k;->d:I

    iput-wide p6, p0, Lcom/bytedance/apm/entity/k;->e:J

    iput-wide p8, p0, Lcom/bytedance/apm/entity/k;->f:J

    return-void
.end method


# virtual methods
.method public getFront()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/entity/k;->d:I

    return v0
.end method

.method public getNetType()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/entity/k;->b:I

    return v0
.end method

.method public getSend()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/entity/k;->c:I

    return v0
.end method

.method public getSid()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/k;->f:J

    return-wide v0
.end method

.method public getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/k;->e:J

    return-wide v0
.end method

.method public getValue()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/k;->a:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TrafficLogEntity{value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/entity/k;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", netType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/entity/k;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", send="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/entity/k;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", front="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/entity/k;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/k;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/k;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lcom/bytedance/apm6/fd/config/a;
.super Ljava/lang/Object;
.source "FdConfig.java"


# static fields
.field public static final DEFAULT_COLLECT_INTERVAL_MINUTE:J = 0xaL

.field public static final DEFAULT_FD_COUNT_THRESHOLD:I = 0x320


# instance fields
.field private a:J

.field private b:J

.field private c:Z


# direct methods
.method public constructor <init>(JJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm6/fd/config/a;->a:J

    iput-wide p3, p0, Lcom/bytedance/apm6/fd/config/a;->b:J

    iput-boolean p5, p0, Lcom/bytedance/apm6/fd/config/a;->c:Z

    return-void
.end method


# virtual methods
.method public getCollectIntervalMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/fd/config/a;->b:J

    return-wide v0
.end method

.method public getFdCountThreshold()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/fd/config/a;->a:J

    return-wide v0
.end method

.method public isSampled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/fd/config/a;->c:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FdConfig{fdCountThreshold="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm6/fd/config/a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", collectIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/fd/config/a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", isSampled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/fd/config/a;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

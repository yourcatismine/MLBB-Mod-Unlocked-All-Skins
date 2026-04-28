.class public Lcom/bytedance/apm6/cpu/exception/j;
.super Ljava/lang/Object;
.source "ThreadExceptionItem.java"


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:J

.field private d:D

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/StackTraceElement;

.field private h:J

.field private i:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/bytedance/apm6/cpu/exception/j;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/bytedance/apm6/cpu/exception/j;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v1

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getCpuUsage()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->d:D

    return-wide v0
.end method

.method public getFirstElement()Ljava/lang/StackTraceElement;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->g:Ljava/lang/StackTraceElement;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPriority()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->i:I

    return v0
.end method

.method public getProcessCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->h:J

    return-wide v0
.end method

.method public getStack()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getThreadCpuTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->c:J

    return-wide v0
.end method

.method public getThreadId()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->a:I

    return v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getWeight()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/j;->e:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/j;->getThreadName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setCpuUsage(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->d:D

    return-void
.end method

.method public setFirstElement(Ljava/lang/StackTraceElement;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->g:Ljava/lang/StackTraceElement;

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->i:I

    return-void
.end method

.method public setProcessCpuTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->h:J

    return-void
.end method

.method public setStack(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->f:Ljava/lang/String;

    return-void
.end method

.method public setThreadCpuTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->c:J

    return-void
.end method

.method public setThreadId(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->a:I

    return-void
.end method

.method public setThreadName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->b:Ljava/lang/String;

    return-void
.end method

.method public setWeight(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/j;->e:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ThreadExceptionItem{threadId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", threadName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', threadCpuTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", processCpuTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", cpuUsage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->d:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", nice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/cpu/exception/j;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

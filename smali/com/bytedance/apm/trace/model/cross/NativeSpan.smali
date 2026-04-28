.class public Lcom/bytedance/apm/trace/model/cross/NativeSpan;
.super Ljava/lang/Object;
.source "NativeSpan.java"


# instance fields
.field private finishTime:J

.field private isErrorSpan:Z

.field private isFinish:Z

.field private parentId:Ljava/lang/String;

.field private referenceId:Ljava/lang/String;

.field private spanId:Ljava/lang/String;

.field private spanName:Ljava/lang/String;

.field private startTime:J

.field private tags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private threadName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/util/HashMap;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJ",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanName:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanId:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parentId:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->referenceId:Ljava/lang/String;

    iput-wide p5, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->startTime:J

    iput-wide p7, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->finishTime:J

    iput-object p9, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->threadName:Ljava/lang/String;

    iput-object p10, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->tags:Ljava/util/Map;

    iput-boolean p11, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->isErrorSpan:Z

    iput-boolean p12, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->isFinish:Z

    return-void
.end method


# virtual methods
.method public getFinishTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->finishTime:J

    return-wide v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->startTime:J

    return-wide v0
.end method

.method public parseToSpan(Lcom/bytedance/apm/trace/model/a;)Lcom/bytedance/apm/trace/api/c;
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->isFinish:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanName:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanId:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/apm/trace/model/a;->createWindowSpan(Ljava/lang/String;J)Lcom/bytedance/apm/trace/api/c;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parentId:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parentId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/api/c;->setParentId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->referenceId:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->referenceId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/api/c;->setReferenceId(J)Lcom/bytedance/apm/trace/api/a;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->threadName:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/bytedance/apm/trace/api/c;->setThreadName(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->tags:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v2, v1}, Lcom/bytedance/apm/trace/api/c;->addTag(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/apm/trace/api/a;

    goto :goto_0

    :cond_3
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NativeSpan{, spanName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', spanId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->spanId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parentId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->parentId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", referenceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->referenceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", startTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->startTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", finishTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->finishTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", threadName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->threadName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->tags:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isErrorSpan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->isErrorSpan:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isFinish="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/trace/model/cross/NativeSpan;->isFinish:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

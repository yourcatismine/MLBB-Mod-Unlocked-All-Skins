.class public Lcom/bytedance/apm/agent/instrumentation/transaction/a;
.super Ljava/lang/Object;
.source "TransactionData.java"


# instance fields
.field private a:J

.field private b:J

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:J

.field private f:I

.field private g:I

.field private h:J

.field private i:J

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Lorg/json/JSONObject;

.field private m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JIIJJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->a:J

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->m:Ljava/lang/Object;

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->c:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->d:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->e:J

    iput p5, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->f:I

    iput p6, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->g:I

    iput-wide p7, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->h:J

    iput-wide p9, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->i:J

    iput-object p11, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->j:Ljava/lang/String;

    iput-object p12, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->k:Ljava/lang/String;

    iput-object p13, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->l:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public getBytesReceived()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->i:J

    return-wide v0
.end method

.method public getBytesSent()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->h:J

    return-wide v0
.end method

.method public getCarrier()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->g:I

    return v0
.end method

.method public getExtraData()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->l:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getHttpMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestEnd()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->b:J

    return-wide v0
.end method

.method public getRequestStart()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->a:J

    return-wide v0
.end method

.method public getStatusCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->f:I

    return v0
.end method

.method public getTotalTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->e:J

    return-wide v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getWanType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->j:Ljava/lang/String;

    return-object v0
.end method

.method public setErrorCode(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->m:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->g:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setRequestEnd(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->b:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TransactionData{requestStart="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", url=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', carrier=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', totalTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", statusCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", errorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bytesSent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", bytesReceived="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", wanType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', httpMethod=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', extraData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->l:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

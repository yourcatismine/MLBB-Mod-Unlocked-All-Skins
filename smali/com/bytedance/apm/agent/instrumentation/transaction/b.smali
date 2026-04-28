.class public final Lcom/bytedance/apm/agent/instrumentation/transaction/b;
.super Ljava/lang/Object;
.source "TransactionState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/agent/logging/a;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:J

.field private e:J

.field private f:I

.field private g:I

.field private h:J

.field private i:J

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Lorg/json/JSONObject;

.field private m:Ljava/lang/String;

.field private n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

.field private o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/agent/logging/b;->getAgentLog()Lcom/bytedance/apm/agent/logging/a;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "unknown"

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->j:Ljava/lang/String;

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->READY:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->l:Lorg/json/JSONObject;

    return-void
.end method

.method private a()Lcom/bytedance/apm/agent/instrumentation/transaction/a;
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    const-string v2, "toTransactionData() called on incomplete TransactionState"

    invoke-interface {v1, v2}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :cond_0
    iget-object v4, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->b:Ljava/lang/String;

    if-nez v4, :cond_1

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    const-string v2, "Attempted to convert TransactionData TransactionState instance with no URL into TransactionData TransactionData"

    invoke-interface {v1, v2}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;)V

    const/4 v1, 0x0

    return-object v1

    :cond_1
    iget-object v1, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    if-nez v1, :cond_2

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    iget-object v5, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->c:Ljava/lang/String;

    iget-wide v2, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->e:J

    iget-wide v6, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->d:J

    sub-long v6, v2, v6

    iget v8, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->f:I

    iget v9, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->g:I

    iget-wide v10, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->h:J

    iget-wide v12, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->i:J

    iget-object v14, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->j:Ljava/lang/String;

    iget-object v15, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->k:Ljava/lang/String;

    iget-object v2, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->l:Lorg/json/JSONObject;

    move-object v3, v1

    move-object/from16 v16, v2

    invoke-direct/range {v3 .. v16}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;-><init>(Ljava/lang/String;Ljava/lang/String;JIIJJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    iput-object v1, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    iget-wide v2, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->e:J

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->setRequestEnd(J)V

    iget-object v1, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    iget v2, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->g:I

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->setErrorCode(I)V

    :cond_2
    iget-object v1, v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    return-object v1
.end method


# virtual methods
.method public addAssistData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addAssistData(...) called on TransactionState in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " state"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->l:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    const-string v0, "Caught error while addAssistData: "

    invoke-interface {p2, v0, p1}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public end()Lcom/bytedance/apm/agent/instrumentation/transaction/a;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "startTime"

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->addAssistData(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->COMPLETE:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->e:J

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a()Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    move-result-object v0

    return-object v0
.end method

.method public getErrorCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->g:I

    return v0
.end method

.method public getReceivedBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->i:J

    return-wide v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->d:J

    return-wide v0
.end method

.method public getStatusCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->f:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->b:Ljava/lang/String;

    return-object v0
.end method

.method public isComplete()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->ordinal()I

    move-result v0

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->COMPLETE:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->ordinal()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSent()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->ordinal()I

    move-result v0

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->SENT:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->ordinal()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setBytesReceived(J)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->i:J

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "setBytesReceived(...) called on TransactionState in "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " state"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setBytesSent(J)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->h:J

    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->SENT:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "setBytesSent(...) called on TransactionState in "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " state"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setCarrier(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isSent()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->c:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setCarrier(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setErrorCode(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iput p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->g:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->o:Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->setErrorCode(I)V

    :cond_1
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setErrorCode(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isSent()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->k:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setHttpMethod(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setStartTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->d:J

    return-void
.end method

.method public setStatusCode(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iput p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->f:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->f:I

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iput p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->f:I

    :cond_1
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setStatusCode(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->m:Ljava/lang/String;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->m:Ljava/lang/String;

    :cond_0
    invoke-static {p1}, Lcom/bytedance/apm/util/am;->sanitizeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isSent()Z

    move-result v0

    if-nez v0, :cond_2

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->b:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setUrl(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setWanType(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isSent()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->j:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->a:Lcom/bytedance/apm/agent/logging/a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setWanType(...) called on TransactionState in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->n:Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b$a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/apm/agent/logging/a;->warning(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " StartTime "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->d:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " BytesReceived "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->i:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " BytesSent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->h:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Url "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

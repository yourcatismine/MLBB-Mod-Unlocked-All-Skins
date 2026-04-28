.class public Lcom/bytedance/apm/entity/j;
.super Ljava/lang/Object;
.source "TrafficEntity.java"


# instance fields
.field private a:J

.field private b:J

.field public backTotalBytes:J

.field private c:J

.field private d:J

.field private e:J

.field private f:J

.field public frontTotalBytes:J

.field private g:J

.field private h:J

.field public sid:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public convertToTrafficLogList()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/entity/k;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->d:J

    const-wide/16 v11, 0x0

    cmp-long v1, v2, v11

    if-lez v1, :cond_0

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->c:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_1

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->b:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_2

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->a:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_3

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->h:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_4

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->g:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_5

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->f:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_6

    new-instance v13, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v13

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    iget-wide v2, p0, Lcom/bytedance/apm/entity/j;->e:J

    cmp-long v1, v2, v11

    if-lez v1, :cond_7

    new-instance v11, Lcom/bytedance/apm/entity/k;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v1, v11

    move-wide v7, v9

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/entity/k;-><init>(JIIIJ)V

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    return-object v0
.end method

.method public getBackMobileRecBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->h:J

    return-wide v0
.end method

.method public getBackMobileSendBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->g:J

    return-wide v0
.end method

.method public getBackTotalBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->backTotalBytes:J

    return-wide v0
.end method

.method public getBackWifiRecBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->f:J

    return-wide v0
.end method

.method public getBackWifiSendBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->e:J

    return-wide v0
.end method

.method public getFrontMobileRecBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->d:J

    return-wide v0
.end method

.method public getFrontMobileSendBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->c:J

    return-wide v0
.end method

.method public getFrontTotalBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->frontTotalBytes:J

    return-wide v0
.end method

.method public getFrontWifiRecBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->b:J

    return-wide v0
.end method

.method public getFrontWifiSendBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/j;->a:J

    return-wide v0
.end method

.method public setBackMobileRecBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->h:J

    return-void
.end method

.method public setBackMobileSendBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->g:J

    return-void
.end method

.method public setBackTotalBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->backTotalBytes:J

    return-void
.end method

.method public setBackWifiRecBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->f:J

    return-void
.end method

.method public setBackWifiSendBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->e:J

    return-void
.end method

.method public setFrontMobileRecBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->d:J

    return-void
.end method

.method public setFrontMobileSendBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->c:J

    return-void
.end method

.method public setFrontTotalBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->frontTotalBytes:J

    return-void
.end method

.method public setFrontWifiRecBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->b:J

    return-void
.end method

.method public setFrontWifiSendBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->a:J

    return-void
.end method

.method public setSid(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/j;->sid:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TrafficEntity{frontWifiSendBytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", frontWifiRecBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", frontMobileSendBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", frontMobileRecBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", backWifiSendBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", backWifiRecBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", backMobileSendBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", backMobileRecBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", frontTotalBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->frontTotalBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", backTotalBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->backTotalBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/j;->sid:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lcom/bytedance/apm/entity/f;
.super Ljava/lang/Object;
.source "LocalLog.java"


# instance fields
.field public createTime:J

.field public data:Lorg/json/JSONObject;

.field public id:J

.field public isSampled:Z

.field public type:Ljava/lang/String;

.field public type2:Ljava/lang/String;

.field public versionId:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/f;->id:J

    iput-object p3, p0, Lcom/bytedance/apm/entity/f;->type:Ljava/lang/String;

    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/apm/entity/f;->data:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iput-wide p4, p0, Lcom/bytedance/apm/entity/f;->versionId:J

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;JLorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm/entity/f;->id:J

    iput-object p3, p0, Lcom/bytedance/apm/entity/f;->type:Ljava/lang/String;

    iput-object p6, p0, Lcom/bytedance/apm/entity/f;->data:Lorg/json/JSONObject;

    iput-wide p4, p0, Lcom/bytedance/apm/entity/f;->versionId:J

    return-void
.end method

.method public static newLocalLog(Ljava/lang/String;)Lcom/bytedance/apm/entity/f;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    const-string v0, "api_all"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/entity/f;

    invoke-direct {v0}, Lcom/bytedance/apm/entity/f;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/entity/f;->setType(Ljava/lang/String;)Lcom/bytedance/apm/entity/f;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/bytedance/apm/entity/a;

    invoke-direct {v0}, Lcom/bytedance/apm/entity/a;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/entity/a;->setType(Ljava/lang/String;)Lcom/bytedance/apm/entity/f;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public setData(Lorg/json/JSONObject;)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/f;->data:Lorg/json/JSONObject;

    return-object p0
.end method

.method public setId(J)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/f;->id:J

    return-object p0
.end method

.method public setIsSampled(Z)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/f;->isSampled:Z

    return-object p0
.end method

.method public setTimestamp(J)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/f;->createTime:J

    return-object p0
.end method

.method public setType(Ljava/lang/String;)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/f;->type:Ljava/lang/String;

    return-object p0
.end method

.method public setType2(Ljava/lang/String;)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/f;->type2:Ljava/lang/String;

    return-object p0
.end method

.method public setVersionId(J)Lcom/bytedance/apm/entity/f;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/f;->versionId:J

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalLog{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/entity/f;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", type=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/f;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', type2=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/f;->type2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', data=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/f;->data:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\', versionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/f;->versionId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", createTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/f;->createTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", isSampled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/entity/f;->isSampled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

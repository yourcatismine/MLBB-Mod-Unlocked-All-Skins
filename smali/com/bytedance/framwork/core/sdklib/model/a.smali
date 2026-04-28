.class public Lcom/bytedance/framwork/core/sdklib/model/a;
.super Ljava/lang/Object;
.source "LocalLog.java"


# instance fields
.field public aid:Ljava/lang/String;

.field public createTime:J

.field public data:Ljava/lang/String;

.field public id:J

.field public type:Ljava/lang/String;

.field public type2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->id:J

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->id:J

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->aid:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->aid:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type2:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    iput-wide p5, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->createTime:J

    return-void
.end method

.method public static newLocalLog(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 1

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/model/a;

    invoke-direct {v0}, Lcom/bytedance/framwork/core/sdklib/model/a;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bytedance/framwork/core/sdklib/model/a;->setType(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public setAid(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->aid:Ljava/lang/String;

    return-object p0
.end method

.method public setData(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    return-object p0
.end method

.method public setId(J)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->id:J

    return-object p0
.end method

.method public setTimestamp(J)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->createTime:J

    return-object p0
.end method

.method public setType(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type:Ljava/lang/String;

    return-object p0
.end method

.method public setType2(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/model/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type2:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LocalLog{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", aid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->aid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", type=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', type2=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->type2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', data=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', createTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/framwork/core/sdklib/model/a;->createTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

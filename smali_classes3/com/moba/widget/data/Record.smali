.class public Lcom/moba/widget/data/Record;
.super Ljava/lang/Object;
.source "Record.java"


# instance fields
.field private caption:Ljava/lang/String;

.field private createdAt:J

.field private data:Lcom/moba/widget/data/RecordData;

.field private id:I

.field private updatedAt:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCaption()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/Record;->caption:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatedAt()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/widget/data/Record;->createdAt:J

    return-wide v0
.end method

.method public getData()Lcom/moba/widget/data/RecordData;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/Record;->data:Lcom/moba/widget/data/RecordData;

    return-object v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lcom/moba/widget/data/Record;->id:I

    return v0
.end method

.method public getUpdatedAt()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/widget/data/Record;->updatedAt:J

    return-wide v0
.end method

.method public setCaption(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/Record;->caption:Ljava/lang/String;

    return-void
.end method

.method public setCreatedAt(J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/widget/data/Record;->createdAt:J

    return-void
.end method

.method public setData(Lcom/moba/widget/data/RecordData;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/Record;->data:Lcom/moba/widget/data/RecordData;

    return-void
.end method

.method public setId(I)V
    .locals 0

    iput p1, p0, Lcom/moba/widget/data/Record;->id:I

    return-void
.end method

.method public setUpdatedAt(J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/widget/data/Record;->updatedAt:J

    return-void
.end method

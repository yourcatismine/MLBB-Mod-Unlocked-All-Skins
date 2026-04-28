.class public Lcom/moba/widget/data/RecordData;
.super Ljava/lang/Object;
.source "RecordData.java"


# instance fields
.field private _object:I

.field private background:Ljava/lang/String;

.field private end_time:J

.field private size:Ljava/lang/String;

.field private start_time:J

.field private title_1:Ljava/lang/String;

.field private title_2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBackground()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/RecordData;->background:Ljava/lang/String;

    return-object v0
.end method

.method public getEnd_time()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/widget/data/RecordData;->end_time:J

    return-wide v0
.end method

.method public getObject()I
    .locals 1

    iget v0, p0, Lcom/moba/widget/data/RecordData;->_object:I

    return v0
.end method

.method public getSize()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/RecordData;->size:Ljava/lang/String;

    return-object v0
.end method

.method public getStart_time()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/widget/data/RecordData;->start_time:J

    return-wide v0
.end method

.method public getTitle_1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/RecordData;->title_1:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle_2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/widget/data/RecordData;->title_2:Ljava/lang/String;

    return-object v0
.end method

.method public setBackground(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/RecordData;->background:Ljava/lang/String;

    return-void
.end method

.method public setEnd_time(J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/widget/data/RecordData;->end_time:J

    return-void
.end method

.method public setObject(I)V
    .locals 0

    iput p1, p0, Lcom/moba/widget/data/RecordData;->_object:I

    return-void
.end method

.method public setSize(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/RecordData;->size:Ljava/lang/String;

    return-void
.end method

.method public setStart_time(J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/widget/data/RecordData;->start_time:J

    return-void
.end method

.method public setTitle_1(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/RecordData;->title_1:Ljava/lang/String;

    return-void
.end method

.method public setTitle_2(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/widget/data/RecordData;->title_2:Ljava/lang/String;

    return-void
.end method

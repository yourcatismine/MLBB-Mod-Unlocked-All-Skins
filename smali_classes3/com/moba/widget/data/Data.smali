.class public Lcom/moba/widget/data/Data;
.super Ljava/lang/Object;
.source "Data.java"


# instance fields
.field private records:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;"
        }
    .end annotation
.end field

.field private total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRecords()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/widget/data/Data;->records:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    iget v0, p0, Lcom/moba/widget/data/Data;->total:I

    return v0
.end method

.method public setRecords(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moba/widget/data/Record;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/widget/data/Data;->records:Ljava/util/List;

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    iput p1, p0, Lcom/moba/widget/data/Data;->total:I

    return-void
.end method

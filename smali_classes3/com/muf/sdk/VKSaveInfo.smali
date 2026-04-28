.class Lcom/muf/sdk/VKSaveInfo;
.super Ljava/lang/Object;
.source "UploadModels.java"


# instance fields
.field public _albumId:I

.field public _id:I

.field public _ownerId:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/muf/sdk/VKSaveInfo;->_id:I

    iput p2, p0, Lcom/muf/sdk/VKSaveInfo;->_albumId:I

    iput p3, p0, Lcom/muf/sdk/VKSaveInfo;->_ownerId:I

    return-void
.end method


# virtual methods
.method public getAttachment()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "photo"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/muf/sdk/VKSaveInfo;->_ownerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/muf/sdk/VKSaveInfo;->_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class Lcom/muf/sdk/VKServerUploadInfo;
.super Ljava/lang/Object;
.source "UploadModels.java"


# instance fields
.field public _albumId:I

.field public _uploadUrl:Ljava/lang/String;

.field public _userId:I


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/muf/sdk/VKServerUploadInfo;->_uploadUrl:Ljava/lang/String;

    iput p2, p0, Lcom/muf/sdk/VKServerUploadInfo;->_albumId:I

    iput p3, p0, Lcom/muf/sdk/VKServerUploadInfo;->_userId:I

    return-void
.end method

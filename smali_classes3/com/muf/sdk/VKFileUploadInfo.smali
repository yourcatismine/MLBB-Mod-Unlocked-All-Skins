.class Lcom/muf/sdk/VKFileUploadInfo;
.super Ljava/lang/Object;
.source "UploadModels.java"


# instance fields
.field public _hash:Ljava/lang/String;

.field public _photo:Ljava/lang/String;

.field public _server:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/muf/sdk/VKFileUploadInfo;->_server:Ljava/lang/String;

    iput-object p2, p0, Lcom/muf/sdk/VKFileUploadInfo;->_photo:Ljava/lang/String;

    iput-object p3, p0, Lcom/muf/sdk/VKFileUploadInfo;->_hash:Ljava/lang/String;

    return-void
.end method

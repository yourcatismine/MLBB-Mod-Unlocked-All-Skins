.class public Lcom/bytedance/crash/entity/g;
.super Ljava/lang/Object;
.source "UploadRequest.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lorg/json/JSONObject;

.field private c:Ljava/lang/String;

.field private d:Z

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getAlogFiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->h:Ljava/util/List;

    return-object v0
.end method

.method public getDid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getDumpFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadBody()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->b:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getUploadUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/g;->a:Ljava/lang/String;

    return-object v0
.end method

.method public isEncrypt()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/entity/g;->d:Z

    return v0
.end method

.method public setAid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->f:Ljava/lang/String;

    return-void
.end method

.method public setAlogFiles(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->h:Ljava/util/List;

    return-void
.end method

.method public setDid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->e:Ljava/lang/String;

    return-void
.end method

.method public setDumpFilePath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->c:Ljava/lang/String;

    return-void
.end method

.method public setEncrypt(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/entity/g;->d:Z

    return-void
.end method

.method public setProcessName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->g:Ljava/lang/String;

    return-void
.end method

.method public setUploadBody(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->b:Lorg/json/JSONObject;

    return-void
.end method

.method public setUploadUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/entity/g;->a:Ljava/lang/String;

    return-void
.end method

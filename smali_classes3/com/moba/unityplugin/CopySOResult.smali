.class public Lcom/moba/unityplugin/CopySOResult;
.super Ljava/lang/Object;
.source "CopySOResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    }
.end annotation


# instance fields
.field private mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field private mErrorMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    iput-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    iput-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/moba/unityplugin/CopySOResult;->setError(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    return-object v0
.end method

.method public getErrorMsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    return-object v0
.end method

.method public setError(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    iput-object p2, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorCode:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/CopySOResult;->mErrorMsg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lcom/moba/unityplugin/LibraryInfo;
.super Ljava/lang/Object;
.source "LibraryInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/LibraryInfo$eVerifyType;
    }
.end annotation


# instance fields
.field private mFileSize:J

.field private mIsSplit:Z

.field private mMD5:Ljava/lang/String;

.field private mName:Ljava/lang/String;

.field private mPriority:I

.field private mVerifyTimeMS:J

.field private mVerifyType:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

.field private mXXHash:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mName:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mMD5:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mXXHash:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mPriority:I

    iput-boolean v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mIsSplit:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mFileSize:J

    sget-object v2, Lcom/moba/unityplugin/LibraryInfo$eVerifyType;->Invalid:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    iput-object v2, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyType:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    iput-wide v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyTimeMS:J

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/LibraryInfo;->setName(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/moba/unityplugin/LibraryInfo;->setMD5(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/moba/unityplugin/LibraryInfo;->setXXHash(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/moba/unityplugin/LibraryInfo;->setPriority(I)V

    invoke-virtual {p0, p5}, Lcom/moba/unityplugin/LibraryInfo;->setSplit(Z)V

    return-void
.end method


# virtual methods
.method public getFileSize()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mFileSize:J

    return-wide v0
.end method

.method public getMD5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mMD5:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public getPriority()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mPriority:I

    return v0
.end method

.method public getVerifyTimeMS()J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyTimeMS:J

    return-wide v0
.end method

.method public getVerifyType()Lcom/moba/unityplugin/LibraryInfo$eVerifyType;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyType:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    return-object v0
.end method

.method public getXXHash()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mXXHash:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public isSplit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/LibraryInfo;->mIsSplit:Z

    return v0
.end method

.method public setFileSize(J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mFileSize:J

    return-void
.end method

.method public setMD5(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mMD5:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mName:Ljava/lang/String;

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mPriority:I

    return-void
.end method

.method public setSplit(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mIsSplit:Z

    return-void
.end method

.method public setVerifyType(Lcom/moba/unityplugin/LibraryInfo$eVerifyType;J)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyType:Lcom/moba/unityplugin/LibraryInfo$eVerifyType;

    iput-wide p2, p0, Lcom/moba/unityplugin/LibraryInfo;->mVerifyTimeMS:J

    return-void
.end method

.method public setXXHash(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/LibraryInfo;->mXXHash:Ljava/lang/String;

    return-void
.end method

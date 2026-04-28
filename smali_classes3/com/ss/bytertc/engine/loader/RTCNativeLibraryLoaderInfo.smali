.class public Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;
.super Ljava/lang/Object;
.source "RTCNativeLibraryLoaderInfo.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RTCNativeLibraryLoaderInfo"


# instance fields
.field private mIsLoadSuccess:Z

.field private mLoadTimeStamp:Ljava/lang/Long;

.field private mLoadTimes:I

.field private mLoaderClassName:Ljava/lang/String;

.field private mSdkVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mSdkVersion:Ljava/lang/String;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimeStamp:Ljava/lang/Long;

    iput-object v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoaderClassName:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimes:I

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mIsLoadSuccess:Z

    return-void
.end method


# virtual methods
.method public getLoadTimeStamp()J
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimeStamp:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLoaderClassName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoaderClassName:Ljava/lang/String;

    return-object v0
.end method

.method public getSdkVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public isLoadSuccess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mIsLoadSuccess:Z

    return v0
.end method

.method public loadLibrary()V
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimes:I

    return-void
.end method

.method public setLoadResult(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mIsLoadSuccess:Z

    return-void
.end method

.method public setLoadTimeStamp(J)V
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimeStamp:Ljava/lang/Long;

    return-void
.end method

.method public setLoaderClassName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoaderClassName:Ljava/lang/String;

    return-void
.end method

.method public setSdkVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RTCNativeLibraryLoaderInfo{SdkVersion=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', LoadTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimeStamp:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", LoaderClassName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoaderClassName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', LoadTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mLoadTimes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", IsLoadSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->mIsLoadSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

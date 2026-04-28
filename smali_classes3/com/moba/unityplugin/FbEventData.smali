.class public Lcom/moba/unityplugin/FbEventData;
.super Ljava/lang/Object;
.source "FbEventData.java"


# instance fields
.field private mDescription:Ljava/lang/String;

.field private mId:Ljava/lang/String;

.field private mIngestionAddress:Ljava/lang/String;

.field private mThumbUrl:Ljava/lang/String;

.field private mTitle:Ljava/lang/String;

.field private mWatchUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mId:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mTitle:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mDescription:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mIngestionAddress:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mWatchUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mThumbUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getIngestionAddress()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mIngestionAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getThumbUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mThumbUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mWatchUrl:Ljava/lang/String;

    return-object v0
.end method

.method public reset()V
    .locals 1

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mId:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mTitle:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mDescription:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mIngestionAddress:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mWatchUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/FbEventData;->mThumbUrl:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mDescription:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mId:Ljava/lang/String;

    return-void
.end method

.method public setIngestionAddress(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mIngestionAddress:Ljava/lang/String;

    return-void
.end method

.method public setThumbUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mThumbUrl:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mTitle:Ljava/lang/String;

    return-void
.end method

.method public setWatchUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/FbEventData;->mWatchUrl:Ljava/lang/String;

    return-void
.end method

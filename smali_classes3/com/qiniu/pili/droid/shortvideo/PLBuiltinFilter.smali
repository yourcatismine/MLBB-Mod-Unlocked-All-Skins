.class public Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
.super Ljava/lang/Object;
.source "PLBuiltinFilter.java"


# instance fields
.field private mAssetFilePath:Ljava/lang/String;

.field private mName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAssetFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->mAssetFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public setAssetFilePath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->mAssetFilePath:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;->mName:Ljava/lang/String;

    return-void
.end method

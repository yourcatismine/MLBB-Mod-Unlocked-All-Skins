.class public Lorg/jcodec/api/MediaInfo;
.super Ljava/lang/Object;
.source "MediaInfo.java"


# instance fields
.field private dim:Lorg/jcodec/common/model/Size;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Size;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/MediaInfo;->dim:Lorg/jcodec/common/model/Size;

    return-void
.end method


# virtual methods
.method public getDim()Lorg/jcodec/common/model/Size;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/MediaInfo;->dim:Lorg/jcodec/common/model/Size;

    return-object v0
.end method

.method public setDim(Lorg/jcodec/common/model/Size;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/api/MediaInfo;->dim:Lorg/jcodec/common/model/Size;

    return-void
.end method

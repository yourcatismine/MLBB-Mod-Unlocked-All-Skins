.class public interface abstract Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;
.super Ljava/lang/Object;
.source "QiniuShortVideo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "VideoGenerateListener"
.end annotation


# virtual methods
.method public abstract onCanceled()V
.end method

.method public abstract onFailed(I)V
.end method

.method public abstract onProgress(F)V
.end method

.method public abstract onSucceeded(Ljava/lang/String;)V
.end method

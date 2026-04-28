.class public interface abstract Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;
.super Ljava/lang/Object;
.source "Z7Extractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/Z7Extractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IExtractCallback"
.end annotation


# virtual methods
.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onGetFileNum(I)V
.end method

.method public abstract onProgress(Ljava/lang/String;J)V
.end method

.method public abstract onStart()V
.end method

.method public abstract onSucceed()V
.end method

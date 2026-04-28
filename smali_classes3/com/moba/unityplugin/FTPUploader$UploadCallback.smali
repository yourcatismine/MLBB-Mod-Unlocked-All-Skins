.class public interface abstract Lcom/moba/unityplugin/FTPUploader$UploadCallback;
.super Ljava/lang/Object;
.source "FTPUploader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/FTPUploader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "UploadCallback"
.end annotation


# virtual methods
.method public abstract onConnectFailed(Ljava/lang/String;)V
.end method

.method public abstract onFileUploadFailed(Ljava/lang/String;)V
.end method

.method public abstract onFileUploaded(Ljava/lang/String;)V
.end method

.method public abstract onUploadComplete()V
.end method

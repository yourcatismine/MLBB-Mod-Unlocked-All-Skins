.class Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;
.super Ljava/lang/Object;
.source "PLShortVideoUploader.java"

# interfaces
.implements Lcom/qiniu/android/storage/UpProgressHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public progress(Ljava/lang/String;D)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->access$100(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->access$100(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLUploadProgressListener;->onUploadProgress(Ljava/lang/String;D)V

    :cond_0
    return-void
.end method

.class Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;
.super Ljava/lang/Object;
.source "PLShortVideoUploader.java"

# interfaces
.implements Lcom/qiniu/android/storage/UpCompletionHandler;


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

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public complete(Ljava/lang/String;Lcom/qiniu/android/http/ResponseInfo;Lorg/json/JSONObject;)V
    .locals 0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->access$200(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lcom/qiniu/android/http/ResponseInfo;->isOK()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->access$200(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;

    move-result-object p1

    invoke-interface {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;->onUploadVideoSuccess(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader$d;->a:Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;->access$200(Lcom/qiniu/pili/droid/shortvideo/PLShortVideoUploader;)Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;

    move-result-object p1

    iget p3, p2, Lcom/qiniu/android/http/ResponseInfo;->statusCode:I

    iget-object p2, p2, Lcom/qiniu/android/http/ResponseInfo;->error:Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadResultListener;->onUploadVideoFailed(ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

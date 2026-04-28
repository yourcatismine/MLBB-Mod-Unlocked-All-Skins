.class Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;
.super Ljava/lang/Object;
.source "QiniuShortVideo.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->generateCompositionVideoWithTimeArray(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;


# direct methods
.method constructor <init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressUpdate(F)V
    .locals 4

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    const-string v1, "QiniuShortVideo"

    if-eqz v0, :cond_0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float v0, v0, p1

    float-to-int v0, v0

    rem-int/lit8 v2, v0, 0x19

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "generateCompositionVideoWithTimeArray, onProgressUpdate: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onProgress(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, onProgressUpdate, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onSaveVideoCanceled()V
    .locals 4

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    const-string v1, "QiniuShortVideo"

    if-eqz v0, :cond_0

    const-string v0, "generateCompositionVideoWithTimeArray, onSaveVideoCanceled"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onCanceled()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "generateCompositionVideoWithTimeArray, onSaveVideoCanceled, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onSaveVideoFailed(I)V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    const-string v1, "QiniuShortVideo"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, onSaveVideoFailed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onFailed(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, onSaveVideoFailed, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onSaveVideoSuccess(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    const-string v1, "QiniuShortVideo"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, onSaveVideoSuccess: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$1;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    invoke-static {v0}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$100(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;)Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$VideoGenerateListener;->onSucceeded(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "generateCompositionVideoWithTimeArray, onSaveVideoSuccess, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

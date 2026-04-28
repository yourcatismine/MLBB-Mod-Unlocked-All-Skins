.class Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;
.super Ljava/lang/Object;
.source "QiniuShortVideo.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;


# direct methods
.method constructor <init>(Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;->this$1:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressUpdate(F)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    rem-int/lit8 v0, p1, 0x19

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "generateCompositionVideoWithTimeArray, onProgressUpdate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QiniuShortVideo"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onSaveVideoCanceled()V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "QiniuShortVideo"

    const-string v1, "generateCompositionVideoWithTimeArray, onSaveVideoCanceled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;->this$1:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;

    iget-object v0, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    return-void
.end method

.method public onSaveVideoFailed(I)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "generateCompositionVideoWithTimeArray, onSaveVideoFailed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QiniuShortVideo"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;->this$1:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;

    iget-object p1, p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    return-void
.end method

.method public onSaveVideoSuccess(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "generateCompositionVideoWithTimeArray, onSaveVideoSuccess: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QiniuShortVideo"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2$1;->this$1:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;

    iget-object p1, p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo$2;->this$0:Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/muf/sdk/qiniushortvideo/QiniuShortVideo;->isRuningComposition:Z

    return-void
.end method

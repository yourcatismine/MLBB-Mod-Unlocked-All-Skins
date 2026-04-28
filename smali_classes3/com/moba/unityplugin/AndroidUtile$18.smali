.class Lcom/moba/unityplugin/AndroidUtile$18;
.super Ljava/lang/Object;
.source "AndroidUtile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AndroidUtile;->BlowDetector(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$Amplitude:I

.field final synthetic val$FuncName:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$frequency:I

.field final synthetic val$gameObjectName:Ljava/lang/String;

.field final synthetic val$timeout:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$context:Landroid/content/Context;

    iput p2, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$Amplitude:I

    iput-object p3, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    iput p5, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$timeout:I

    iput p6, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$frequency:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "0"

    const-string v1, "MobaGame-AndroidUtile"

    :try_start_0
    new-instance v2, Landroid/media/MediaRecorder;

    invoke-direct {v2}, Landroid/media/MediaRecorder;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/blow.3gp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->prepare()V

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->start()V

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v2}, Landroid/media/MediaRecorder;->getMaxAmplitude()I

    move-result v5

    int-to-double v5, v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v5, v7

    if-lez v9, :cond_0

    invoke-static {v5, v6}, Ljava/lang/Math;->log10(D)D

    move-result-wide v5

    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    mul-double v5, v5, v7

    goto :goto_1

    :cond_0
    const-wide/16 v5, 0x0

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "BlowDetector, db: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget v7, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$Amplitude:I

    int-to-double v7, v7

    cmpl-double v9, v5, v7

    if-lez v9, :cond_2

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->release()V

    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    const-string v5, "1"

    invoke-static {v2, v4, v5}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    iget v5, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$timeout:I

    if-lt v4, v5, :cond_4

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->release()V

    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    invoke-static {v2, v4, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_3

    :cond_4
    iget v5, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$frequency:I

    add-int/2addr v4, v5

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BlowDetector , e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$gameObjectName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtile$18;->val$FuncName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void
.end method

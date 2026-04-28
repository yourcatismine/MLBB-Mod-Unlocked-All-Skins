.class Lcom/moba/unityplugin/Wallpaper$2;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread$CreatedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Wallpaper;->createVideo(Landroid/content/Context;Ljava/util/List;Ljava/io/File;IIIILcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/Wallpaper;

.field private final synthetic val$completedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

.field private final synthetic val$progressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

.field private final synthetic val$threadProgressScale:F

.field private final synthetic val$videoOutputFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Wallpaper;FLcom/moba/unityplugin/Wallpaper$ProgressCallback;Ljava/io/File;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    iput p2, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$threadProgressScale:F

    iput-object p3, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$progressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    iput-object p4, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$videoOutputFile:Ljava/io/File;

    iput-object p5, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$completedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletedNotify(IZLjava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v0}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p2, :cond_7

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    :try_start_0
    iget-object v4, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_6

    const v3, 0x3f266666    # 0.65f

    mul-float v2, v2, v3

    const/high16 v3, 0x3e800000    # 0.25f

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v3}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "Wallpaper"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createVideo, VideoGenerateThread, onCompletedNotify, threadId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", succeeded: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", errorMsg: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", totalProgress: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const p1, 0x3f666666    # 0.9f

    cmpl-float p1, v2, p1

    if-ltz p1, :cond_8

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    :goto_1
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt p2, v2, :cond_5

    iget-object p2, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$videoOutputFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/moba/unityplugin/images2mp4/MP4ParserUtil;->merge(Ljava/lang/String;Ljava/util/ArrayList;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$progressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    if-eqz v2, :cond_2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v2, v3}, Lcom/moba/unityplugin/Wallpaper$ProgressCallback;->onNotify(F)V

    goto :goto_2

    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "Can not merge "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " videos into "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$videoOutputFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_2
    :goto_2
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v2

    if-nez v2, :cond_4

    :goto_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_3

    goto :goto_4

    :cond_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$completedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    if-eqz p1, :cond_8

    invoke-interface {p1, p2, p3}, Lcom/moba/unityplugin/Wallpaper$CompletedCallback;->onNotify(ZLjava/lang/String;)V

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-virtual {v2}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->getVideoOutputFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_1

    :cond_6
    iget-object v4, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-virtual {v4}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->getProgress()F

    move-result v4

    iget v5, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$threadProgressScale:F

    mul-float v4, v4, v5

    add-float/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_7
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$completedCallback:Lcom/moba/unityplugin/Wallpaper$CompletedCallback;

    if-eqz p1, :cond_8

    invoke-interface {p1, v1, p3}, Lcom/moba/unityplugin/Wallpaper$CompletedCallback;->onNotify(ZLjava/lang/String;)V

    :cond_8
    :goto_5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method

.method public onProgressNotify(IF)V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v0}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v3}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_2

    const v2, 0x3f266666    # 0.65f

    mul-float v1, v1, v2

    const/high16 v2, 0x3e800000    # 0.25f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "Wallpaper"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createVideo, VideoGenerateThread, onProgressNotify, threadId: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", progress: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", totalProgress: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$progressCallback:Lcom/moba/unityplugin/Wallpaper$ProgressCallback;

    if-eqz p1, :cond_1

    invoke-interface {p1, v1}, Lcom/moba/unityplugin/Wallpaper$ProgressCallback;->onNotify(F)V

    :cond_1
    monitor-exit v0

    return-void

    :cond_2
    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$2;->this$0:Lcom/moba/unityplugin/Wallpaper;

    invoke-static {v3}, Lcom/moba/unityplugin/Wallpaper;->access$4(Lcom/moba/unityplugin/Wallpaper;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;

    invoke-virtual {v3}, Lcom/moba/unityplugin/Wallpaper$VideoGenerateThread;->getProgress()F

    move-result v3

    iget v4, p0, Lcom/moba/unityplugin/Wallpaper$2;->val$threadProgressScale:F

    mul-float v3, v3, v4

    add-float/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

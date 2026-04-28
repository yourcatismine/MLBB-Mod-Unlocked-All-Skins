.class Lcom/moba/unityplugin/Wallpaper$1$2;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Lcom/moba/unityplugin/Wallpaper$CompletedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Wallpaper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/Wallpaper$1;

.field private final synthetic val$cacheIdentifier:Ljava/lang/String;

.field private final synthetic val$cacheVideoFile:Ljava/io/File;

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$copyFiles:Ljava/util/List;

.field private final synthetic val$fileNamePrefix:Ljava/lang/String;

.field private final synthetic val$fileType:Ljava/lang/String;

.field private final synthetic val$imageFilePaths:Ljava/util/List;

.field private final synthetic val$useCache:Z

.field private final synthetic val$videoFolder:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Wallpaper$1;Landroid/content/Context;ZLjava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    iput-object p2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$context:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$useCache:Z

    iput-object p4, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$videoFolder:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$cacheVideoFile:Ljava/io/File;

    iput-object p6, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$cacheIdentifier:Ljava/lang/String;

    iput-object p7, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$copyFiles:Ljava/util/List;

    iput-object p8, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$fileNamePrefix:Ljava/lang/String;

    iput-object p9, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$fileType:Ljava/lang/String;

    iput-object p10, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$imageFilePaths:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(ZLjava/lang/String;)V
    .locals 6

    const-string v0, "Wallpaper"

    const/4 v1, 0x0

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {p1}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperVideoFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_0
    iget-boolean v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$useCache:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v2, :cond_3

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$videoFolder:Ljava/lang/String;

    const-string v4, "MobileLegendsVideoWallpaper.mp4backup"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    goto :goto_0

    :cond_0
    move-object v2, p2

    goto :goto_1

    :catchall_1
    move-exception v3

    move-object v2, p2

    :goto_0
    :try_start_3
    iget-object v4, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object v4

    invoke-static {v4}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createLiveWallpaper, backup video file Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$cacheVideoFile:Ljava/io/File;

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->CopyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v3, :cond_2

    if-eqz v2, :cond_4

    :try_start_4
    invoke-static {v2}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    goto :goto_2

    :cond_2
    if-eqz v2, :cond_4

    :try_start_5
    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_6
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object v2

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, restore backup video file Throwable: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :cond_3
    :try_start_7
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$cacheVideoFile:Ljava/io/File;

    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p1

    const/4 v3, 0x0

    :goto_2
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object v2

    invoke-static {v2}, Lcom/moba/unityplugin/Wallpaper;->access$0(Lcom/moba/unityplugin/Wallpaper;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "createLiveWallpaper, copy video file Throwable: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_3
    if-eqz v3, :cond_8

    iget-boolean p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$useCache:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {p1}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$cacheIdentifier:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperCacheFolderPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_5
    :goto_4
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$copyFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt v1, p1, :cond_6

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {p1}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object p1

    const-string p2, ""

    const/4 v0, 0x1

    invoke-static {p1, v0, p2}, Lcom/moba/unityplugin/Wallpaper;->access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V

    goto :goto_5

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$fileNamePrefix:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$fileType:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-boolean v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$useCache:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$copyFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/moba/unityplugin/Utile;->CopyFile(Ljava/io/File;Ljava/io/File;)Z

    :cond_7
    iget-object v2, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$copyFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$videoFolder:Ljava/lang/String;

    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->CopyFile(Ljava/io/File;Ljava/io/File;)Z

    move v1, v0

    goto :goto_4

    :cond_8
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {p1}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object p1

    const-string p2, "can not copy video"

    invoke-static {p1, v1, p2}, Lcom/moba/unityplugin/Wallpaper;->access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V

    :goto_5
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$copyFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->val$imageFilePaths:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    goto :goto_6

    :cond_9
    iget-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$2;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {p1}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object p1

    invoke-static {p1, v1, p2}, Lcom/moba/unityplugin/Wallpaper;->access$2(Lcom/moba/unityplugin/Wallpaper;ZLjava/lang/String;)V

    :goto_6
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

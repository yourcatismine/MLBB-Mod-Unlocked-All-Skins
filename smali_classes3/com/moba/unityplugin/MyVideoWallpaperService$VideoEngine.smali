.class final Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;
.super Landroid/service/wallpaper/WallpaperService$Engine;
.source "MyVideoWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/MyVideoWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "VideoEngine"
.end annotation


# instance fields
.field mediaPlayer:Landroid/media/MediaPlayer;

.field final synthetic this$0:Lcom/moba/unityplugin/MyVideoWallpaperService;


# direct methods
.method private constructor <init>(Lcom/moba/unityplugin/MyVideoWallpaperService;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->this$0:Lcom/moba/unityplugin/MyVideoWallpaperService;

    invoke-direct {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;-><init>(Landroid/service/wallpaper/WallpaperService;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moba/unityplugin/MyVideoWallpaperService;Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;-><init>(Lcom/moba/unityplugin/MyVideoWallpaperService;)V

    return-void
.end method

.method private createMediaPlayer(Landroid/view/SurfaceHolder;)V
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, v0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->getVideoFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->this$0:Lcom/moba/unityplugin/MyVideoWallpaperService;

    invoke-virtual {p1, v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setVideoScalingMode(I)V

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine$1;-><init>(Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private destroyMediaPlayer()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    :cond_1
    return-void
.end method

.method private getVideoFile(Landroid/content/Context;)Ljava/io/File;
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.moba.unityplugin.Wallpaper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "getWallpaperVideoFile"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v3

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v5, [Ljava/lang/Object;

    aput-object p1, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p1

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MyVideoWallpaperService, VideoEngine, getVideoFile Throwable:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/view/SurfaceHolder;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    return-void
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceChanged(Landroid/view/SurfaceHolder;III)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    return-void
.end method

.method public onSurfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceCreated(Landroid/view/SurfaceHolder;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->createMediaPlayer(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    invoke-direct {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->destroyMediaPlayer()V

    return-void
.end method

.method public onVisibilityChanged(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onVisibilityChanged(Z)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->isPreview()Z

    iget-object v0, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

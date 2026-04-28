.class Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine$1;
.super Ljava/lang/Object;
.source "MyVideoWallpaperService.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->createMediaPlayer(Landroid/view/SurfaceHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine$1;->this$1:Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 0

    iget-object p1, p0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine$1;->this$1:Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;

    iget-object p1, p1, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.class public final Lcom/moba/unityplugin/WallpaperManager;
.super Ljava/lang/Object;
.source "WallpaperManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WallpaperManager"

.field private static mDebug:Z = false

.field private static mGameObjectName:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Cancel()V
    .locals 2

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "WallpaperManager"

    const-string v1, "Cancel"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/Wallpaper;->cancel()V

    return-void
.end method

.method public static ClearWallpaper(Landroid/app/Activity;)Z
    .locals 3

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    const-string v1, "WallpaperManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ClearWallpaper, activity: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/WallpaperManager;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ClearWallpaper, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static CreateLiveWallpaper(Ljava/lang/String;)V
    .locals 4

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CreateLiveWallpaper, parametersJson: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WallpaperManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/WallpaperManager$1;

    invoke-direct {v2}, Lcom/moba/unityplugin/WallpaperManager$1;-><init>()V

    new-instance v3, Lcom/moba/unityplugin/WallpaperManager$2;

    invoke-direct {v3}, Lcom/moba/unityplugin/WallpaperManager$2;-><init>()V

    invoke-virtual {v0, v1, p0, v2, v3}, Lcom/moba/unityplugin/Wallpaper;->createLiveWallpaper(Landroid/content/Context;Ljava/lang/String;Lcom/moba/unityplugin/Wallpaper$ProgressCallback;Lcom/moba/unityplugin/Wallpaper$CompletedCallback;)V

    return-void
.end method

.method public static GetWallpaperCacheFolderPath(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperCacheFolderPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static GetWallpaperFolderPath(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperFolderPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static GetWallpaperVideoCacheFilePath(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperVideoCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static GetWallpaperVideoFilePath(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/Wallpaper;->getWallpaperVideoFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static SetCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    sput-object p0, Lcom/moba/unityplugin/WallpaperManager;->mGameObjectName:Ljava/lang/String;

    :cond_0
    sget-boolean p0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SetCallback, gameObjectName: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/WallpaperManager;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", parametersJson: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WallpaperManager"

    invoke-static {p1, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static SetDebug(Z)V
    .locals 1

    sput-boolean p0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    invoke-static {}, Lcom/moba/unityplugin/Wallpaper;->getInstance()Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/Wallpaper;->setDebug(Z)V

    return-void
.end method

.method public static SetLiveWallpaper(Landroid/app/Activity;)Z
    .locals 4

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    const-string v1, "WallpaperManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SetLiveWallpaper, activity: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/moba/unityplugin/MyVideoWallpaperService;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.service.wallpaper.CHANGE_LIVE_WALLPAPER"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SetLiveWallpaper, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic access$0()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/WallpaperManager;->mDebug:Z

    return v0
.end method

.method static synthetic access$1()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/WallpaperManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

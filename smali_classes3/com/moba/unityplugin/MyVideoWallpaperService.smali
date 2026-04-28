.class public Lcom/moba/unityplugin/MyVideoWallpaperService;
.super Landroid/service/wallpaper/WallpaperService;
.source "MyVideoWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyVideoWallpaperService"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/service/wallpaper/WallpaperService;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .locals 2

    new-instance v0, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine;-><init>(Lcom/moba/unityplugin/MyVideoWallpaperService;Lcom/moba/unityplugin/MyVideoWallpaperService$VideoEngine-IA;)V

    return-object v0
.end method

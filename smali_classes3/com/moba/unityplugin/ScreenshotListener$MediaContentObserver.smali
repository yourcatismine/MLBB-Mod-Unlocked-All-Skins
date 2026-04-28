.class final Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;
.super Landroid/database/ContentObserver;
.source "ScreenshotListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/ScreenshotListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MediaContentObserver"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;
    }
.end annotation


# instance fields
.field private mChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

.field private mContentUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Landroid/os/Handler;Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;)V
    .locals 0

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;->mContentUri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;->mChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;->mChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;->mContentUri:Landroid/net/Uri;

    invoke-interface {p1, v0}, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;->onNotify(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

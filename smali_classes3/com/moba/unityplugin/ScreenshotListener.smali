.class public final Lcom/moba/unityplugin/ScreenshotListener;
.super Ljava/lang/Object;
.source "ScreenshotListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;,
        Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;,
        Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;
    }
.end annotation


# static fields
.field private static final MEDIA_PROJECTIONS:[Ljava/lang/String;

.field private static final MEDIA_PROJECTIONS_API_16:[Ljava/lang/String;

.field private static final MEDIA_PROJECTIONS_API_Q:[Ljava/lang/String;

.field private static final SAVE_SCREENSHOT_FILE_NAME:Ljava/lang/String; = "sdk_screenshot.jpg"

.field private static final TAG:Ljava/lang/String; = "ScreenshotListener"

.field private static mInstance:Lcom/moba/unityplugin/ScreenshotListener;

.field private static mKeywords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContentUri:Landroid/net/Uri;

.field private mContext:Landroid/content/Context;

.field private mCopyFilePath:Ljava/lang/String;

.field private mDebug:Z

.field private mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

.field private mFilePath:Ljava/lang/String;

.field private final mHasCallbackPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

.field private mIsListened:Z

.field private mLastNotifiedURIInfos:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;

.field private mNotifyThread:Ljava/lang/Thread;

.field private mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

.field private mStartListenTime:J

.field private final mUIHandler:Landroid/os/Handler;

.field private onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mLastNotifiedURIInfos:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmNotifyThread(Lcom/moba/unityplugin/ScreenshotListener;Ljava/lang/Thread;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mNotifyThread:Ljava/lang/Thread;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckNotifyThread(Lcom/moba/unityplugin/ScreenshotListener;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ScreenshotListener;->checkNotifyThread()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monMediaContentChanged(Lcom/moba/unityplugin/ScreenshotListener;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Landroid/net/Uri;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 8

    const-string v0, "datetaken"

    const-string v1, "date_added"

    const-string v2, "_id"

    const-string v3, "_data"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->MEDIA_PROJECTIONS:[Ljava/lang/String;

    const-string v1, "_id"

    const-string v2, "_data"

    const-string v3, "datetaken"

    const-string/jumbo v4, "width"

    const-string v5, "height"

    const-string v6, "date_added"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->MEDIA_PROJECTIONS_API_16:[Ljava/lang/String;

    const-string v1, "_id"

    const-string v2, "relative_path"

    const-string v3, "_display_name"

    const-string v4, "datetaken"

    const-string/jumbo v5, "width"

    const-string v6, "height"

    const-string v7, "date_added"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->MEDIA_PROJECTIONS_API_Q:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mInstance:Lcom/moba/unityplugin/ScreenshotListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mHasCallbackPaths:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mCopyFilePath:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    const-string v2, ""

    iput-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mFilePath:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mStartListenTime:J

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mUIHandler:Landroid/os/Handler;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    iput-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mNotifyThread:Ljava/lang/Thread;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mLastNotifiedURIInfos:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    const-string/jumbo v1, "screenshot"

    const-string/jumbo v2, "screen shot"

    const-string/jumbo v3, "screen-shot"

    const-string/jumbo v4, "screen_shot"

    const-string/jumbo v5, "screencapture"

    const-string/jumbo v6, "screen capture"

    const-string/jumbo v7, "screen-capture"

    const-string/jumbo v8, "screen_capture"

    const-string/jumbo v9, "screencap"

    const-string/jumbo v10, "screen cap"

    const-string/jumbo v11, "screen-cap"

    const-string/jumbo v12, "screen_cap"

    const-string/jumbo v13, "\u622a\u5c4f"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method private checkCallback(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mHasCallbackPaths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mHasCallbackPaths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x14

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mHasCallbackPaths:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mHasCallbackPaths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v2
.end method

.method private checkNotifyThread()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mNotifyThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/ScreenshotListener$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ScreenshotListener$2;-><init>(Lcom/moba/unityplugin/ScreenshotListener;)V

    const-string v2, "ScreenshotListener-checkNotifyThread"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mNotifyThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-boolean v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkNotifyThread, run, new thread Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScreenshotListener"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private checkScreenShot(Ljava/lang/String;J)Z
    .locals 4

    iget-wide v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mStartListenTime:J

    const/4 v2, 0x0

    cmp-long v3, p2, v0

    if-ltz v3, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p2

    const-wide/16 p2, 0x2710

    cmp-long v3, v0, p2

    if-lez v3, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    :goto_0
    sget-object p3, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge p2, p3, :cond_3

    sget-object p3, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v2
.end method

.method public static getInstance()Lcom/moba/unityplugin/ScreenshotListener;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mInstance:Lcom/moba/unityplugin/ScreenshotListener;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/ScreenshotListener;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/ScreenshotListener;->mInstance:Lcom/moba/unityplugin/ScreenshotListener;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/ScreenshotListener;

    invoke-direct {v1}, Lcom/moba/unityplugin/ScreenshotListener;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/ScreenshotListener;->mInstance:Lcom/moba/unityplugin/ScreenshotListener;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mInstance:Lcom/moba/unityplugin/ScreenshotListener;

    return-object v0
.end method

.method private handleMediaRowData(Ljava/lang/String;J)V
    .locals 4

    const-string v0, "ScreenshotListener"

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lcom/moba/unityplugin/ScreenshotListener;->checkScreenShot(Ljava/lang/String;J)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ", dateTaken: "

    const-string v3, "handleMediaRowData, data: "

    if-eqz v1, :cond_1

    :try_start_1
    iget-boolean v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

    if-eqz p1, :cond_2

    const-string p1, "please_use_unity_screenshot"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/ScreenshotListener;->onScreenshot(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-boolean v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " may not be a sreenshot"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-boolean p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "handleMediaRowData, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    return-void
.end method

.method private onMediaContentChanged(Landroid/net/Uri;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    const-string v9, ""

    const-string v10, "date_added"

    const-string v11, "onMediaContentChanged, null, , Throwable: "

    const-string v12, "onMediaContentChanged, null, DESC, Throwable: "

    const-string v13, "onMediaContentChanged, null, DESC limit 1, Throwable: "

    const-string v14, "onMediaContentChanged, MEDIA_PROJECTIONS, DESC, Throwable: "

    const-string v15, "onMediaContentChanged, MEDIA_PROJECTIONS, DESC limit 1, Throwable: "

    iput-object v8, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    iget-boolean v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez v8, :cond_1

    return-void

    :cond_1
    iget-boolean v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    const-string v7, "ScreenshotListener"

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMediaContentChanged, contentUri: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    const-string v0, "%s >= ? and %s <= ?"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v10, v5, v6

    const/16 v16, 0x1

    aput-object v10, v5, v16

    invoke-static {v0, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    new-array v5, v4, [Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const-wide/16 v18, 0xa

    move-object/from16 v20, v7

    sub-long v6, v2, v18

    :try_start_1
    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v5, v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v16

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v0, v7, :cond_3

    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->MEDIA_PROJECTIONS_API_Q:[Ljava/lang/String;

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->MEDIA_PROJECTIONS_API_16:[Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    :goto_0
    move-object/from16 v16, v0

    :try_start_2
    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v0, "date_added DESC limit 1"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v3, p1

    move-object/from16 v4, v16

    move-object/from16 v18, v5

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    move-object/from16 v8, v20

    move-object v7, v0

    :try_start_3
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object/from16 v18, v5

    move-object/from16 v8, v20

    :goto_1
    :try_start_4
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :cond_4
    const/4 v0, 0x0

    :goto_2
    move-object v15, v0

    if-nez v15, :cond_5

    :try_start_5
    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v7, "date_added DESC"

    move-object/from16 v3, p1

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_6
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :cond_5
    :goto_3
    if-nez v15, :cond_6

    :try_start_7
    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const-string v7, "date_added DESC limit 1"

    move-object/from16 v3, p1

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :try_start_8
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :cond_6
    :goto_4
    if-nez v15, :cond_7

    :try_start_9
    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const-string v7, "date_added DESC"

    move-object/from16 v3, p1

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    :try_start_a
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_7
    :goto_5
    if-nez v15, :cond_8

    :try_start_b
    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const-string v7, "date_added"

    move-object/from16 v3, p1

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :try_start_c
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_6
    if-nez v15, :cond_a

    iget-boolean v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v0, :cond_9

    const-string v0, "onMediaContentChanged, cursor is null"

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    const-string v0, "cursor is null"

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_c

    iget-boolean v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v0, :cond_b

    const-string v0, "onMediaContentChanged, cursor can not moveToFirst"

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    const-string v0, "cursor can not moveToFirst"

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-direct {v1, v9}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_d

    const-string v0, "relative_path"

    goto :goto_7

    :cond_d
    const-string v0, "_data"

    :goto_7
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    const-string v2, "datetaken"

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v15, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_f

    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_e

    const-string v2, "onMediaContentChanged, dateTaken < 0"

    invoke-static {v8, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    invoke-interface {v15, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    :cond_f
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_13

    iget-object v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mCopyFilePath:Ljava/lang/String;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_8

    :cond_10
    const-string v0, "_display_name"

    invoke-interface {v15, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v15, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/ScreenshotListener;->checkCallback(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    return-void

    :cond_11
    :goto_8
    iget-boolean v0, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v0, :cond_12

    const-string v0, "onMediaContentChanged, mCopyFilePath is null or empty"

    invoke-static {v8, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    return-void

    :cond_13
    invoke-direct {v1, v0}, Lcom/moba/unityplugin/ScreenshotListener;->checkCallback(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    return-void

    :cond_14
    invoke-direct {v1, v0, v2, v3}, Lcom/moba/unityplugin/ScreenshotListener;->handleMediaRowData(Ljava/lang/String;J)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object/from16 v8, v20

    goto :goto_9

    :catchall_8
    move-exception v0

    move-object v8, v7

    :goto_9
    iget-boolean v2, v1, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_15

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onMediaContentChanged, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Ljava/lang/String;)V

    :goto_a
    return-void
.end method

.method private onMediaContentChanged(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;->onNotify(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private onScreenshot(Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mFilePath:Ljava/lang/String;

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;->onNotify(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addKeyword(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public redo()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChanged(Landroid/net/Uri;)V

    return-void
.end method

.method public removeKeyword(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/ScreenshotListener;->mKeywords:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setCopyFilePath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mCopyFilePath:Ljava/lang/String;

    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    return-void
.end method

.method public startListen(Landroid/content/Context;Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;)V
    .locals 5

    const-string/jumbo v0, "startListen, Throwable: "

    const-string v1, "ScreenshotListener"

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "startListen, context is null"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    iget-boolean v2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    if-eqz v2, :cond_2

    return-void

    :cond_2
    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;

    iput-object p3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mStartListenTime:J

    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    if-nez p1, :cond_3

    new-instance p1, Lcom/moba/unityplugin/ScreenshotListener$1;

    invoke-direct {p1, p0}, Lcom/moba/unityplugin/ScreenshotListener$1;-><init>(Lcom/moba/unityplugin/ScreenshotListener;)V

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    :cond_3
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1d

    const/4 p3, 0x1

    if-lt p1, p2, :cond_4

    const/4 p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    :try_start_0
    new-instance p2, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mUIHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    invoke-direct {p2, v2, v3, v4}, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;-><init>(Landroid/net/Uri;Landroid/os/Handler;Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;)V

    iput-object p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    iget-object p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    invoke-virtual {p2, v2, p1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iput-boolean p3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    iget-boolean v2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    :try_start_1
    new-instance p2, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mUIHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    invoke-direct {p2, v2, v3, v4}, Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;-><init>(Landroid/net/Uri;Landroid/os/Handler;Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;)V

    iput-object p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    iget-object p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    invoke-virtual {p2, v2, p1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iput-boolean p3, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    iget-boolean p2, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    iget-boolean p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    if-eqz p1, :cond_7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mStartListenTime:J

    :cond_7
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    return-void
.end method

.method public stopListen()V
    .locals 5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mScreenshotCallback:Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mStartListenTime:J

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->onMediaContentChangedCallback:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;

    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContentUri:Landroid/net/Uri;

    iget-boolean v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mIsListened:Z

    iget-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    const-string/jumbo v2, "stopListen, Throwable: "

    const-string v3, "ScreenshotListener"

    if-eqz v1, :cond_2

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-boolean v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mInternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    if-eqz v1, :cond_4

    :try_start_1
    iget-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    iget-boolean v4, p0, Lcom/moba/unityplugin/ScreenshotListener;->mDebug:Z

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iput-object v0, p0, Lcom/moba/unityplugin/ScreenshotListener;->mExternalObserver:Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver;

    :cond_4
    return-void
.end method

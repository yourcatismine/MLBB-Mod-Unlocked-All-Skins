.class public Lcom/moba/unityplugin/NativeVideoPlayer;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NativeVideoPlayer"

.field private static mFillScreen:Z = true

.field private static sInstance:Lcom/moba/unityplugin/NativeVideoPlayer;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mClickView:Landroid/view/View;

.field private mCloseButton:Landroid/widget/ImageView;

.field private mIsPlaying:Z

.field private mPlayCallback:Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

.field private mSkipTextView:Landroid/widget/TextView;

.field private mSkipTime:I

.field private mVideoCurPosition:I

.field private mVideoLayout:Landroid/widget/FrameLayout;

.field private mVideoPath:Ljava/lang/String;

.field private mVideoView:Landroid/widget/VideoView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClickView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mClickView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mCloseButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlayCallback(Lcom/moba/unityplugin/NativeVideoPlayer;)Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mPlayCallback:Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoCurPosition(Lcom/moba/unityplugin/NativeVideoPlayer;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoCurPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoPath(Lcom/moba/unityplugin/NativeVideoPlayer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoView:Landroid/widget/VideoView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmClickView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mClickView:Landroid/view/View;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mCloseButton:Landroid/widget/ImageView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsPlaying(Lcom/moba/unityplugin/NativeVideoPlayer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPlayCallback(Lcom/moba/unityplugin/NativeVideoPlayer;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mPlayCallback:Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTextView:Landroid/widget/TextView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVideoCurPosition(Lcom/moba/unityplugin/NativeVideoPlayer;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoCurPosition:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/FrameLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/VideoView;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoView:Landroid/widget/VideoView;

    return-void
.end method

.method static bridge synthetic -$$Nest$monClosed(Lcom/moba/unityplugin/NativeVideoPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onClosed()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFinished(Lcom/moba/unityplugin/NativeVideoPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onFinished()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveAllVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->removeAllVideoView()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetmFillScreen()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NativeVideoPlayer;->mFillScreen:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mPlayCallback:Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    const/4 v2, -0x1

    iput v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    iput v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoCurPosition:I

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoView:Landroid/widget/VideoView;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mClickView:Landroid/view/View;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTextView:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mCloseButton:Landroid/widget/ImageView;

    return-void
.end method

.method public static Destroy()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onDestroy()V

    return-void
.end method

.method public static IsPlaying()Z
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->isPlaying()Z

    move-result v0

    return v0
.end method

.method public static Pause()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onPause()V

    return-void
.end method

.method public static Play(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V
    .locals 6

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/moba/unityplugin/NativeVideoPlayer;->play(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V

    return-void
.end method

.method public static Resume()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onResume()V

    return-void
.end method

.method public static getInstance()Lcom/moba/unityplugin/NativeVideoPlayer;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/NativeVideoPlayer;->sInstance:Lcom/moba/unityplugin/NativeVideoPlayer;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/NativeVideoPlayer;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/NativeVideoPlayer;->sInstance:Lcom/moba/unityplugin/NativeVideoPlayer;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-direct {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/NativeVideoPlayer;->sInstance:Lcom/moba/unityplugin/NativeVideoPlayer;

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
    sget-object v0, Lcom/moba/unityplugin/NativeVideoPlayer;->sInstance:Lcom/moba/unityplugin/NativeVideoPlayer;

    return-object v0
.end method

.method private isFileInPath(Ljava/lang/String;)Z
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isFileInPath, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NativeVideoPlayer"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private onClosed()V
    .locals 4

    const-string v0, "onClosed"

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$5;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$5;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onClosed, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    return-void
.end method

.method private onFinished()V
    .locals 4

    const-string v0, "onFinished"

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$4;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$4;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onFinished, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    return-void
.end method

.method private removeAllVideoView()V
    .locals 4

    const-string v0, "removeAllVideoView"

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoView:Landroid/widget/VideoView;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mClickView:Landroid/view/View;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTextView:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mCloseButton:Landroid/widget/ImageView;

    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoLayout:Landroid/widget/FrameLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeAllVideoView, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static setFillScreen(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mFillScreen:Z

    return-void
.end method


# virtual methods
.method public isPlaying()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    return v0
.end method

.method public onDestroy()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "NativeVideoPlayer"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->removeAllVideoView()V

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    return-void
.end method

.method public onPause()V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "onPause"

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$2;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$2;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPause, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 5

    iget-boolean v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mIsPlaying:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "onResume"

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$3;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$3;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onResume, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public play(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V
    .locals 2

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->removeAllVideoView()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "play, activity: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", videoPath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", skipTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", skipText: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p2, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mPlayCallback:Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    invoke-direct {p0, p2}, Lcom/moba/unityplugin/NativeVideoPlayer;->isFileInPath(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "play, video is not exist in path: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mVideoPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onFinished()V

    return-void

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mActivity:Landroid/app/Activity;

    iput p3, p0, Lcom/moba/unityplugin/NativeVideoPlayer;->mSkipTime:I

    :try_start_0
    new-instance p2, Lcom/moba/unityplugin/NativeVideoPlayer$1;

    invoke-direct {p2, p0, p4}, Lcom/moba/unityplugin/NativeVideoPlayer$1;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "play, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/moba/unityplugin/NativeVideoPlayer;->onFinished()V

    :goto_0
    return-void
.end method

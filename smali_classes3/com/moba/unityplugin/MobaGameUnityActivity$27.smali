.class Lcom/moba/unityplugin/MobaGameUnityActivity$27;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->removeAllSplashVideoViews(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "UnityPlayer, SplashScreen, removeAllSplashVideoViews, stopPlayback Throwable: "

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/Runnable;)V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "UnityPlayer, SplashScreen, removeAllSplashVideoViews, removeCallbacks Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-wide/16 v3, 0x1

    :try_start_1
    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_1

    :try_start_2
    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v5

    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v1

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/VideoView;)V

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$27$1;

    invoke-direct {v5, p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity$27$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$27;Landroid/view/View;)V

    invoke-virtual {v1, v5, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "UnityPlayer, SplashScreen, removeAllSplashVideoViews, SplashVideoView Throwable: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_2
    :try_start_4
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v1

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$27;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/ImageView;)V

    new-instance v2, Lcom/moba/unityplugin/MobaGameUnityActivity$27$2;

    invoke-direct {v2, p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity$27$2;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$27;Landroid/view/View;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UnityPlayer, SplashScreen, removeAllSplashVideoViews, SplashVideoImageView Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_3
    return-void
.end method

.class Lcom/moba/unityplugin/MobaGameUnityActivity$23;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->playSplashVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$from:Ljava/lang/String;

.field final synthetic val$videoFolder:Ljava/lang/String;

.field final synthetic val$videoName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$videoFolder:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$videoName:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "null"

    const-string v2, "UnityPlayer, SplashScreen, from: "

    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$videoFolder:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$videoName:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mgetVideoPath(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x11

    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v7, 0x0

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v9, Landroid/widget/ImageView;

    iget-object v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v9, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-static {v8, v9}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/ImageView;)V

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v8}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v8

    const/high16 v9, -0x1000000

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v8}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v8}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setAlpha(F)V

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v8}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;

    move-result-object v8

    iget-object v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v10}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v10

    invoke-virtual {v8, v10, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/ImageView;->bringToFront()V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v5, 0x1

    :try_start_1
    sget-object v6, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v8, "OP5AE7L1"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    const-string v6, "0"

    const-string v8, "SDK_playLogo_fixUI"

    if-nez v7, :cond_1

    :try_start_2
    const-string v7, "1"

    iget-object v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v10, v8, v6}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    :cond_1
    if-eqz v7, :cond_2

    iget-object v7, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v7, v8, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v7, Lcom/moba/unityplugin/FillScreenVideoView;

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v7, v8}, Lcom/moba/unityplugin/FillScreenVideoView;-><init>(Landroid/content/Context;)V

    invoke-static {v6, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/VideoView;)V

    goto :goto_1

    :cond_2
    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v7, Landroid/widget/VideoView;

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v7, v8}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    invoke-static {v6, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/VideoView;)V

    :goto_1
    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/widget/VideoView;->setAlpha(F)V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/widget/VideoView;->setZOrderOnTop(Z)V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/widget/VideoView;->setZOrderMediaOverlay(Z)V

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/VideoView;->bringToFront()V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v4

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;)V

    invoke-virtual {v4, v5}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v4

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;)V

    invoke-virtual {v4, v5}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v4

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;)V

    invoke-virtual {v4, v5}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3
    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {v4, v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/os/Handler;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;

    invoke-direct {v5, p0, v3}, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/Runnable;)V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v4

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    move-object v4, v1

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", playSplashVideo, videoPath is null or empty"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v3

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v3, v4, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    move-object v5, v1

    :goto_3
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-PathEmpty"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v2, :cond_7

    goto :goto_4

    :cond_7
    move-object v2, v1

    :goto_4
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", playSplashVideo, Throwable: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v3, :cond_8

    move-object v1, v3

    :cond_8
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-Throwable"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    :goto_5
    return-void
.end method

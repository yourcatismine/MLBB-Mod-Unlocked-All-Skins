.class Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashVideoDuration(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "UnityPlayer, SplashScreen, from: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "null"

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", playSplashVideo, onPrepared, duration: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoDuration(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object p1

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoPrepared:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    return-void
.end method

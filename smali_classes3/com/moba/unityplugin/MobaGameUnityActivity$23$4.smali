.class Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$videoPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity$23;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->val$videoPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->val$videoPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, SplashScreen, from: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v2, v2, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    const-string v3, "null"

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v2, v2, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", playSplashVideo, setVideoPath, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v2, v2, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$4;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v3, v2, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-setVideoPath"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

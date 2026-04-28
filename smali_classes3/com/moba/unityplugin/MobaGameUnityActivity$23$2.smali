.class Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 3

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmIsSplashVideoCompleted(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    const-string v0, "null"

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, from: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", playSplashVideo, onCompletion"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object p1

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoCompletion:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v2, v2, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$2;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    :cond_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-onCompletion"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    return-void
.end method

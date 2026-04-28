.class Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "UnityPlayer, SplashScreen, from: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    const-string v1, "null"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", playSplashVideo, onError, what: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", extra: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MobaGameUnityActivity"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object p1

    sget-object p2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object p3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p1, p1, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object p3, p3, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$23$3;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    iget-object v1, p3, Lcom/moba/unityplugin/MobaGameUnityActivity$23;->val$from:Ljava/lang/String;

    :cond_1
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "-onError"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

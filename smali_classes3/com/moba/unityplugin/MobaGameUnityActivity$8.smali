.class Lcom/moba/unityplugin/MobaGameUnityActivity$8;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashLogo(Ljava/lang/String;)V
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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$8;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$8;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsSplashLogoPlaying(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashLogo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashLogoEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$8;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string/jumbo v1, "stopSplashLogo"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mremoveSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$8;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$monSplashLogoFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    return-void
.end method

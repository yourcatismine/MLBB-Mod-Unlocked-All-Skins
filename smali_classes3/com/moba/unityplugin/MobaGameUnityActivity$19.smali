.class Lcom/moba/unityplugin/MobaGameUnityActivity$19;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->StartGameFromNativeLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCheckStartGameFromNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginCopyLogicFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginCopyLogicSucceeded(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    const-string v1, "StartGameFromNativeLogin"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mcheckStartGame(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    return-void
.end method

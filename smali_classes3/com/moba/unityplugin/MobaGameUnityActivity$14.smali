.class Lcom/moba/unityplugin/MobaGameUnityActivity$14;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;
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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v0, "__SDKOverrideError__"

    const-string v1, ""

    invoke-static {p2, v0, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "preSetup, PreDownloadLogic.check: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmUsePreDownloadLogic(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], onFailed, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object p2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    if-eq p1, p2, :cond_2

    sget-object p2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    if-eq p1, p2, :cond_2

    sget-object p2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    if-ne p1, p2, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mdoPreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    goto :goto_1

    :cond_2
    :goto_0
    :try_start_0
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object p2

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kPreDownload:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kPreDownloadFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p2, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PreDownloadLogic-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mrestart(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public onSucceeded()V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "__SDKOverrideError__"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "preSetup, PreDownloadLogic.check: ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmUsePreDownloadLogic(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "], onSucceeded"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "1"

    const/4 v2, 0x1

    const-string v3, "__SDKOverrideExec__"

    invoke-static {v0, v3, v1, v2}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kPreDownload:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kPreDownloadSucceeded:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$14;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mdoPreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    return-void
.end method

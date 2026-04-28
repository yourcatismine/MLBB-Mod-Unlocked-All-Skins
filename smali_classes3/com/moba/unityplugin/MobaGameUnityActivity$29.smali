.class Lcom/moba/unityplugin/MobaGameUnityActivity$29;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->NotifyStartGameByUnityEngine()V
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
    .locals 9

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "NotifyStartGameByUnityEngine, start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v2

    const-string v1, "kStartEngine4167"

    const/16 v3, 0x1047

    invoke-static {v2, v1, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v1, "notification"

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/app/NotificationManager;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v4, "app_name"

    const-string/jumbo v5, "string"

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "Login finished, game is ready."

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_1

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "unity_engine_report_notice_start_game"

    const/4 v8, 0x0

    move-object v6, v1

    invoke-static/range {v2 .. v8}, Lcom/moba/unityplugin/PushNotifacationJobService;->DoSendNotificationByUnityEngine(Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    const-string/jumbo v4, "unity_engine_report_notice_start_game"

    const/4 v8, 0x0

    move-object v5, v1

    move-object v6, v7

    move-object v7, v8

    invoke-static/range {v2 .. v7}, Lcom/moba/unityplugin/PushNotifacationAlarmService;->DoSendNotificationByUnityEngine(Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "NotifyStartGameByUnityEngine, end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v2

    const-string v3, "kStartEngine4168"

    const/16 v4, 0x1048

    invoke-static {v2, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NotifyStartGameByUnityEngine, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

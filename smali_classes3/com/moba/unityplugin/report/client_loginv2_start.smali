.class public Lcom/moba/unityplugin/report/client_loginv2_start;
.super Ljava/lang/Object;
.source "client_loginv2_start.java"


# static fields
.field private static mReportOn:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Report(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const-string v0, "client_loginv2_start"

    invoke-static {p0, v0, p1}, Lcom/moba/unityplugin/report/client_loginv2_start;->report(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ReportUnityEngineStart(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "client_loginv2_unity_start"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_start;->report(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static report(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 21

    const-string/jumbo v0, "|"

    const-string/jumbo v1, "||"

    const-string v2, "2|"

    sget v3, Lcom/moba/unityplugin/report/client_loginv2_start;->mReportOn:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    const-string v3, "__client_loginv2_start_Report__"

    const-string v4, ""

    move-object/from16 v5, p0

    invoke-static {v5, v3, v4}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    sput v3, Lcom/moba/unityplugin/report/client_loginv2_start;->mReportOn:I

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    sput v3, Lcom/moba/unityplugin/report/client_loginv2_start;->mReportOn:I

    goto :goto_0

    :cond_1
    move-object/from16 v5, p0

    :goto_0
    sget v3, Lcom/moba/unityplugin/report/client_loginv2_start;->mReportOn:I

    if-nez v3, :cond_2

    return-void

    :cond_2
    :try_start_0
    const-string v3, "android_id"

    invoke-static {v3}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/device/Util;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    :cond_4
    const-string v4, "device_name"

    invoke-static {v4}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getDeviceModel()Ljava/lang/String;

    move-result-object v4

    :cond_6
    const-string v6, "device_manufacturer"

    invoke-static {v6}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getManufacturer()Ljava/lang/String;

    move-result-object v6

    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-static {}, Lcom/moba/unityplugin/report/client_report_init;->GetStartupTime()J

    move-result-wide v9

    sub-long v17, v7, v9

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getRealVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getClientGameVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLaunchCount()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/device/Util;->getCPUType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/AppInfo;->getAppUUID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppClickId()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCClass()I

    move-result v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getIfCClass()I

    move-result v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getNativeZoneId()J

    move-result-wide v11

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getNativeAccountId()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v19, p1

    invoke-static/range {v11 .. v20}, Lcom/moba/unityplugin/report/ReportManager;->Send(JJJJLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Report, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "client_loginv2_start"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.class Lcom/moonton/sdk/SDKReportClient$SendReportThread;
.super Ljava/lang/Thread;
.source "SDKReportClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moonton/sdk/SDKReportClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SendReportThread"
.end annotation


# instance fields
.field private mIsGPSAdIdLogW:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moonton/sdk/SDKReportClient$SendReportThread;->mIsGPSAdIdLogW:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/moonton/sdk/SDKReportClient$SendReportThread-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moonton/sdk/SDKReportClient$SendReportThread;-><init>()V

    return-void
.end method

.method private WrapBuffer(Ljava/lang/String;)[B
    .locals 7

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    array-length v0, p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v2, v1

    add-int v3, v0, v2

    const/4 v4, 0x1

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0xa

    new-array v3, v3, [B

    const/4 v5, 0x2

    const/4 v6, 0x0

    aput-byte v5, v3, v6

    invoke-static {v1, v6, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v4

    invoke-static {p1, v6, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method


# virtual methods
.method protected WrapLog(Ljava/lang/String;Ljava/lang/String;IJLcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKVersionCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getClientVersion()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v5, p3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v6, p4

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const-string v7, "\\n"

    const-string v8, "\n"

    const-string v9, "\\r"

    const-string v10, "\r"

    if-nez v6, :cond_0

    move-object/from16 v6, p1

    invoke-virtual {v6, v10, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object/from16 v6, p1

    :goto_0
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1

    move-object/from16 v11, p2

    invoke-virtual {v11, v10, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    move-object v11, v7

    goto :goto_1

    :cond_1
    move-object/from16 v11, p2

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getGPSAdId()Ljava/lang/String;

    move-result-object v7

    const-string v8, "SDKReportClient"

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    :cond_2
    const-string v9, "gps_adid"

    invoke-static {v9}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {v9}, Lcom/moba/unityplugin/AppInfo;->setGPSAdId(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v10, "__GPSAdId__"

    invoke-interface {v7, v10, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :goto_2
    move-object v7, v9

    :cond_3
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v9

    if-eqz v9, :cond_5

    iget-boolean v9, v0, Lcom/moonton/sdk/SDKReportClient$SendReportThread;->mIsGPSAdIdLogW:Z

    if-nez v9, :cond_5

    const-string v9, "Warning, gps_adid is null or empty"

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v9, 0x1

    iput-boolean v9, v0, Lcom/moonton/sdk/SDKReportClient$SendReportThread;->mIsGPSAdIdLogW:Z

    :cond_5
    const-string v9, "mac_md5"

    invoke-static {v9}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_8

    :cond_6
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v9

    invoke-static {v9}, Lcom/moba/unityplugin/device/Util;->getMACMD5(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_8

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v10

    if-eqz v10, :cond_8

    const-string v10, "Warning, mac_md5 is null or empty"

    invoke-static {v8, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    const-string v10, "android_id"

    invoke-static {v10}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_b

    :cond_9
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v10

    invoke-static {v10}, Lcom/moba/unityplugin/device/Util;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_a

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_b

    :cond_a
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v12

    if-eqz v12, :cond_b

    const-string v12, "Warning, android_id is null or empty"

    invoke-static {v8, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "&"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v14

    invoke-static {v14}, Lcom/moba/unityplugin/AppInfo;->getInstallUUID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v14

    invoke-static {v14}, Lcom/moba/unityplugin/device/Util;->getCPUType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_c

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_d

    :cond_c
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v15

    if-eqz v15, :cond_d

    const-string v15, "Warning, cpu_type is null or empty"

    invoke-static {v8, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    const-string v15, "device_name"

    invoke-static {v15}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_e

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_10

    :cond_e
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getDeviceModel()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_f

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_10

    :cond_f
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v16

    if-eqz v16, :cond_10

    const-string v0, "Warning, device_model is null or empty"

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    const-string v0, "device_manufacturer"

    invoke-static {v0}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_14

    :cond_11
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_13

    :cond_12
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v16

    if-eqz v16, :cond_13

    move-object/from16 p1, v0

    const-string v0, "Warning, device_manufacturer is null or empty"

    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_13
    move-object/from16 p1, v0

    :goto_3
    move-object/from16 v0, p1

    :cond_14
    sget-object v16, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    if-eqz v16, :cond_15

    sget-object v16, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_16

    :cond_15
    sput-object v2, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "Warning, scripting backend is null or empty"

    invoke-static {v8, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "|unity2017_launch_log|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p6, :cond_17

    new-instance v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-direct {v0}, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;-><init>()V

    goto :goto_4

    :cond_17
    move-object/from16 v0, p6

    :goto_4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipTotalTimeMS:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipErrorFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mFreeDiskspace:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mTotalDiskspace:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPackageSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAppSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mDataSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCacheSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getOSVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineInnerVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCPUMaxFreq:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mSystemMemory:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAvailableMemory:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSBegin:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSEnd:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mThreadCount:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKUUId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getInstallLaunchCount()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSceneName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSceneProcessId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSceneSessionId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/AppInfo;->getExtractUUId(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public run()V
    .locals 23

    const/4 v0, 0x0

    :goto_0
    const-wide/16 v2, 0x32

    :try_start_0
    invoke-static {}, Lcom/moonton/sdk/DeviceInformation;->IsFinished()Z

    move-result v4

    if-eqz v4, :cond_0

    sget-object v4, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    if-eqz v4, :cond_0

    sget-object v4, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-gtz v4, :cond_1

    :cond_0
    const/16 v4, 0x14

    if-gt v0, v4, :cond_1

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_1
    nop

    :cond_1
    const/4 v4, 0x0

    :goto_1
    const/16 v0, 0x28

    if-gt v4, v0, :cond_9

    :try_start_2
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmWaitSendList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmWaitSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v5, 0x0

    :goto_2
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_8

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmSendCount()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    const-wide/16 v6, 0x1

    invoke-virtual {v0, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v6

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmAddCount()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_10

    const/4 v0, 0x3

    :goto_3
    const/4 v11, 0x0

    :goto_4
    add-int/lit8 v12, v0, -0x1

    const-string v13, "/"

    const-string v14, "SDKReportClient"

    if-lez v0, :cond_4

    :try_start_3
    new-instance v15, Ljava/net/Socket;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportPort()I

    move-result v10

    invoke-direct {v15, v0, v10}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const/4 v0, 0x1

    :try_start_4
    invoke-virtual {v15, v0}, Ljava/net/Socket;->setReuseAddress(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :try_start_5
    invoke-virtual {v15, v0}, Ljava/net/Socket;->setKeepAlive(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :try_start_6
    invoke-virtual {v15, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    const/16 v0, 0x3e8

    :try_start_7
    invoke-virtual {v15, v0}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_5
    const/4 v0, 0x0

    :goto_5
    :try_start_8
    invoke-virtual {v15}, Ljava/net/Socket;->isConnected()Z

    move-result v10
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    if-nez v10, :cond_2

    const/16 v10, 0xa

    if-gt v0, v10, :cond_2

    :try_start_9
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_2
    :try_start_a
    invoke-virtual {v15}, Ljava/net/Socket;->isConnected()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-eqz v0, :cond_3

    move-object v11, v15

    goto :goto_8

    :cond_3
    :try_start_b
    invoke-virtual {v15}, Ljava/net/Socket;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_6

    :catchall_7
    nop

    :goto_6
    move v0, v12

    goto :goto_3

    :catchall_8
    move-exception v0

    move-object v11, v15

    goto :goto_7

    :catchall_9
    move-exception v0

    :goto_7
    :try_start_c
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ", create report socket Throwable: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v12

    goto :goto_4

    :cond_4
    :goto_8
    if-nez v11, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", create report socket failed"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_10

    move-object/from16 v1, p0

    goto/16 :goto_d

    :cond_5
    :try_start_d
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;

    iget-object v10, v0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogStepDesc:Ljava/lang/String;

    iget-object v12, v0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogErrorDesc:Ljava/lang/String;

    long-to-int v15, v6

    iget-wide v1, v0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mCurrentTime:J

    iget-object v0, v0, Lcom/moonton/sdk/SDKReportClient$SDKReportClientItem;->mLogExtraInfo:Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    move-object/from16 v16, p0

    move-object/from16 v17, v10

    move-object/from16 v18, v12

    move/from16 v19, v15

    move-wide/from16 v20, v1

    move-object/from16 v22, v0

    invoke-virtual/range {v16 .. v22}, Lcom/moonton/sdk/SDKReportClient$SendReportThread;->WrapLog(Ljava/lang/String;Ljava/lang/String;IJLcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    move-object/from16 v1, p0

    :try_start_e
    invoke-direct {v1, v0}, Lcom/moonton/sdk/SDKReportClient$SendReportThread;->WrapBuffer(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v11}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    :try_start_f
    invoke-virtual {v10, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v10}, Ljava/io/OutputStream;->flush()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception v0

    goto :goto_a

    :catchall_b
    move-exception v0

    goto :goto_9

    :catchall_c
    move-exception v0

    move-object/from16 v1, p0

    :goto_9
    const/4 v10, 0x0

    :goto_a
    :try_start_10
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", report socket write Throwable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_11

    :goto_b
    if-eqz v10, :cond_6

    :try_start_11
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    goto :goto_c

    :catchall_d
    nop

    :cond_6
    :goto_c
    if-eqz v11, :cond_7

    :try_start_12
    invoke-virtual {v11}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v11}, Ljava/net/Socket;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    :catchall_e
    :cond_7
    :goto_d
    add-int/lit8 v5, v5, 0x1

    const-wide/16 v2, 0x32

    goto/16 :goto_2

    :cond_8
    move-object/from16 v1, p0

    :try_start_13
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    const-wide/16 v2, 0x32

    :try_start_14
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    :catchall_f
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :catchall_10
    move-object/from16 v1, p0

    :catchall_11
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v2, 0x0

    goto :goto_e

    :cond_9
    move-object/from16 v1, p0

    const/4 v2, 0x0

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->-$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    :goto_e
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.class Lcom/moba/unityplugin/MobaGameUnityActivity$17;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->nativeLoginAsync()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, ", \u6216\nXXHash: "

    const-string v1, "libnativelogin"

    const-string v2, "MobaGameUnityActivity"

    const-string v3, "libnativelogin\u7684\nMD5: "

    const-string v4, "nativeLoginAsync, verifyResult: "

    const/4 v5, 0x0

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v6

    invoke-static {v6}, Lcom/moba/unityplugin/NativeLogin;->setLoggable(Z)V

    invoke-static {}, Lcom/moba/unityplugin/UnityConfig;->isCopyOrMoveLogic()Z

    move-result v6

    iget-object v7, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v7}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "RepackIL2CPP"

    if-ne v7, v8, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    invoke-static {v6, v7}, Lcom/moba/unityplugin/NativeLogin;->init(ZZ)V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getDeviceID()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/moba/unityplugin/report/client_loginv2_start;->Report(Landroid/app/Activity;Ljava/lang/String;)V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmUseNativeLoginMainCtrl(Lcom/moba/unityplugin/MobaGameUnityActivity;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->getVerifyResult()Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    move-result-object v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v4, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v6, v4, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmPersistentAssetsDataPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeLogin;->start(Ljava/lang/String;)I

    move-result v0

    goto/16 :goto_5

    :cond_2
    sget-object v4, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kMD5Miss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v6, v4, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mcleanNativeLoginSwitch(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginMD5Miss:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_4

    :cond_3
    sget-object v4, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kXMLMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v6, v4, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v4

    sget-object v6, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginXMLMiss:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v4, v6, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_4
    sget-object v4, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFileMiss:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v6, v4, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v4

    sget-object v6, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginFileMiss:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v4, v6, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_5
    sget-object v4, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kFailed:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v6, v4, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v4

    sget-object v6, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginMD5Error:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v4, v6, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :cond_6
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x4000

    new-array v6, v6, [B

    invoke-static {v4, v6}, Lcom/moba/unityplugin/utils/HashUtils;->FileMD5(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v7

    invoke-virtual {v7}, Lcom/moba/unityplugin/DynamicSOLoader;->getXXHashSeed()J

    move-result-wide v7

    invoke-static {v4, v7, v8, v6}, Lcom/moba/unityplugin/utils/HashUtils;->FileXXHash(Ljava/lang/String;J[B)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n, \u548cBinaryPatchMD5.xml\u4e2d\u7684\nMD5: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->getLibraryInfo(Ljava/lang/String;)Lcom/moba/unityplugin/LibraryInfo;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-eqz v1, :cond_7

    :try_start_1
    invoke-virtual {v1}, Lcom/moba/unityplugin/LibraryInfo;->getMD5()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :cond_7
    move-object v6, v3

    :goto_2
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/moba/unityplugin/LibraryInfo;->getXXHash()Ljava/lang/String;

    move-result-object v3

    :cond_8
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u4e0d\u5339\u914d"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_9
    const-string v0, "libnativelogin.bytes\u7684MD5\u6216XXHash\u4e0d\u5339\u914d"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v3, "nativeLoginAsync"

    invoke-static {v1, v3, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mshowErrorDialogAndReExtract(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "nativeLoginAsync, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "NativeLoginJ, "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mcleanNativeLoginSwitch(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :cond_a
    :goto_4
    const/4 v0, 0x0

    :goto_5
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "nativeLoginAsync, start: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v1

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v1, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v1

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v1, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmUseNativeLoginMainCtrl(Lcom/moba/unityplugin/MobaGameUnityActivity;)Z

    move-result v0

    if-eqz v0, :cond_d

    :try_start_2
    const-string v0, "com.moba.unityplugin.login.Dev"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v0, "com.moba.unityplugin.login.LoginMgr"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getLogic"

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.moba.unityplugin.login.LoginLogic"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "onStart"

    new-array v4, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "loginLogic.onStart"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "loginLogic.onStart, Exception: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_c
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity$17;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_d
    :goto_6
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v5}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mlogicCopyAsync(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    return-void
.end method

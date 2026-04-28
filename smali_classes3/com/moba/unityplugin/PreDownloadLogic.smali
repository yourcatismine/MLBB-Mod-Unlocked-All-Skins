.class public Lcom/moba/unityplugin/PreDownloadLogic;
.super Ljava/lang/Object;
.source "PreDownloadLogic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;,
        Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "PreDownloadLogic"

.field private static final kOverrideTypes:[Ljava/lang/String;

.field private static mActivity:Landroid/app/Activity;

.field private static mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

.field private static mDEBUG:Z

.field private static mFromVersion:Ljava/lang/String;

.field private static mIsCheckingServerVersion:Z

.field private static mIsCopyingAssets:Z

.field private static mIsServerVersionReturned:Z

.field private static mOverrideAccountId:Ljava/lang/String;

.field private static mOverrideAssetsPath:Ljava/lang/String;

.field private static mOverrideTimeStamp:J

.field private static mOverrideType:Ljava/lang/String;

.field private static mOverrideZoneId:Ljava/lang/String;

.field private static mPersistentAssetsDataPath:Ljava/lang/String;

.field private static mReportDetails:Z

.field private static mServerBAOutputStream:Ljava/io/ByteArrayOutputStream;

.field private static mServerHttpMethod:Ljava/lang/String;

.field private static mServerHttpUrl:Ljava/lang/String;

.field private static mServerRequestTimeoutMS:I

.field private static mToVersion:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmCheckResult()Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmDEBUG()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmOverrideAssetsPath()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmOverrideType()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmPersistentAssetsDataPath()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mPersistentAssetsDataPath:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmReportDetails()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerBAOutputStream:Ljava/io/ByteArrayOutputStream;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmServerRequestTimeoutMS()I
    .locals 1

    sget v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputmIsCopyingAssets(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCopyingAssets:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmServerBAOutputStream(Ljava/io/ByteArrayOutputStream;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerBAOutputStream:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetAllFiles(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/PreDownloadLogic;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smonCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonCheckSucceeded()V
    .locals 0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckSucceeded()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonServerVersionReturn(I[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/PreDownloadLogic;->onServerVersionReturn(I[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smreadXMLMD5(Ljava/io/File;Z)Ljava/util/HashMap;
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/PreDownloadLogic;->readXMLMD5(Ljava/io/File;Z)Ljava/util/HashMap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smverifyMD5OrExists(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;[B)Ljava/lang/String;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/moba/unityplugin/PreDownloadLogic;->verifyMD5OrExists(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;[B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    const-string v0, "SlowUpdate"

    const-string v1, "PreDownload"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->kOverrideTypes:[Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mPersistentAssetsDataPath:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAccountId:Ljava/lang/String;

    const/4 v1, 0x0

    sput-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideTimeStamp:J

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpUrl:Ljava/lang/String;

    const-string v0, "POST"

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpMethod:Ljava/lang/String;

    const/16 v0, 0x7d0

    sput v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCheckingServerVersion:Z

    sput-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsServerVersionReturned:Z

    sput-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mServerBAOutputStream:Ljava/io/ByteArrayOutputStream;

    sput-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCopyingAssets:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Landroid/app/Activity;Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "."

    const-string v2, "/"

    const-string v3, "overrideAssetsPath: "

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v4, :cond_0

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "check, last overrideType: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v4, ""

    sput-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    :try_start_0
    const-string v5, "__SDKOverrideError__"

    const/4 v6, 0x1

    invoke-static {v0, v5, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v5, "__SDKOverrideAssetsPath__"

    invoke-static {v0, v5, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_9

    :cond_1
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, ", not exists"

    if-nez v5, :cond_2

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathNotExists:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    return-object v0

    :cond_2
    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v5, "__SDKOverrideZoneId__"

    invoke-static {v3, v5, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_4

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    const-string v8, "check, overrideZoneId: null or empty"

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v5, "__SDKOverrideAccountId__"

    invoke-static {v3, v5, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    :cond_5
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_6

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    const-string v8, "check, overrideAccountId: null or empty"

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAccountId:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic;->kOverrideTypes:[Ljava/lang/String;

    array-length v9, v8

    if-ge v5, v9, :cond_1e

    aget-object v8, v8, v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "__SDKOverrideVersion"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "__"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v10, v9, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    if-eqz v10, :cond_1c

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_7

    move-object v3, v11

    const/4 v11, 0x0

    goto/16 :goto_7

    :cond_7
    const-string v12, "--"

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v13, ", not valid"

    if-eqz v12, :cond_1b

    :try_start_2
    array-length v14, v12

    const/4 v15, 0x2

    if-lt v14, v15, :cond_1b

    aget-object v14, v12, v3

    invoke-virtual {v14, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_1b

    aget-object v14, v12, v6

    invoke-virtual {v14, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_8

    goto/16 :goto_6

    :cond_8
    sget-object v14, Lcom/moba/unityplugin/PreDownloadLogic;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-static {v14}, Lcom/moba/unityplugin/AppInfo;->getExternalRealVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_1a

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_9

    goto/16 :goto_5

    :cond_9
    aget-object v15, v12, v3

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a

    sget-object v10, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v10, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v11, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", realVersion: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", not ends with overrideVersion[0]: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v12, v3

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v9, v8}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto :goto_1

    :cond_a
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_b

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_b
    sget-boolean v14, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v15, ", overrideAssetsPath: "

    const-string v3, "check, overrideType: "

    if-eqz v14, :cond_c

    :try_start_3
    sget-object v14, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v14, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_d

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v3, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v3, 0x0

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathNotExists:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v8, v3}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    :goto_1
    const/4 v11, 0x0

    goto/16 :goto_8

    :cond_d
    const-string v10, "SlowUpdate"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_e

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v1, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x0

    aget-object v1, v12, v1

    sput-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    aget-object v1, v12, v6

    sput-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    sput-object v8, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->copyAssets()V

    goto/16 :goto_a

    :cond_e
    const-string v10, "PreDownload"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_19

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v2, "__SDKOverrideTimeStart__"

    invoke-static {v1, v2, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto/16 :goto_4

    :cond_f
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-wide/16 v14, 0x3e8

    div-long/2addr v9, v14

    cmp-long v3, v9, v1

    if-gez v3, :cond_12

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v0, :cond_10

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v0, :cond_1e

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "overrideType: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", overrideTimeStart: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_11

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "check, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_1e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DEBUG]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_12
    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v5, "__SDKOverrideServerHttpUrl__"

    invoke-static {v3, v5, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_16

    const-string v5, "http"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_13

    goto :goto_3

    :cond_13
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpUrl:Ljava/lang/String;

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_2

    :cond_14
    const/4 v11, 0x0

    aget-object v3, v12, v11

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    aget-object v3, v12, v6

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    sput-object v8, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    sput-wide v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideTimeStamp:J

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->checkServerVersion()V

    goto/16 :goto_a

    :cond_15
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", overrideZoneId: null or empty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientZoneIdEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_16
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", serverHttpUrl: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_17

    move-object v4, v3

    :cond_17
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerHTTPUrlEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_18
    :goto_4
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", overrideTimeStart: null or empty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientTimestampEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_19
    const/4 v11, 0x0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", not implemented"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v8, v3}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto :goto_8

    :cond_1a
    :goto_5
    const/4 v11, 0x0

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v3, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v3, 0x0

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", realVersion: null or empty"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v8, v3}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto :goto_8

    :cond_1b
    :goto_6
    const/4 v11, 0x0

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v3, v9, v4, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v3, 0x0

    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", overrideVersion: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v8, v3}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    goto :goto_8

    :cond_1c
    const/4 v11, 0x0

    const/4 v3, 0x0

    :goto_7
    sput-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", overrideVersion: null or empty"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_VersionEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v8, v3}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    :goto_8
    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    :cond_1d
    :goto_9
    const-string v0, "overrideAssetsPath: null or empty"

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "check, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    :cond_1e
    :goto_a
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    return-object v0
.end method

.method private static checkServerVersion()V
    .locals 8

    const-string v0, "0"

    const-string v1, "/"

    const-string v2, "[DEBUG]"

    sget-boolean v3, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCheckingServerVersion:Z

    if-eqz v3, :cond_1

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    const-string v1, "checkServerVersion, checking..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v3, 0x1

    sput-boolean v3, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCheckingServerVersion:Z

    const/4 v4, 0x0

    sput-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mIsServerVersionReturned:Z

    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_2

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "checkServerVersion, overrideType: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", fromVersion: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", toVersion: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", overrideAssetsPath: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", zoneId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpUrl:Ljava/lang/String;

    :try_start_0
    invoke-virtual {v5, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v7, "?"

    if-eqz v6, :cond_4

    :goto_0
    :try_start_1
    invoke-virtual {v5, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_4
    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_5
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "channel="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&zoneid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_6

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkServerVersion, requestUrl: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_6
    :try_start_2
    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v3, "__SDKOverrideServerHttpTimeoutMS__"

    invoke-static {v1, v3, v0}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    goto/16 :goto_3

    :cond_7
    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v0, :cond_f

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkServerVersion, timeout: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_9

    goto :goto_2

    :cond_9
    const-string v1, "null"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", not valid"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_a

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_f

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    :try_start_3
    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v1, :cond_b

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_f

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkServerVersion, parse timeout Throwable: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_c

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_f

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v1, :cond_d

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_f

    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "checkServerVersion, parse url Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_e

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v1, :cond_f

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_3
    sget v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    if-lez v0, :cond_10

    const/16 v1, 0x2710

    if-le v0, v1, :cond_11

    :cond_10
    const/16 v0, 0x7d0

    sput v0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    :cond_11
    :try_start_4
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/PreDownloadLogic$3;

    invoke-direct {v1}, Lcom/moba/unityplugin/PreDownloadLogic$3;-><init>()V

    sget v2, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    mul-int/lit8 v2, v2, 0x2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_12

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkServerVersion, timer Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    :goto_4
    new-instance v0, Lcom/moba/common/network/http/HttpWebRequest;

    invoke-direct {v0, v5}, Lcom/moba/common/network/http/HttpWebRequest;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->setLoggable(Z)V

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->setMethod(Ljava/lang/String;)V

    sget v1, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->setConnectTimeoutMS(I)V

    sget v1, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->setReadTimeoutMS(I)V

    sget v1, Lcom/moba/unityplugin/PreDownloadLogic;->mServerRequestTimeoutMS:I

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->setWriteTimeoutMS(I)V

    new-instance v1, Lcom/moba/unityplugin/PreDownloadLogic$4;

    invoke-direct {v1}, Lcom/moba/unityplugin/PreDownloadLogic$4;-><init>()V

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/HttpWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V

    return-void
.end method

.method private static copyAssets()V
    .locals 3

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "copyAssets, overrideType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", fromVersion: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", toVersion: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", overrideAssetsPath: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->doCopyAssets()V

    return-void
.end method

.method private static doCopyAssets()V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAssetsPath:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCopyingAssets:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    const-string v1, "doCopyAssets, copying..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCopyingAssets:Z

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/PreDownloadLogic$5;

    invoke-direct {v1}, Lcom/moba/unityplugin/PreDownloadLogic$5;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-doCopyAssets"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doCopyAssets, overrideType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fromVersion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mFromVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", toVersion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", override assets path is null or empty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    return-void
.end method

.method private static encode(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    :try_start_0
    invoke-static {p0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "encode, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const-string p0, "null"

    :goto_1
    move-object v0, p0

    :cond_2
    return-object v0
.end method

.method private static getAllFiles(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string v0, "getAllFiles, ignore file: "

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v3, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_4

    array-length v0, p0

    if-lez v0, :cond_4

    :goto_0
    array-length v0, p0

    if-ge v3, v0, :cond_4

    aget-object v0, p0, v3

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/PreDownloadLogic;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string v4, "comlibs"

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/moba/unityplugin/CPUArch;->getFolderName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v4, :cond_3

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    const/4 v3, 0x1

    :cond_3
    :goto_1
    if-eqz v3, :cond_4

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getAllFiles, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-object v1
.end method

.method public static getOverrideTypeCount()I
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->kOverrideTypes:[Ljava/lang/String;

    if-eqz v0, :cond_0

    array-length v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V
    .locals 6

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "errorCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", errorMsg: ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v2, "__SDKOverrideError__"

    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    const-string v2, ", "

    const-string v3, "onCheckFailed: "

    if-eqz v1, :cond_1

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    if-eqz v0, :cond_3

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/PreDownloadLogic$2;

    invoke-direct {v1, p0, p1}, Lcom/moba/unityplugin/PreDownloadLogic$2;-><init>(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCheckFailed, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    if-eqz v0, :cond_3

    invoke-interface {v0, p0, p1}, Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;->onFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static onCheckSucceeded()V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v1, ""

    const/4 v2, 0x1

    const-string v3, "__SDKOverrideError__"

    invoke-static {v0, v3, v1, v2}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    const-string v1, "onCheckSucceeded: "

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    if-eqz v0, :cond_2

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/PreDownloadLogic$1;

    invoke-direct {v1}, Lcom/moba/unityplugin/PreDownloadLogic$1;-><init>()V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCheckSucceeded, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;->onSucceeded()V

    :cond_2
    :goto_0
    return-void
.end method

.method private static onServerVersionReturn(I[Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    sget-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsServerVersionReturned:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/moba/unityplugin/PreDownloadLogic;->mIsServerVersionReturned:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/moba/unityplugin/PreDownloadLogic;->mIsCheckingServerVersion:Z

    if-eqz p1, :cond_6

    array-length v2, p1

    if-gtz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    :goto_0
    array-length p0, p1

    const-string p2, "]"

    const-string v2, ","

    const-string v3, "onServerVersionReturn, "

    if-ge v1, p0, :cond_5

    aget-object p0, p1, v1

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-boolean p0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is matched in client version list["

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, p1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    sget-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string p1, "__SDKOverrideVersionPreDownload__"

    const-string p2, ""

    invoke-static {p0, p1, p2, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string p1, "__SDKOverrideTimeStart__"

    invoke-static {p0, p1, p2, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->doCopyAssets()V

    return-void

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic;->mToVersion:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not matched in client version list["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, p1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {p1, p0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    return-void

    :cond_6
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onServerVersionReturn, client version list is null or empty. code: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", zoneId: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", serverHttpUrl: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mServerHttpUrl:Ljava/lang/String;

    invoke-static {p0}, Lcom/moba/unityplugin/PreDownloadLogic;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", serverResponse: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/moba/unityplugin/PreDownloadLogic;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {p1, p0}, Lcom/moba/unityplugin/PreDownloadLogic;->onCheckFailed(Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;Ljava/lang/String;)V

    return-void
.end method

.method private static readXMLMD5(Ljava/io/File;Z)Ljava/util/HashMap;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "readXMLMD5, close, Throwable: "

    const-string v1, "readXMLMD5, filePath: "

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_e

    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v4, :cond_0

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/moba/unityplugin/CPUArch;->getFolderName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    const-string v5, "UTF-8"

    invoke-interface {p0, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    :goto_0
    const/4 v6, 0x1

    if-eq v5, v6, :cond_d

    const/4 v7, 0x2

    if-eq v5, v7, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v7, "root"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto/16 :goto_3

    :cond_2
    const-string v7, "item"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    const-string v5, "name"

    invoke-interface {p0, v3, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    goto/16 :goto_2

    :cond_3
    const-string v7, "comlibs"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    sget-boolean v6, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v6, :cond_4

    sget-object v6, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readXMLMD5, ignore name: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const/4 v6, 0x0

    :cond_5
    if-eqz v6, :cond_c

    const-string v6, "md5"

    invoke-interface {p0, v3, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v7, "readXMLMD5, name: "

    if-eqz v6, :cond_8

    :try_start_2
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_1

    :cond_6
    sget-boolean v8, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v8, :cond_7

    sget-object v8, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", md5: "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_8
    :goto_1
    if-eqz p1, :cond_9

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", md5 is null or empty"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v6, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-static {v6, v5}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    sget-boolean v6, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v6, :cond_a

    sget-object v6, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", md5: empty"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    const-string v6, "empty"

    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_b
    :goto_2
    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    const-string v6, "readXMLMD5, name is null or empty"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_3
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    :cond_d
    move-object v3, v4

    goto :goto_4

    :catchall_0
    move-exception p0

    move-object v3, v4

    goto :goto_6

    :cond_e
    :goto_4
    if-eqz v3, :cond_f

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catchall_2
    move-exception p0

    :goto_6
    :try_start_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readXMLMD5, Throwable: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v3, :cond_f

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p0

    sget-object p1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :cond_f
    :goto_7
    return-object v2

    :catchall_4
    move-exception p0

    if-eqz v3, :cond_10

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception p1

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    :goto_8
    goto :goto_a

    :goto_9
    throw p0

    :goto_a
    goto :goto_9
.end method

.method private static report(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v0

    sget-object v1, Lcom/moba/unityplugin/PreDownloadLogic;->mActivity:Landroid/app/Activity;

    const-string v2, "SDKOverride"

    sget-object v3, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideAccountId:Ljava/lang/String;

    sget-object v4, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideZoneId:Ljava/lang/String;

    move-object v5, p1

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, Lcom/moba/unityplugin/SDKReportManager;->reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setLoggable(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    sput-boolean p0, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    return-void
.end method

.method public static setPersistentAssetsDataPath(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    sput-object p0, Lcom/moba/unityplugin/PreDownloadLogic;->mPersistentAssetsDataPath:Ljava/lang/String;

    return-void
.end method

.method private static verifyMD5OrExists(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;[B)Ljava/lang/String;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)",
            "Ljava/lang/String;"
        }
    .end annotation

    move/from16 v1, p0

    move-object/from16 v0, p6

    const-string/jumbo v2, "verifyMD5OrExists"

    const/4 v3, 0x0

    :goto_0
    :try_start_0
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, ""

    if-ge v3, v4, :cond_14

    move-object/from16 v4, p2

    :try_start_1
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p3

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v8, p1

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v9, p4

    invoke-virtual {v9, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v11, ", matched, patchMD5: "

    const-string v12, ", not matched, patchMD5: "

    const-string v13, "null"

    const-string v14, "[DEBUG]"

    const-string v15, ", verifyPath: "

    const-string v4, ", md5: "

    const-string v7, ", file: "

    const-string v8, "/"

    if-eqz v10, :cond_5

    :try_start_2
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_5

    invoke-static {v6, v0}, Lcom/moba/unityplugin/utils/HashUtils;->FileMD5(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v16, v13

    const-string v13, "(BinaryPatchMD5.xml), "

    if-eqz v9, :cond_3

    :try_start_3
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_3

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_0

    goto :goto_1

    :cond_0
    sget-boolean v12, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v12, :cond_1

    sget-boolean v12, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v12, :cond_13

    :cond_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v3, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_2

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v5, :cond_13

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_3
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v9, :cond_4

    move-object/from16 v13, v16

    goto :goto_2

    :cond_4
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v13

    :goto_2
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_6

    :cond_5
    move-object/from16 v16, v13

    move-object/from16 v9, p5

    invoke-virtual {v9, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v13, ", exists, verifyPath: "

    const-string v9, ", not exists, verifyPath: "

    if-eqz v10, :cond_f

    :try_start_4
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_f

    move-object/from16 v17, v12

    const-string v12, "empty"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v18, v15

    const-string v15, "(PatchFileList_SDK.xml), "

    if-eqz v12, :cond_9

    :try_start_5
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_6

    :cond_6
    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v4, :cond_7

    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v4, :cond_13

    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_8

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v5, :cond_13

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_9
    invoke-static {v6, v0}, Lcom/moba/unityplugin/utils/HashUtils;->FileMD5(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_d

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_d

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_a

    goto :goto_3

    :cond_a
    sget-boolean v12, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v12, :cond_b

    sget-boolean v12, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v12, :cond_13

    :cond_b
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v3, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, v18

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_c

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v5, :cond_13

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_d
    :goto_3
    move-object/from16 v11, v18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v9, :cond_e

    move-object/from16 v13, v16

    goto :goto_4

    :cond_e
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v13

    :goto_4
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_6

    :cond_f
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v10, ", "

    if-nez v4, :cond_10

    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_10
    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-nez v4, :cond_11

    sget-boolean v4, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v4, :cond_13

    :cond_11
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v3, 0x1

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mDEBUG:Z

    if-eqz v5, :cond_12

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->TAG:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    sget-boolean v5, Lcom/moba/unityplugin/PreDownloadLogic;->mReportDetails:Z

    if-eqz v5, :cond_13

    sget-object v5, Lcom/moba/unityplugin/PreDownloadLogic;->mOverrideType:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/moba/unityplugin/PreDownloadLogic;->report(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :cond_13
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Throwable: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_14
    :goto_6
    return-object v5
.end method

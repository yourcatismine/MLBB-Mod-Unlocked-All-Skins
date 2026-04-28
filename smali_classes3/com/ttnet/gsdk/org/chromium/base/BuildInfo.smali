.class public Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;
.super Ljava/lang/Object;
.source "BuildInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$Holder;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MAX_FINGERPRINT_LENGTH:I = 0x80

.field private static final TAG:Ljava/lang/String; = "BuildInfo"

.field private static sBrowserPackageInfo:Landroid/content/pm/PackageInfo; = null

.field private static sFirebaseAppId:Ljava/lang/String; = ""

.field private static sInitialized:Z


# instance fields
.field public abiString:Ljava/lang/String;

.field public androidBuildFingerprint:Ljava/lang/String;

.field public customThemes:Ljava/lang/String;

.field public extractedFileSuffix:Ljava/lang/String;

.field public gmsVersionCode:Ljava/lang/String;

.field public hostPackageLabel:Ljava/lang/String;

.field public hostVersionCode:J

.field public installerPackageName:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public resourcesVersion:Ljava/lang/String;

.field public versionCode:J

.field public versionName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 10

    const-string v0, "BuildInfo"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v1, ""

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->hostPackageLabel:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageName:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionName:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->installerPackageName:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->gmsVersionCode:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->abiString:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->androidBuildFingerprint:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->extractedFileSuffix:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->customThemes:Ljava/lang/String;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->resourcesVersion:Ljava/lang/String;

    const/4 v1, 0x1

    sput-boolean v1, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sInitialized:Z

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->hostVersionCode:J

    sget-object v8, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    const/4 v9, 0x0

    if-eqz v8, :cond_0

    iget-object v4, v8, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageName:Ljava/lang/String;

    sget-object v4, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    invoke-static {v4}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v6

    iput-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionCode:J

    sget-object v4, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    iget-object v4, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v4}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionName:Ljava/lang/String;

    sput-object v9, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    goto :goto_0

    :cond_0
    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageName:Ljava/lang/String;

    iput-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionCode:J

    iget-object v4, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v4}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionName:Ljava/lang/String;

    :goto_0
    iget-object v4, v5, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->hostPackageLabel:Ljava/lang/String;

    iget-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->installerPackageName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    :try_start_1
    const-string v4, "com.google.android.gms"

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v9
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_1

    :catch_0
    :try_start_2
    const-string v4, "GMS package is not found."

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v0, v4, v6}, Lcom/ttnet/gsdk/org/chromium/base/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    if-eqz v9, :cond_1

    invoke-static {v9}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_1
    const-string v4, "gms versionCode not available."

    :goto_2
    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->gmsVersionCode:Ljava/lang/String;

    const-string/jumbo v4, "true"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    const-string v6, "projekt.substratum"

    invoke-virtual {v3, v6, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_1
    :try_start_4
    const-string v4, "false"

    :goto_3
    iput-object v4, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->customThemes:Ljava/lang/String;

    const-string v3, "Not Enabled"

    sget v4, Lcom/ttnet/gsdk/org/chromium/base/BuildConfig;->R_STRING_PRODUCT_VERSION:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    if-eqz v4, :cond_2

    :try_start_5
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/ttnet/gsdk/org/chromium/base/BuildConfig;->R_STRING_PRODUCT_VERSION:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_4

    :catch_2
    :try_start_6
    const-string v3, "Not found"

    :cond_2
    :goto_4
    iput-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->resourcesVersion:Ljava/lang/String;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x15

    const/4 v6, 0x2

    if-lt v3, v4, :cond_3

    const-string v3, ", "

    sget-object v4, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->abiString:Ljava/lang/String;

    goto :goto_5

    :cond_3
    const-string v3, "ABI1: %s, ABI2: %s"

    new-array v4, v6, [Ljava/lang/Object;

    sget-object v7, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    aput-object v7, v4, v2

    sget-object v7, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    aput-object v7, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->abiString:Ljava/lang/String;

    :goto_5
    const-string v3, "@%x_%x"

    new-array v4, v6, [Ljava/lang/Object;

    iget-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionCode:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v2

    iget-wide v5, v5, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->extractedFileSuffix:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    sget-object v3, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x80

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->androidBuildFingerprint:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_6

    :catch_3
    move-exception v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "NameNotFoundException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/ttnet/gsdk/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6
    return-void
.end method

.method synthetic constructor <init>(Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;-><init>()V

    return-void
.end method

.method private static getAll()[Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->getInstance()Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;

    move-result-object v0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x19

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Landroid/os/Build;->ID:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x4

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v4, v2, v3

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    const/4 v3, 0x6

    sget-object v4, Landroid/os/Build;->TYPE:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x7

    sget-object v4, Landroid/os/Build;->BOARD:Ljava/lang/String;

    aput-object v4, v2, v3

    const/16 v3, 0x8

    aput-object v1, v2, v3

    iget-wide v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->hostVersionCode:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x9

    aput-object v1, v2, v3

    const/16 v1, 0xa

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->hostPackageLabel:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0xb

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->packageName:Ljava/lang/String;

    aput-object v3, v2, v1

    iget-wide v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionCode:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xc

    aput-object v1, v2, v3

    const/16 v1, 0xd

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->versionName:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0xe

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->androidBuildFingerprint:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0xf

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->gmsVersionCode:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x10

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->installerPackageName:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x11

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->abiString:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x12

    sget-object v3, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sFirebaseAppId:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x13

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->customThemes:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x14

    iget-object v3, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->resourcesVersion:Ljava/lang/String;

    aput-object v3, v2, v1

    const/16 v1, 0x15

    iget-object v0, v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->extractedFileSuffix:Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->isAtLeastQ()Z

    move-result v0

    const-string v1, "1"

    const-string v3, "0"

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    const/16 v4, 0x16

    aput-object v0, v2, v4

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->targetsAtLeastR()Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    const/16 v4, 0x17

    aput-object v0, v2, v4

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->isDebugAndroid()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move-object v1, v3

    :goto_2
    const/16 v0, 0x18

    aput-object v1, v2, v0

    return-object v2
.end method

.method public static getFirebaseAppId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sFirebaseAppId:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$Holder;->access$100()Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;

    move-result-object v0

    return-object v0
.end method

.method public static isAtLeastQ()Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isAtLeastR()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isDebugAndroid()Z
    .locals 2

    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "userdebug"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static packageVersionCode(Landroid/content/pm/PackageInfo;)J
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/compat/ApiHelperForP;->getLongVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    return-wide v0

    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    return-wide v0
.end method

.method public static setBrowserPackageInfo(Landroid/content/pm/PackageInfo;)V
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sBrowserPackageInfo:Landroid/content/pm/PackageInfo;

    return-void
.end method

.method public static setFirebaseAppId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;->sFirebaseAppId:Ljava/lang/String;

    return-void
.end method

.method public static targetsAtLeastQ()Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static targetsAtLeastR()Z
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

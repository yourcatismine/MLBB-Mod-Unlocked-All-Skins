.class public final Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;
.super Ljava/lang/Object;
.source "GPSDKManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GPSDKManager"

.field private static mIsDebug:Z

.field private static mIsNativeTypeBundle:Z

.field private static mIsSandbox:Z

.field private static sInitialized:Z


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

.method public static init(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 1

    invoke-static {p3}, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->setSandbox(Z)V

    new-instance v0, Lcom/bytedance/gameprotect/UserConfig$Builder;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/bytedance/gameprotect/UserConfig$Builder;->setRegion(I)Lcom/bytedance/gameprotect/UserConfig$Builder;

    invoke-virtual {v0, p3}, Lcom/bytedance/gameprotect/UserConfig$Builder;->setSandbox(Z)Lcom/bytedance/gameprotect/UserConfig$Builder;

    sget-boolean p0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsNativeTypeBundle:Z

    if-eqz p0, :cond_0

    const-string p0, "BUNDLE"

    invoke-virtual {v0, p0}, Lcom/bytedance/gameprotect/UserConfig$Builder;->setgpNativeType(Ljava/lang/String;)Lcom/bytedance/gameprotect/UserConfig$Builder;

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/gameprotect/UserConfig$Builder;->build()Lcom/bytedance/gameprotect/UserConfig;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/gameprotect/GameProtect;->init(Lcom/bytedance/gameprotect/UserConfig;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->sInitialized:Z

    return-void
.end method

.method public static isDebug()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsDebug:Z

    return v0
.end method

.method public static isEmulator(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/gameprotect/GameProtect;->isEmulator(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V

    return-void
.end method

.method public static isSandbox()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsSandbox:Z

    return v0
.end method

.method public static reportRiskInfo(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/gameprotect/GameProtect;->reportRiskInfo(Ljava/lang/String;)V

    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsDebug:Z

    return-void
.end method

.method public static setDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    invoke-virtual {p1}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/gameprotect/GameProtect;->setDeviceInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setNativeTypeBundle(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsNativeTypeBundle:Z

    return-void
.end method

.method public static setPriority(I)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/gameprotect/GameProtect;->setPriority(I)V

    return-void
.end method

.method public static setSandbox(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/gpsdk/GPSDKManager;->mIsSandbox:Z

    return-void
.end method

.method public static setUserInfo(ILjava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/bytedance/gameprotect/GameProtect;->setUserInfo(ILjava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static startGPInterface()V
    .locals 0

    invoke-static {}, Lcom/bytedance/gameprotect/GameProtect;->startGPInterface()V

    return-void
.end method

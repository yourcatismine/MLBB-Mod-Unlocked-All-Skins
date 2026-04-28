.class public Lcom/bytedance/ttgame/core/SdkConfig;
.super Ljava/lang/Object;
.source "SdkConfig.java"


# static fields
.field public static final APPLOG_CHANNEL:Ljava/lang/String; = "GooglePlay"

.field public static final BSDK_CHANNEL_ID:Ljava/lang/String; = "bsdkintl"

.field public static final BYTE_CN_CHANNEL_ID:Ljava/lang/String; = "bsdk"


# instance fields
.field public appId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "app_id"
    .end annotation
.end field

.field public appName:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "app_name"
    .end annotation
.end field

.field public channel:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "channel"
    .end annotation
.end field

.field public channel_data:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "channel_data"
    .end annotation
.end field

.field public cleanApp:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "clean_app"
    .end annotation
.end field

.field public downloadSource:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "download_source"
    .end annotation
.end field

.field public gaidGetTimeout:J
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "gaid_get_timeout"
    .end annotation
.end field

.field public gsdkInitTimeout:J
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "gsdk_init_timeout"
    .end annotation
.end field

.field public hasSplash:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "has_splash"
    .end annotation
.end field

.field public isNeedPrivacyProtection:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_need_privacy_protection"
    .end annotation
.end field

.field public isNeedServiceMouth:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_need_service_mouth"
    .end annotation
.end field

.field public isNeedVisitor:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_need_visitor"
    .end annotation
.end field

.field public isPrivate:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_private"
    .end annotation
.end field

.field public launchActivityName:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "launch_activity"
    .end annotation
.end field

.field public mIsBoe:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_boe"
    .end annotation
.end field

.field public mIsDebug:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_debug"
    .end annotation
.end field

.field public mIsSandBox:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_sandbox"
    .end annotation
.end field

.field public mUsePacketChannel:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "use_packet_channel"
    .end annotation
.end field

.field public mainActivityName:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "main_activity"
    .end annotation
.end field

.field public openLaunchTrace:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "open_launch_trace"
    .end annotation
.end field

.field public packageName:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "package_name"
    .end annotation
.end field

.field public payChannel:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pay_channel"
    .end annotation
.end field

.field public rawConfig:Lorg/json/JSONObject;

.field public screenOrientation:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "screen_orientation"
    .end annotation
.end field

.field public serverRegion:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "server_region"
    .end annotation
.end field

.field public splashInterval:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "splash_interval"
    .end annotation
.end field

.field public updateVersionCode:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "update_version_code"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/ttgame/core/SdkConfig;->isNeedVisitor:Z

    return-void
.end method


# virtual methods
.method public getChannelOp()Ljava/lang/String;
    .locals 2

    const-string v0, "GooglePlay"

    iget-object v1, p0, Lcom/bytedance/ttgame/core/SdkConfig;->channel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "bsdkintl"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/core/SdkConfig;->channel:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getPayChannelOp()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/core/SdkConfig;->payChannel:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/core/SdkConfig;->getChannelOp()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/core/SdkConfig;->payChannel:Ljava/lang/String;

    return-object v0
.end method

.method public isBsdkChannel()Z
    .locals 2

    const-string v0, "bsdk"

    invoke-virtual {p0}, Lcom/bytedance/ttgame/core/SdkConfig;->getChannelOp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "bsdkintl"

    invoke-virtual {p0}, Lcom/bytedance/ttgame/core/SdkConfig;->getChannelOp()Ljava/lang/String;

    move-result-object v1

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

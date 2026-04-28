.class public Lcom/ss/android/common/applog/UrlConfig;
.super Ljava/lang/Object;
.source "UrlConfig.java"


# static fields
.field public static final AMERICA:Lcom/ss/android/common/applog/UrlConfig;

.field public static final AMERICA_HOST_ACTIVE:Ljava/lang/String; = "ichannel.isnssdk.com"

.field public static final AMERICA_HOST_DEVICE:Ljava/lang/String; = "log.isnssdk.com"

.field public static final AMERICA_HOST_LOG:Ljava/lang/String; = "log.isnssdk.com"

.field public static final AMERICA_HOST_LOG_SETTINGS:Ljava/lang/String; = "log.isnssdk.com"

.field public static final AMERICA_HOST_TIMELY:Ljava/lang/String; = "rtlog.isnssdk.com"

.field public static final AMERICA_USER_PROFILE:Ljava/lang/String; = "vaali-dpprofile.byteoversea.com"

.field public static final DEFAULT:Lcom/ss/android/common/applog/UrlConfig;

.field public static final HTTPS:Ljava/lang/String; = "https://"

.field public static final PATH_ACTIVE:Ljava/lang/String; = "/service/2/app_alert_check/"

.field public static final PATH_APP_LOG:Ljava/lang/String; = "/service/2/app_log/"

.field public static final PATH_DEVICE_REGISTER:Ljava/lang/String; = "/service/2/device_register/"

.field public static final PATH_LOG_SETTINGS:Ljava/lang/String; = "/service/2/log_settings/"

.field public static final SIG_ALIYUN:Lcom/ss/android/common/applog/UrlConfig;

.field public static final SIG_AWS:Lcom/ss/android/common/applog/UrlConfig;

.field public static final SIG_A_BACKUP_HOST_LOG:Ljava/lang/String; = "log15.byteoversea.com"

.field public static final SIG_A_HOST_ACTIVE:Ljava/lang/String; = "i.byteoversea.com"

.field public static final SIG_A_HOST_DEVICE:Ljava/lang/String; = "log.byteoversea.com"

.field public static final SIG_A_HOST_LOG:Ljava/lang/String; = "log.byteoversea.com"

.field public static final SIG_A_HOST_LOG_SETTINGS:Ljava/lang/String; = "log.byteoversea.com"

.field public static final SIG_A_HOST_TIMELY:Ljava/lang/String; = "rtlog.byteoversea.com"

.field public static final SIG_A_USER_PROFILE:Ljava/lang/String; = "sgali-dpprofile.byteoversea.com"

.field public static final SIG_HOST_ACTIVE:Ljava/lang/String; = "ichannel.sgsnssdk.com"

.field public static final SIG_HOST_DEVICE:Ljava/lang/String; = "log.sgsnssdk.com"

.field public static final SIG_HOST_DEVICE_2:Ljava/lang/String; = "log15.byteoversea.com"

.field public static final SIG_HOST_LOG:Ljava/lang/String; = "log.sgsnssdk.com"

.field public static final SIG_HOST_LOG_SETTINGS:Ljava/lang/String; = "log.sgsnssdk.com"

.field public static final SIG_HOST_TIMELY:Ljava/lang/String; = "rtlog.sgsnssdk.com"

.field public static final SIG_USER_PROFILE:Ljava/lang/String; = "sgali-dpprofile.byteoversea.com"

.field public static final URL_EVENT_VERIFY:Ljava/lang/String; = ""


# instance fields
.field final mAppActiveUrl:[Ljava/lang/String;

.field final mApplogFallbackUrl:[Ljava/lang/String;

.field final mApplogSettingsFallbackUrl:Ljava/lang/String;

.field final mApplogSettingsUrl:Ljava/lang/String;

.field final mApplogTimelyUrl:[Ljava/lang/String;

.field final mApplogURL:[Ljava/lang/String;

.field final mDeviceRegisterUrl:[Ljava/lang/String;

.field final mUserProfileUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 28

    new-instance v9, Lcom/ss/android/common/applog/UrlConfig;

    const-string v0, "https://log.isnssdk.com/service/2/app_log/"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://rtlog.isnssdk.com/service/2/app_log/"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "https://log.isnssdk.com/service/2/device_register/"

    filled-new-array {v3, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://ichannel.isnssdk.com/service/2/app_alert_check/"

    const-string v5, "https://log.isnssdk.com/service/2/log_settings/"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "https://log.isnssdk.com/service/2/log_settings/"

    const-string v8, "https://vaali-dpprofile.byteoversea.com"

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/ss/android/common/applog/UrlConfig;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lcom/ss/android/common/applog/UrlConfig;->AMERICA:Lcom/ss/android/common/applog/UrlConfig;

    new-instance v0, Lcom/ss/android/common/applog/UrlConfig;

    const-string v1, "https://log.sgsnssdk.com/service/2/app_log/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v2, "https://rtlog.sgsnssdk.com/service/2/app_log/"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v12

    const-string v2, "https://log.sgsnssdk.com/service/2/device_register/"

    const-string v3, "https://log15.byteoversea.com/service/2/device_register/"

    filled-new-array {v2, v3, v2, v3}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "https://ichannel.sgsnssdk.com/service/2/app_alert_check/"

    const-string v15, "https://log.sgsnssdk.com/service/2/log_settings/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v17, "https://log.sgsnssdk.com/service/2/log_settings/"

    const-string v18, "https://sgali-dpprofile.byteoversea.com"

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lcom/ss/android/common/applog/UrlConfig;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/ss/android/common/applog/UrlConfig;->SIG_AWS:Lcom/ss/android/common/applog/UrlConfig;

    new-instance v0, Lcom/ss/android/common/applog/UrlConfig;

    const-string v1, "https://log.byteoversea.com/service/2/app_log/"

    const-string v2, "https://log15.byteoversea.com/service/2/app_log/"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v20

    const-string v3, "https://rtlog.byteoversea.com/service/2/app_log/"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v21

    const-string v3, "https://log.byteoversea.com/service/2/device_register/"

    filled-new-array {v3, v3}, [Ljava/lang/String;

    move-result-object v22

    const-string v23, "https://i.byteoversea.com/service/2/app_alert_check/"

    const-string v24, "https://log.byteoversea.com/service/2/log_settings/"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v25

    const-string v26, "https://log.byteoversea.com/service/2/log_settings/"

    const-string v27, "https://sgali-dpprofile.byteoversea.com"

    move-object/from16 v19, v0

    invoke-direct/range {v19 .. v27}, Lcom/ss/android/common/applog/UrlConfig;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/ss/android/common/applog/UrlConfig;->SIG_ALIYUN:Lcom/ss/android/common/applog/UrlConfig;

    sput-object v9, Lcom/ss/android/common/applog/UrlConfig;->DEFAULT:Lcom/ss/android/common/applog/UrlConfig;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogURL:[Ljava/lang/String;

    iput-object p5, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogTimelyUrl:[Ljava/lang/String;

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x0

    aput-object p4, p1, p2

    iput-object p1, p0, Lcom/ss/android/common/applog/UrlConfig;->mAppActiveUrl:[Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/UrlConfig;->mDeviceRegisterUrl:[Ljava/lang/String;

    iput-object p6, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogFallbackUrl:[Ljava/lang/String;

    iput-object p7, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsFallbackUrl:Ljava/lang/String;

    iput-object p8, p0, Lcom/ss/android/common/applog/UrlConfig;->mUserProfileUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogURL:[Ljava/lang/String;

    iput-object p5, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogTimelyUrl:[Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/android/common/applog/UrlConfig;->mAppActiveUrl:[Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/UrlConfig;->mDeviceRegisterUrl:[Ljava/lang/String;

    iput-object p6, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogFallbackUrl:[Ljava/lang/String;

    iput-object p7, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsFallbackUrl:Ljava/lang/String;

    iput-object p8, p0, Lcom/ss/android/common/applog/UrlConfig;->mUserProfileUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":\nmApplogURL : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogURL:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nmApplogTimelyUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogTimelyUrl:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nmDeviceRegisterUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mDeviceRegisterUrl:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nmAppActiveUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mAppActiveUrl:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nmApplogSettingsUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\nmApplogFallbackUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogFallbackUrl:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nmApplogSettingsFallbackUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsFallbackUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nmUserProfileUrl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/common/applog/UrlConfig;->mUserProfileUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

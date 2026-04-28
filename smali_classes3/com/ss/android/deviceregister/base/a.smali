.class public Lcom/ss/android/deviceregister/base/a;
.super Ljava/lang/Object;
.source "AppLogConstants.java"


# static fields
.field public static final KEY_AID:Ljava/lang/String; = "aid"

.field public static final KEY_CLEAR_KEY_PREFIX:Ljava/lang/String; = "clear_key_prefix"

.field public static final KEY_CLIENTUDID:Ljava/lang/String; = "clientudid"

.field public static final KEY_DEVICE_ID:Ljava/lang/String; = "device_id"

.field public static final KEY_FIRST_INSTALL_TIME:Ljava/lang/String; = "apk_first_install_time"

.field public static final KEY_HEADER:Ljava/lang/String; = "header"

.field public static final KEY_INSTALL_ID:Ljava/lang/String; = "install_id"

.field public static final KEY_IS_SYSTEM_APP:Ljava/lang/String; = "is_system_app"

.field public static final KEY_OPENUDID:Ljava/lang/String; = "openudid"

.field public static final KEY_PRE_INSTALL_CHANNEL:Ljava/lang/String; = "pre_installed_channel"

.field public static final KEY_UDID:Ljava/lang/String; = "udid"

.field public static final KEY_UDID_LIST:Ljava/lang/String; = "udid_list"

.field public static final KEY_USER_AGENT:Ljava/lang/String; = "user_agent"

.field public static final MAX_UDID_LENGTH:I = 0xa0

.field public static final MIN_UDID_LENGTH:I = 0xd

.field public static final SC_UNKNOWN:I = 0x1

.field private static volatile a:Ljava/lang/String; = "applog_stats"

.field private static b:Ljava/lang/String;

.field private static c:Z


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

.method public static getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static getDeviceParamsSpName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "c25zc2RrX29wZW51ZGlk"

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/c;->base64DecodeToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/base/a;->b:Ljava/lang/String;

    :cond_0
    sget-object v0, Lcom/ss/android/deviceregister/base/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static getSPName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/base/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static isAnonymous()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/base/a;->c:Z

    return v0
.end method

.method public static setAnonymous(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/base/a;->c:Z

    return-void
.end method

.method public static setSPName(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/ss/android/deviceregister/base/a;->a:Ljava/lang/String;

    :cond_0
    return-void
.end method

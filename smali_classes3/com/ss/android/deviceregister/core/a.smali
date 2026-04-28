.class public Lcom/ss/android/deviceregister/core/a;
.super Ljava/lang/Object;
.source "DeviceRegisterConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/core/a$a;
    }
.end annotation


# static fields
.field private static a:[Ljava/lang/String; = null

.field private static b:Lcom/ss/android/deviceregister/core/a$a; = null

.field private static c:Ljava/lang/String; = "log.isnssdk.com"

.field private static d:Z

.field public static sAntiCheatingSwitch:Z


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

.method public static URL_DEVICE_REGISTER()[Ljava/lang/String;
    .locals 5

    sget-object v0, Lcom/ss/android/deviceregister/core/a;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v2, v0

    if-lez v2, :cond_0

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/core/a;->a:[Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/ss/android/deviceregister/core/a;->c:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/service/2/device_register/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/ss/android/deviceregister/core/a;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static isAntiCheatingSwitchOpen()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/core/a;->sAntiCheatingSwitch:Z

    return v0
.end method

.method public static isEncrypt()Z
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/a;->b:Lcom/ss/android/deviceregister/core/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/a$a;->getEncryptSwitch()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static isInitWithActivity()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/core/a;->d:Z

    return v0
.end method

.method public static setAntiCheatingSwitch(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/core/a;->sAntiCheatingSwitch:Z

    return-void
.end method

.method public static setDeviceRegisterURL([Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    array-length v0, p0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p0, v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/ss/android/deviceregister/core/a;->a:[Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static setEncryptInstance(Lcom/ss/android/deviceregister/core/a$a;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/ss/android/deviceregister/core/a;->b:Lcom/ss/android/deviceregister/core/a$a;

    :cond_0
    return-void
.end method

.method public static setInitWithActivity(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/core/a;->d:Z

    return-void
.end method

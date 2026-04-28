.class final Lcom/ss/android/deviceregister/m;
.super Ljava/lang/Object;
.source "MigrateDetectorHelper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Lcom/ss/android/deviceregister/l;

    invoke-direct {v0, p0}, Lcom/ss/android/deviceregister/l;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/l;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/i;->clearSp(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;

    move-result-object v1

    invoke-interface {v1}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/deviceregister/base/e;->setOldDeviceId(Ljava/lang/String;)V

    const-string v2, "openudid"

    invoke-interface {v1, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    const-string v2, "clientudid"

    invoke-interface {v1, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    const-string/jumbo v2, "udid"

    invoke-interface {v1, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    const-string/jumbo v2, "udid_list"

    invoke-interface {v1, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    const-string v2, "device_id"

    invoke-interface {v1, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    const-string v1, "clearMigrationInfo"

    invoke-static {p0, v1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Lcom/ss/android/deviceregister/l;->a()V

    return-void
.end method

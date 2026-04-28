.class public Lcom/ss/android/deviceregister/utils/c;
.super Ljava/lang/Object;
.source "GaidGetUitls.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/utils/c$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGaid(Landroid/content/Context;J)Landroid/util/Pair;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/ss/android/deviceregister/i;->isInitGaid()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/i;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v8, v0, [Landroid/util/Pair;

    new-instance v0, Landroid/util/Pair;

    const/4 v1, 0x0

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v0, v8, v9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getGaidMonitor()Lcom/ss/android/deviceregister/base/g;

    move-result-object v3

    new-instance v10, Lcom/ss/android/deviceregister/utils/c$a;

    const-string v0, "DeviceRegister.gaid"

    invoke-direct {v10, v0}, Lcom/ss/android/deviceregister/utils/c$a;-><init>(Ljava/lang/String;)V

    new-instance v11, Lcom/ss/android/deviceregister/utils/c$1;

    move-object v0, v11

    move-object v1, v8

    move-object v2, p0

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/ss/android/deviceregister/utils/c$1;-><init>([Landroid/util/Pair;Landroid/content/Context;Lcom/ss/android/deviceregister/base/g;JLjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v10, v11}, Lcom/ss/android/deviceregister/utils/c$a;->execute(Ljava/lang/Runnable;)V

    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v7, p1, p2, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    aget-object p0, v8, v9

    return-object p0
.end method

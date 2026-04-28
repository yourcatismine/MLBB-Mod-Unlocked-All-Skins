.class Lcom/moba/unityplugin/LBSManager$1;
.super Ljava/lang/Object;
.source "LBSManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/LBSManager;->RegiestLocationListenner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/LBSManager$1$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/LBSManager$1$1;-><init>(Lcom/moba/unityplugin/LBSManager$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-boolean v0, Lcom/moba/unityplugin/LBSManager;->_bGetLocation:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetisChannelHuaweiAG()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$smstartHuaweiLocation()V

    return-void

    :cond_0
    new-instance v0, Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "https://play.google.com"

    const/16 v3, 0x1194

    invoke-direct {v0, v1, v2, v3}, Lcom/moba/unityplugin/InetAddressChecker;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    new-instance v1, Lcom/moba/unityplugin/LBSManager$1$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/LBSManager$1$2;-><init>(Lcom/moba/unityplugin/LBSManager$1;)V

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/InetAddressChecker;->SetJavaCallback(Lcom/moba/unityplugin/InetAddressChecker$InetAddressCheckerCallback;)V

    invoke-virtual {v0}, Lcom/moba/unityplugin/InetAddressChecker;->check()V

    :cond_1
    return-void
.end method

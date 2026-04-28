.class Lcom/moba/unityplugin/MultiNetworkUtility$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MultiNetworkUtility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MultiNetworkUtility;->init(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 0

    invoke-static {p1}, Lcom/moba/unityplugin/MultiNetworkUtility;->-$$Nest$sfputcellularNetwork(Landroid/net/Network;)V

    invoke-static {}, Lcom/moba/unityplugin/MultiNetworkUtility;->updateMultinetorkState()V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/moba/unityplugin/MultiNetworkUtility;->-$$Nest$sfputcellularNetwork(Landroid/net/Network;)V

    invoke-static {}, Lcom/moba/unityplugin/MultiNetworkUtility;->updateMultinetorkState()V

    return-void
.end method

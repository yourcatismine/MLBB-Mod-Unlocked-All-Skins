.class Lcom/moba/unityplugin/LBSManager$1$2;
.super Ljava/lang/Object;
.source "LBSManager.java"

# interfaces
.implements Lcom/moba/unityplugin/InetAddressChecker$InetAddressCheckerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/LBSManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/LBSManager$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/LBSManager$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/LBSManager$1$2;->this$0:Lcom/moba/unityplugin/LBSManager$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->getInstance()Lcom/moba/unityplugin/GoogleLocationUtil;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetmActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/moba/unityplugin/GoogleLocationUtil;->requestLocation(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

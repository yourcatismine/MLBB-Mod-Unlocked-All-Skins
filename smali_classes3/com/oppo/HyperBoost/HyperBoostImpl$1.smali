.class Lcom/oppo/HyperBoost/HyperBoostImpl$1;
.super Ljava/lang/Object;
.source "HyperBoostImpl.java"

# interfaces
.implements Lcom/oplus/ocs/base/common/api/OnConnectionSucceedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/oppo/HyperBoost/HyperBoostImpl;->init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/oppo/HyperBoost/HyperBoostImpl;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/oppo/HyperBoost/HyperBoostImpl;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$1;->this$0:Lcom/oppo/HyperBoost/HyperBoostImpl;

    iput-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionSucceed()V
    .locals 3

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnit;->getHyperBoostClient(Landroid/content/Context;)Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->registerClient()Z

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnit;->getHyperBoostClient(Landroid/content/Context;)Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    move-result-object v0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$1;->this$0:Lcom/oppo/HyperBoost/HyperBoostImpl;

    invoke-static {v1}, Lcom/oppo/HyperBoost/HyperBoostImpl;->access$000(Lcom/oppo/HyperBoost/HyperBoostImpl;)Lcom/oplus/ocs/hyperboost/HyperBoostCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->registerNotifier(Lcom/oplus/ocs/hyperboost/HyperBoostCallback;)Z

    invoke-static {}, Lcom/oppo/HyperBoost/HyperBoostImpl;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/oppo/HyperBoost/HyperBoostImpl;->access$200()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "true"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

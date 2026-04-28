.class Lcom/oppo/HyperBoost/HyperBoostImpl$2;
.super Ljava/lang/Object;
.source "HyperBoostImpl.java"

# interfaces
.implements Lcom/oplus/ocs/base/common/api/OnConnectionFailedListener;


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


# direct methods
.method constructor <init>(Lcom/oppo/HyperBoost/HyperBoostImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl$2;->this$0:Lcom/oppo/HyperBoost/HyperBoostImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionFailed(Lcom/oplus/ocs/base/common/ConnectionResult;)V
    .locals 2

    invoke-static {}, Lcom/oppo/HyperBoost/HyperBoostImpl;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/oppo/HyperBoost/HyperBoostImpl;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/oplus/ocs/base/common/ConnectionResult;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

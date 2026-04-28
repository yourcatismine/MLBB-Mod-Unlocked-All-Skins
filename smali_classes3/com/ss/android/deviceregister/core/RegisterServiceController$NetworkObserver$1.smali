.class Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;
.super Landroid/content/BroadcastReceiver;
.source "RegisterServiceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/core/e$b;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private isFirstCallback:Z

.field final synthetic this$0:Lcom/ss/android/deviceregister/core/e$b;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/e$b;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->this$0:Lcom/ss/android/deviceregister/core/e$b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->isFirstCallback:Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    iget-boolean p1, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->isFirstCallback:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iput-boolean v0, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->isFirstCallback:Z

    return-void

    :cond_0
    if-nez p2, :cond_1

    return-void

    :cond_1
    const-string p1, "noConnectivity"

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    :cond_2
    iget-object p1, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->this$0:Lcom/ss/android/deviceregister/core/e$b;

    invoke-static {p1}, Lcom/ss/android/deviceregister/core/e$b;->a(Lcom/ss/android/deviceregister/core/e$b;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/ss/android/deviceregister/core/RegisterServiceController$NetworkObserver$1;->this$0:Lcom/ss/android/deviceregister/core/e$b;

    invoke-static {p1}, Lcom/ss/android/deviceregister/core/e$b;->b(Lcom/ss/android/deviceregister/core/e$b;)V

    :cond_3
    return-void
.end method

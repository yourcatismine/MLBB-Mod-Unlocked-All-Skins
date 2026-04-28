.class Lcom/alibaba/sdk/android/httpdns/net/a$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/net/a;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/alibaba/sdk/android/httpdns/net/a;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/net/a;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/a$1;->a:Lcom/alibaba/sdk/android/httpdns/net/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/a$1;->a:Lcom/alibaba/sdk/android/httpdns/net/a;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/net/a;->a(Lcom/alibaba/sdk/android/httpdns/net/a;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/alibaba/sdk/android/httpdns/net/a$1$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/alibaba/sdk/android/httpdns/net/a$1$1;-><init>(Lcom/alibaba/sdk/android/httpdns/net/a$1;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

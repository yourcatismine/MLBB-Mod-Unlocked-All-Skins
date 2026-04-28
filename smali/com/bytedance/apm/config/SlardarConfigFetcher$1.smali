.class Lcom/bytedance/apm/config/SlardarConfigFetcher$1;
.super Landroid/content/BroadcastReceiver;
.source "SlardarConfigFetcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/config/i;->f()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/apm/config/i;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/i;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/SlardarConfigFetcher$1;->this$0:Lcom/bytedance/apm/config/i;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p2, :cond_0

    :try_start_0
    const-string p1, "PROCESS_NAME"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/apm/util/z;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/config/SlardarConfigFetcher$1$1;

    invoke-direct {p2, p0}, Lcom/bytedance/apm/config/SlardarConfigFetcher$1$1;-><init>(Lcom/bytedance/apm/config/SlardarConfigFetcher$1;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

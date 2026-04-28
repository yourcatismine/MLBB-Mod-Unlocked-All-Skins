.class Lcom/bytedance/common/utility/AppLogNetworkStatusMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "AppLogNetworkStatusMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/common/utility/a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/common/utility/a;


# direct methods
.method constructor <init>(Lcom/bytedance/common/utility/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/common/utility/AppLogNetworkStatusMonitor$1;->this$0:Lcom/bytedance/common/utility/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/common/utility/AppLogNetworkStatusMonitor$1;->this$0:Lcom/bytedance/common/utility/a;

    iget-object p2, p1, Lcom/bytedance/common/utility/a;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object p2

    iput-object p2, p1, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "receive connectivity exception: "

    invoke-static {p2, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

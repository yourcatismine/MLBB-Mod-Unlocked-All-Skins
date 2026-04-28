.class Lcom/bytedance/crash/anr/e$1$1;
.super Ljava/lang/Thread;
.source "ANRThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/e$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/anr/e$1;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/e$1;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/e$1$1;->a:Lcom/bytedance/crash/anr/e$1;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getDefaultAnrCheckInterval()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/e$1$1;->a:Lcom/bytedance/crash/anr/e$1;

    iget-object v0, v0, Lcom/bytedance/crash/anr/e$1;->a:Lcom/bytedance/crash/anr/e;

    invoke-static {v0}, Lcom/bytedance/crash/anr/e;->a(Lcom/bytedance/crash/anr/e;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/e$1$1;->a:Lcom/bytedance/crash/anr/e$1;

    iget-object v0, v0, Lcom/bytedance/crash/anr/e$1;->a:Lcom/bytedance/crash/anr/e;

    invoke-static {v0}, Lcom/bytedance/crash/anr/e;->b(Lcom/bytedance/crash/anr/e;)Lcom/bytedance/crash/anr/c;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/anr/c;->startCheck(Lorg/json/JSONArray;J)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/anr/e;->a(J)J

    goto :goto_0
.end method

.class Lcom/bytedance/crash/NpthApm;
.super Ljava/lang/Object;
.source "NpthApm.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/l;->init()V

    invoke-static {}, Lcom/bytedance/apm/m;->init()V

    new-instance v0, Lcom/bytedance/crash/NpthApm$1;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthApm$1;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/npth/a;->setNpthCallback(Lcom/bytedance/apm/npth/a$c;)V

    new-instance v0, Lcom/bytedance/crash/NpthApm$2;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthApm$2;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/maps/a;->SetCallback(Lcom/bytedance/apm/maps/a$a;)V

    new-instance v0, Lcom/bytedance/crash/NpthApm$3;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthApm$3;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm/npth/a;->setMonitorListener(Lcom/bytedance/apm/npth/a$b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

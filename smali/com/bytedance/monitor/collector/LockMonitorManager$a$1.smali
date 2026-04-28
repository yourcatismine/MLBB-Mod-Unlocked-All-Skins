.class final Lcom/bytedance/monitor/collector/LockMonitorManager$a$1;
.super Ljava/lang/Object;
.source "LockMonitorManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/collector/LockMonitorManager$a;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/LockMonitorManager$a;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a$1;->a:Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a$1;->a:Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$300(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V

    return-void
.end method

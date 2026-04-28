.class Lcom/bytedance/crash/anr/e$1;
.super Ljava/lang/Object;
.source "ANRThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/anr/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/anr/e;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/e$1;->a:Lcom/bytedance/crash/anr/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/anr/e$1;->a:Lcom/bytedance/crash/anr/e;

    invoke-static {v0}, Lcom/bytedance/crash/anr/e;->a(Lcom/bytedance/crash/anr/e;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "oldAnr start"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v0, Lcom/bytedance/crash/anr/e$1$1;

    const-string v1, "anr_monitor_new"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/crash/anr/e$1$1;-><init>(Lcom/bytedance/crash/anr/e$1;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/e$1$1;->start()V

    return-void
.end method

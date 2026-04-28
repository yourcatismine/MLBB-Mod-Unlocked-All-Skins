.class final Lcom/bytedance/common/graphics/GraphicsMonitor$2;
.super Ljava/lang/Object;
.source "GraphicsMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/common/graphics/GraphicsMonitor;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "bytegpu: "

    :try_start_0
    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$000()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$100()V

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$200()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$300()V

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$500()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$402(D)D

    goto :goto_0

    :cond_0
    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-static {v1, v2}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$402(D)D

    :goto_0
    const-string v1, "atrace_gpu"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/common/graphics/GraphicsMonitor;->access$400()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

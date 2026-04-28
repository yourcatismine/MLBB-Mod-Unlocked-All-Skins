.class Lcom/bytedance/monitor/util/thread/inner/a$2;
.super Ljava/lang/Object;
.source "ApmInnerHandlerThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/util/thread/inner/a;->scheduleWithFixedDelay(Lcom/bytedance/monitor/util/thread/e;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/util/thread/e;

.field final synthetic b:J

.field final synthetic c:Lcom/bytedance/monitor/util/thread/inner/a;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/util/thread/inner/a;Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    iput-object p2, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->a:Lcom/bytedance/monitor/util/thread/e;

    iput-wide p3, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/inner/a;)Landroid/util/SparseBooleanArray;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->a:Lcom/bytedance/monitor/util/thread/e;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    invoke-static {v1}, Lcom/bytedance/monitor/util/thread/inner/a;->b(Lcom/bytedance/monitor/util/thread/inner/a;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "scheduleWithFixedDelay run, canceled? "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->a:Lcom/bytedance/monitor/util/thread/e;

    invoke-static {v3}, Lcom/bytedance/monitor/util/thread/c;->getTaskInfo(Lcom/bytedance/monitor/util/thread/e;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/inner/a;Ljava/lang/String;)V

    :cond_0
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->a:Lcom/bytedance/monitor/util/thread/e;

    invoke-interface {v0}, Lcom/bytedance/monitor/util/thread/e;->run()V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    const-string v1, "scheduleWithFixedDelay run"

    invoke-static {v0, v1}, Lcom/bytedance/monitor/util/thread/inner/a;->a(Lcom/bytedance/monitor/util/thread/inner/a;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/inner/a;->c(Lcom/bytedance/monitor/util/thread/inner/a;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->c:Lcom/bytedance/monitor/util/thread/inner/a;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/inner/a;->c(Lcom/bytedance/monitor/util/thread/inner/a;)Landroid/os/Handler;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/monitor/util/thread/inner/a$2;->b:J

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

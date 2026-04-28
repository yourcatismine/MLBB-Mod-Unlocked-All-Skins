.class Lcom/bytedance/apm6/util/timetask/b$a;
.super Ljava/lang/Object;
.source "AsyncTaskManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/util/timetask/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/util/timetask/b;

.field private b:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method private constructor <init>(Lcom/bytedance/apm6/util/timetask/b;Lcom/bytedance/apm6/util/timetask/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/util/timetask/b$a;->a:Lcom/bytedance/apm6/util/timetask/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm6/util/timetask/b$a;->b:Lcom/bytedance/apm6/util/timetask/a;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/util/timetask/b;Lcom/bytedance/apm6/util/timetask/a;Lcom/bytedance/apm6/util/timetask/b$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/util/timetask/b$a;-><init>(Lcom/bytedance/apm6/util/timetask/b;Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "APM-Task"

    invoke-static {v0}, Lcom/bytedance/apm6/util/l;->beginSection(Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/util/timetask/b$a;->b:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/util/timetask/a;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " exception"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "APM-AsyncTask"

    invoke-static {v2, v1, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    invoke-static {}, Lcom/bytedance/apm6/util/l;->endSection()V

    return-void
.end method

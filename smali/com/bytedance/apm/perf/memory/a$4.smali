.class Lcom/bytedance/apm/perf/memory/a$4;
.super Ljava/lang/Object;
.source "DetectActivityLeakTask.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/memory/a;->c(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lcom/bytedance/apm/perf/memory/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/memory/a$4;->b:Lcom/bytedance/apm/perf/memory/a;

    iput-object p2, p0, Lcom/bytedance/apm/perf/memory/a$4;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public queueIdle()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$4;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/apm/perf/memory/utils/a;->unbindDrawables(Landroid/app/Activity;)V

    const/4 v0, 0x0

    return v0
.end method

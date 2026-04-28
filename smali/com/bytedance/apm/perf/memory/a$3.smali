.class Lcom/bytedance/apm/perf/memory/a$3;
.super Ljava/lang/Object;
.source "DetectActivityLeakTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/memory/a;->a(Landroid/app/Activity;)V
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

    iput-object p1, p0, Lcom/bytedance/apm/perf/memory/a$3;->b:Lcom/bytedance/apm/perf/memory/a;

    iput-object p2, p0, Lcom/bytedance/apm/perf/memory/a$3;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/memory/a$3;->b:Lcom/bytedance/apm/perf/memory/a;

    iget-object v1, p0, Lcom/bytedance/apm/perf/memory/a$3;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/bytedance/apm/perf/memory/a;->b(Lcom/bytedance/apm/perf/memory/a;Landroid/app/Activity;)V

    return-void
.end method

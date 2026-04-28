.class Lcom/bytedance/apm6/fd/c$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "FdCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/fd/c;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/fd/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/fd/c;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/fd/c$1;->a:Lcom/bytedance/apm6/fd/c;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/apm6/util/timetask/a;-><init>(J)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/fd/c$1;->a:Lcom/bytedance/apm6/fd/c;

    invoke-static {v1}, Lcom/bytedance/apm6/fd/c;->a(Lcom/bytedance/apm6/fd/c;)Lcom/bytedance/apm6/util/timetask/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c$1;->a:Lcom/bytedance/apm6/fd/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/apm6/fd/c;->a(Lcom/bytedance/apm6/fd/c;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c$1;->a:Lcom/bytedance/apm6/fd/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/fd/c;->a(Lcom/bytedance/apm6/fd/c;Z)Z

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c$1;->a:Lcom/bytedance/apm6/fd/c;

    invoke-static {v0}, Lcom/bytedance/apm6/fd/c;->b(Lcom/bytedance/apm6/fd/c;)V

    return-void
.end method

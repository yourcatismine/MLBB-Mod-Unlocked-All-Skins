.class final Lcom/bytedance/apm6/cpu/collect/f$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "InitiativeCpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/cpu/collect/f;->a(Ljava/lang/String;DDZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:D

.field final synthetic d:D


# direct methods
.method constructor <init>(ZLjava/lang/String;DD)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->a:Z

    iput-object p2, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->b:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->c:D

    iput-wide p5, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->d:D

    invoke-direct {p0}, Lcom/bytedance/apm6/util/timetask/a;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->a:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/a$a;->FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/cpu/collect/a$a;->BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

    :goto_0
    move-object v2, v0

    new-instance v0, Lcom/bytedance/apm6/cpu/collect/e;

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->b:Ljava/lang/String;

    iget-wide v4, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->c:D

    const-wide/16 v6, 0x0

    iget-wide v8, p0, Lcom/bytedance/apm6/cpu/collect/f$1;->d:D

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Lcom/bytedance/apm6/cpu/collect/e;-><init>(Lcom/bytedance/apm6/cpu/collect/a$a;Ljava/lang/String;DDDDLcom/bytedance/watson/assist/api/c$a;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/cpu/collect/e;->setIsAutoSample(Z)V

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/f;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/f;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method

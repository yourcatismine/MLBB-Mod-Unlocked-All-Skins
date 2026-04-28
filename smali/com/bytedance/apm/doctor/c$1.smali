.class Lcom/bytedance/apm/doctor/c$1;
.super Ljava/lang/Object;
.source "DoctorManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/doctor/c;->onEvent(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/bytedance/apm/doctor/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/doctor/c;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/doctor/c$1;->d:Lcom/bytedance/apm/doctor/c;

    iput-object p2, p0, Lcom/bytedance/apm/doctor/c$1;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/bytedance/apm/doctor/c$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/doctor/c$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTaskName()Ljava/lang/String;
    .locals 1

    const-string v0, "doctor"

    return-object v0
.end method

.method public getTaskType()Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/doctor/c$1;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/doctor/c$a;

    iget-object v2, p0, Lcom/bytedance/apm/doctor/c$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/doctor/c$1;->c:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Lcom/bytedance/apm/doctor/c$a;->onEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

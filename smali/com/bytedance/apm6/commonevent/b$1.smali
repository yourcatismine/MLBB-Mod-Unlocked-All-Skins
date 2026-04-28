.class final Lcom/bytedance/apm6/commonevent/b$1;
.super Ljava/lang/Object;
.source "CommonEventDeliverer.java"

# interfaces
.implements Lcom/bytedance/apm6/util/cache/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/commonevent/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/apm6/util/cache/a$a<",
        "Lcom/bytedance/apm6/monitor/c;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvict(Lcom/bytedance/apm6/monitor/c;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/commonevent/b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "evicted Monitorable "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "APM-CommonEvent"

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onEvict(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/bytedance/apm6/monitor/c;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm6/commonevent/b$1;->onEvict(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

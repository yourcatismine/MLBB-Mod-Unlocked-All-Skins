.class Lcom/bytedance/apm6/memory/c$b;
.super Lcom/bytedance/apm6/service/lifecycle/b;
.source "MemoryCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/memory/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/memory/c;


# direct methods
.method private constructor <init>(Lcom/bytedance/apm6/memory/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-direct {p0}, Lcom/bytedance/apm6/service/lifecycle/b;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/memory/c;Lcom/bytedance/apm6/memory/c$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/memory/c$b;-><init>(Lcom/bytedance/apm6/memory/c;)V

    return-void
.end method


# virtual methods
.method public final onBackground(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "isStopWhenBackground:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {v0}, Lcom/bytedance/apm6/memory/c;->b(Lcom/bytedance/apm6/memory/c;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "APM-Memory"

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {p1}, Lcom/bytedance/apm6/memory/c;->b(Lcom/bytedance/apm6/memory/c;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {p1}, Lcom/bytedance/apm6/memory/c;->d(Lcom/bytedance/apm6/memory/c;)V

    :cond_1
    return-void
.end method

.method public final onFront(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "isStopWhenBackground:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {v0}, Lcom/bytedance/apm6/memory/c;->b(Lcom/bytedance/apm6/memory/c;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "APM-Memory"

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {p1}, Lcom/bytedance/apm6/memory/c;->b(Lcom/bytedance/apm6/memory/c;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm6/memory/c$b;->a:Lcom/bytedance/apm6/memory/c;

    invoke-static {p1}, Lcom/bytedance/apm6/memory/c;->c(Lcom/bytedance/apm6/memory/c;)V

    :cond_1
    return-void
.end method

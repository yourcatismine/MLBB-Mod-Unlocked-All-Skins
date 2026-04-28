.class Lcom/bytedance/crash/upload/d$3;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/d;

.field private b:I


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$3;->a:Lcom/bytedance/crash/upload/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x64

    iput p1, p0, Lcom/bytedance/crash/upload/d$3;->b:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/alog/a;->isInit()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/crash/upload/d$3;->a:Lcom/bytedance/crash/upload/d;

    invoke-static {v0}, Lcom/bytedance/crash/upload/d;->c(Lcom/bytedance/crash/upload/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/d$3;->a:Lcom/bytedance/crash/upload/d;

    invoke-static {v0}, Lcom/bytedance/crash/upload/d;->d(Lcom/bytedance/crash/upload/d;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$b;

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/d$b;->b()V

    iget-object v2, p0, Lcom/bytedance/crash/upload/d$3;->a:Lcom/bytedance/crash/upload/d;

    invoke-static {v2, v1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/upload/d;Lcom/bytedance/crash/upload/d$b;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/d$3;->a:Lcom/bytedance/crash/upload/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/d;->a(Lcom/bytedance/crash/upload/d;Ljava/util/HashMap;)Ljava/util/HashMap;

    return-void

    :cond_2
    :goto_1
    iget v0, p0, Lcom/bytedance/crash/upload/d$3;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/bytedance/crash/upload/d$3;->b:I

    if-lez v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

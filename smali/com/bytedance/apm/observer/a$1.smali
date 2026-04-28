.class Lcom/bytedance/apm/observer/a$1;
.super Ljava/lang/Object;
.source "LogObserver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/observer/a;->notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lcom/bytedance/apm/observer/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/observer/a;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/observer/a$1;->d:Lcom/bytedance/apm/observer/a;

    iput-object p2, p0, Lcom/bytedance/apm/observer/a$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/apm/observer/a$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/apm/observer/a$1;->c:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/observer/a$1;->d:Lcom/bytedance/apm/observer/a;

    iget-object v0, v0, Lcom/bytedance/apm/observer/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/listener/a;

    iget-object v2, p0, Lcom/bytedance/apm/observer/a$1;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/apm/observer/a$1;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/observer/a$1;->c:Lorg/json/JSONObject;

    invoke-interface {v1, v2, v3, v4}, Lcom/bytedance/apm/listener/a;->onLog(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;
.super Ljava/lang/Object;
.source "OkHttpEventFactory.java"

# interfaces
.implements Lokhttp3/EventListener$Factory;


# instance fields
.field public originFactory:Lokhttp3/EventListener$Factory;


# direct methods
.method public constructor <init>(Lokhttp3/EventListener$Factory;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;->originFactory:Lokhttp3/EventListener$Factory;

    return-void
.end method


# virtual methods
.method public create(Lokhttp3/Call;)Lokhttp3/EventListener;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;->originFactory:Lokhttp3/EventListener$Factory;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lokhttp3/EventListener$Factory;->create(Lokhttp3/Call;)Lokhttp3/EventListener;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;

    invoke-direct {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;-><init>(Lokhttp3/EventListener;)V

    return-object v0
.end method

.class Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;
.super Lokio/ForwardingSource;
.source "InterceptorImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a(Lokio/Source;)Lokio/Source;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;Lokio/Source;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;

    invoke-direct {p0, p2}, Lokio/ForwardingSource;-><init>(Lokio/Source;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    invoke-super {p0}, Lokio/ForwardingSource;->close()V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;

    invoke-static {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->b(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;)V

    return-void
.end method

.method public read(Lokio/Buffer;J)J
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lokio/ForwardingSource;->read(Lokio/Buffer;J)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-ltz p3, :cond_0

    iget-object p3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;

    invoke-static {p3}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;)J

    move-result-wide v0

    add-long/2addr v0, p1

    invoke-static {p3, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;J)J

    :cond_0
    return-wide p1
.end method

.class Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;
.super Lokhttp3/ResponseBody;
.source "InterceptorImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;

.field private final b:Lokhttp3/Response;

.field private final c:Lokhttp3/ResponseBody;

.field private final d:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

.field private e:Lokio/BufferedSource;

.field private f:J


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;Lokhttp3/Response;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;

    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->f:J

    iput-object p2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->b:Lokhttp3/Response;

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->c:Lokhttp3/ResponseBody;

    iput-object p3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->d:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->f:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->f:J

    return-wide p1
.end method

.method private a(Lokio/Source;)Lokio/Source;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a$1;-><init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;Lokio/Source;)V

    return-object v0
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->d:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->d:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->f:J

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesReceived(J)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->d:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->b:Lokhttp3/Response;

    invoke-static {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Lokhttp3/Response;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->c:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->close()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a()V

    return-void
.end method

.method public contentLength()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->c:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->c:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public source()Lokio/BufferedSource;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->e:Lokio/BufferedSource;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->c:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->a(Lokio/Source;)Lokio/Source;

    move-result-object v0

    invoke-static {v0}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->e:Lokio/BufferedSource;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;->e:Lokio/BufferedSource;

    return-object v0
.end method

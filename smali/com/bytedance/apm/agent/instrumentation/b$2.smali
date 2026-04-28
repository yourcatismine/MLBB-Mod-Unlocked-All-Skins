.class Lcom/bytedance/apm/agent/instrumentation/b$2;
.super Ljava/lang/Object;
.source "HttpURLConnectionExtension.java"

# interfaces
.implements Lcom/bytedance/apm/agent/instrumentation/io/d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/agent/instrumentation/b;->getOutputStream()Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

.field final synthetic b:Lcom/bytedance/apm/agent/instrumentation/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/agent/instrumentation/b;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->b:Lcom/bytedance/apm/agent/instrumentation/b;

    iput-object p2, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public streamComplete(Lcom/bytedance/apm/agent/instrumentation/io/c;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->b:Lcom/bytedance/apm/agent/instrumentation/b;

    invoke-static {v0}, Lcom/bytedance/apm/agent/instrumentation/b;->a(Lcom/bytedance/apm/agent/instrumentation/b;)Ljava/net/HttpURLConnection;

    move-result-object v0

    const-string v1, "content-length"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/apm/agent/instrumentation/io/c;->getBytes()J

    move-result-wide v1

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesSent(J)V

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->b:Lcom/bytedance/apm/agent/instrumentation/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-static {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/b;->a(Lcom/bytedance/apm/agent/instrumentation/b;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    :cond_1
    return-void
.end method

.method public streamError(Lcom/bytedance/apm/agent/instrumentation/io/c;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->a:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-virtual {p1}, Lcom/bytedance/apm/agent/instrumentation/io/c;->getBytes()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesSent(J)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/b$2;->b:Lcom/bytedance/apm/agent/instrumentation/b;

    invoke-virtual {p1}, Lcom/bytedance/apm/agent/instrumentation/io/c;->getException()Ljava/lang/Exception;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/b;->a(Lcom/bytedance/apm/agent/instrumentation/b;Ljava/lang/Exception;)V

    return-void
.end method

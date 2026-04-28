.class Lcom/moba/common/network/http/HttpWebRequest$1;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Lcom/moba/common/network/http/IAsyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/common/network/http/HttpWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/common/network/http/HttpWebRequest;


# direct methods
.method constructor <init>(Lcom/moba/common/network/http/HttpWebRequest;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/common/network/http/IAsyncCallback;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputStream(I)Ljava/io/OutputStream;
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IAsyncCallback;->getOutputStream(I)Ljava/io/OutputStream;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onResult(Lcom/moba/common/network/http/IWebResponse;)V
    .locals 5

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0, p1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fputmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;Lcom/moba/common/network/http/IWebResponse;)V

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getCode()I

    move-result v0

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/common/network/http/IWebResponse;->getCode()I

    move-result v1

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HttpWebRequest, begin, onResult, response: \n[tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", code: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getCode()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", message: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]\nnot equals to last response: \n[tag: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v4

    invoke-virtual {v4}, Lcom/moba/common/network/http/IWebResponse;->getTag()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/common/network/http/IWebResponse;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/common/network/http/IWebResponse;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/common/network/http/IWebResponse;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "HttpWebRequest"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0, p1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fputmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;Lcom/moba/common/network/http/IWebResponse;)V

    :goto_0
    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->getTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmDEBUGTAG(Lcom/moba/common/network/http/HttpWebRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest$1;->this$0:Lcom/moba/common/network/http/HttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/HttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_2
    return-void
.end method

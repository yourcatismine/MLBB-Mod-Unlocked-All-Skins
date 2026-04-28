.class public Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
.super Ljava/lang/Object;
.source "OkHttpMethodCall.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vk/api/sdk/okhttp/OkHttpMethodCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOkHttpMethodCall.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OkHttpMethodCall.kt\ncom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder\n*L\n1#1,70:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0005J\u0018\u0010\u0006\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0005H\u0016J\u001c\u0010\u0006\u001a\u00020\u00002\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0016H\u0016J\u0010\u0010\u0017\u001a\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0010\u0010\t\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\u0005H\u0016J\u0010\u0010\r\u001a\u00020\u00002\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u000cJ\u0010\u0010\u0010\u001a\u00020\u00002\u0006\u0010\u0010\u001a\u00020\u0005H\u0016R6\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00042\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u001e\u0010\t\u001a\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\"\u0010\r\u001a\u0004\u0018\u00010\u000c2\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000b\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;",
        "",
        "()V",
        "<set-?>",
        "",
        "",
        "args",
        "getArgs",
        "()Ljava/util/Map;",
        "method",
        "getMethod",
        "()Ljava/lang/String;",
        "Lcom/vk/api/sdk/okhttp/RequestTag;",
        "tag",
        "getTag",
        "()Lcom/vk/api/sdk/okhttp/RequestTag;",
        "version",
        "getVersion",
        "key",
        "value",
        "",
        "build",
        "Lcom/vk/api/sdk/okhttp/OkHttpMethodCall;",
        "from",
        "call",
        "Lcom/vk/api/sdk/VKMethodCall;",
        "requestTag",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private args:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private method:Ljava/lang/String;

.field private tag:Lcom/vk/api/sdk/okhttp/RequestTag;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->method:Ljava/lang/String;

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->version:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public args(Ljava/lang/String;Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public args(Ljava/util/Map;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;"
        }
    .end annotation

    const-string v0, "args"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object p0
.end method

.method public final args(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public build()Lcom/vk/api/sdk/okhttp/OkHttpMethodCall;
    .locals 1

    new-instance v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall;

    invoke-direct {v0, p0}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall;-><init>(Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;)V

    return-object v0
.end method

.method public from(Lcom/vk/api/sdk/VKMethodCall;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->method(Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->version(Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getArgs()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args(Ljava/util/Map;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    return-object p0
.end method

.method public final getArgs()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->args:Ljava/util/Map;

    return-object v0
.end method

.method public final getMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final getTag()Lcom/vk/api/sdk/okhttp/RequestTag;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->tag:Lcom/vk/api/sdk/okhttp/RequestTag;

    return-object v0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->version:Ljava/lang/String;

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1

    const-string v0, "method"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->method:Ljava/lang/String;

    return-object p0
.end method

.method public final tag(Lcom/vk/api/sdk/okhttp/RequestTag;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->tag:Lcom/vk/api/sdk/okhttp/RequestTag;

    return-object p0
.end method

.method public version(Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;
    .locals 1

    const-string/jumbo v0, "version"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->version:Ljava/lang/String;

    return-object p0
.end method

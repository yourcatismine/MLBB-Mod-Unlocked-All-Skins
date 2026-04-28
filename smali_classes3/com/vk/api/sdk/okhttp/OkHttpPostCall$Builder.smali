.class public final Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;
.super Ljava/lang/Object;
.source "OkHttpPostCall.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vk/api/sdk/okhttp/OkHttpPostCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOkHttpPostCall.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OkHttpPostCall.kt\ncom/vk/api/sdk/okhttp/OkHttpPostCall$Builder\n*L\n1#1,61:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0010$\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0013\u001a\u00020\u0014J\u001a\u0010\u0007\u001a\u00020\u00002\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0015J\u000e\u0010\u0016\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u000bJ\u000e\u0010\u0010\u001a\u00020\u00002\u0006\u0010\u0010\u001a\u00020\u0005R6\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u00042\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;",
        "",
        "()V",
        "<set-?>",
        "",
        "",
        "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
        "parts",
        "getParts",
        "()Ljava/util/Map;",
        "timeoutMs",
        "",
        "getTimeoutMs",
        "()J",
        "setTimeoutMs",
        "(J)V",
        "url",
        "getUrl",
        "()Ljava/lang/String;",
        "build",
        "Lcom/vk/api/sdk/okhttp/OkHttpPostCall;",
        "",
        "timeout",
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
.field private parts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
            ">;"
        }
    .end annotation
.end field

.field private timeoutMs:J

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->url:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->parts:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final build()Lcom/vk/api/sdk/okhttp/OkHttpPostCall;
    .locals 2

    new-instance v0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;-><init>(Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public final getParts()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->parts:Ljava/util/Map;

    return-object v0
.end method

.method public final getTimeoutMs()J
    .locals 2

    iget-wide v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->timeoutMs:J

    return-wide v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final parts(Ljava/util/Map;)Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
            ">;)",
            "Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;"
        }
    .end annotation

    const-string v0, "parts"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->parts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->parts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object p0
.end method

.method public final setTimeoutMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->timeoutMs:J

    return-void
.end method

.method public final timeout(J)Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;
    .locals 1

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;

    iput-wide p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->timeoutMs:J

    return-object p0
.end method

.method public final url(Ljava/lang/String;)Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->url:Ljava/lang/String;

    return-object p0
.end method

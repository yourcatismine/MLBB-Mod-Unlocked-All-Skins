.class public final Lcom/vk/api/sdk/okhttp/OkHttpPostCall;
.super Ljava/lang/Object;
.source "OkHttpPostCall.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0015B\u000f\u0008\u0012\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u000f\u0008\u0016\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007R\u001d\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/vk/api/sdk/okhttp/OkHttpPostCall;",
        "",
        "b",
        "Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;",
        "(Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;)V",
        "call",
        "Lcom/vk/api/sdk/VKHttpPostCall;",
        "(Lcom/vk/api/sdk/VKHttpPostCall;)V",
        "parts",
        "",
        "",
        "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
        "getParts",
        "()Ljava/util/Map;",
        "timeoutMs",
        "",
        "getTimeoutMs",
        "()J",
        "url",
        "getUrl",
        "()Ljava/lang/String;",
        "Builder",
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
.field private final parts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/vk/api/sdk/internal/HttpMultipartEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final timeoutMs:J

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/vk/api/sdk/VKHttpPostCall;)V
    .locals 2

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->url:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getParts()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->parts:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getTimeoutMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->timeoutMs:J

    return-void
.end method

.method private constructor <init>(Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getTimeoutMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->url:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getParts()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->parts:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getTimeoutMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->timeoutMs:J

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal timeout value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getTimeoutMs()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal url value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public synthetic constructor <init>(Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;-><init>(Lcom/vk/api/sdk/okhttp/OkHttpPostCall$Builder;)V

    return-void
.end method


# virtual methods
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

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->parts:Ljava/util/Map;

    return-object v0
.end method

.method public final getTimeoutMs()J
    .locals 2

    iget-wide v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->timeoutMs:J

    return-wide v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpPostCall;->url:Ljava/lang/String;

    return-object v0
.end method

.class public final Lcom/vk/api/sdk/okhttp/ProgressRequestBody;
.super Lokhttp3/RequestBody;
.source "ProgressRequestBody.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/okhttp/ProgressRequestBody$CountingSink;,
        Lcom/vk/api/sdk/okhttp/ProgressRequestBody$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00122\u00020\u0001:\u0002\u0012\u0013B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u0005J\u0008\u0010\u0008\u001a\u00020\u0007H\u0016J\n\u0010\t\u001a\u0004\u0018\u00010\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u0007H\u0002J\u0010\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/vk/api/sdk/okhttp/ProgressRequestBody;",
        "Lokhttp3/RequestBody;",
        "requestBody",
        "progressListener",
        "Lcom/vk/api/sdk/VKApiProgressListener;",
        "(Lokhttp3/RequestBody;Lcom/vk/api/sdk/VKApiProgressListener;)V",
        "lastNotifyTime",
        "",
        "contentLength",
        "contentType",
        "Lokhttp3/MediaType;",
        "notifyProgressSend",
        "",
        "progress",
        "maxValue",
        "writeTo",
        "sink",
        "Lokio/BufferedSink;",
        "Companion",
        "CountingSink",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/vk/api/sdk/okhttp/ProgressRequestBody$Companion;

.field private static final NOTIFY_INTERVAL:J


# instance fields
.field private lastNotifyTime:J

.field private final progressListener:Lcom/vk/api/sdk/VKApiProgressListener;

.field private final requestBody:Lokhttp3/RequestBody;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/vk/api/sdk/okhttp/ProgressRequestBody$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->Companion:Lcom/vk/api/sdk/okhttp/ProgressRequestBody$Companion;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->NOTIFY_INTERVAL:J

    return-void
.end method

.method public constructor <init>(Lokhttp3/RequestBody;Lcom/vk/api/sdk/VKApiProgressListener;)V
    .locals 1

    const-string v0, "requestBody"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    iput-object p2, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->progressListener:Lcom/vk/api/sdk/VKApiProgressListener;

    return-void
.end method

.method public static final synthetic access$notifyProgressSend(Lcom/vk/api/sdk/okhttp/ProgressRequestBody;JJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->notifyProgressSend(JJ)V

    return-void
.end method

.method private final notifyProgressSend(JJ)V
    .locals 5

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->progressListener:Lcom/vk/api/sdk/VKApiProgressListener;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->lastNotifyTime:J

    sub-long/2addr v0, v2

    sget-wide v2, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->NOTIFY_INTERVAL:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    long-to-float p3, p3

    const/high16 p4, 0x447a0000    # 1000.0f

    div-float/2addr p4, p3

    long-to-float p1, p1

    mul-float p1, p1, p4

    float-to-int p1, p1

    mul-float p3, p3, p4

    float-to-int p2, p3

    iget-object p3, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->progressListener:Lcom/vk/api/sdk/VKApiProgressListener;

    invoke-interface {p3, p1, p2}, Lcom/vk/api/sdk/VKApiProgressListener;->onProgress(II)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->lastNotifyTime:J

    :cond_1
    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string/jumbo v0, "sink"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody$CountingSink;

    check-cast p1, Lokio/Sink;

    invoke-direct {v0, p0, p1}, Lcom/vk/api/sdk/okhttp/ProgressRequestBody$CountingSink;-><init>(Lcom/vk/api/sdk/okhttp/ProgressRequestBody;Lokio/Sink;)V

    check-cast v0, Lokio/Sink;

    invoke-static {v0}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object p1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    invoke-virtual {v0, p1}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    invoke-interface {p1}, Lokio/BufferedSink;->flush()V

    return-void
.end method

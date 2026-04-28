.class public Lcom/bytedance/tracing/internal/utils/a;
.super Ljava/lang/Object;
.source "RandomUtil.java"


# static fields
.field private static final a:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Random;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/tracing/internal/utils/a$1;

    invoke-direct {v0}, Lcom/bytedance/tracing/internal/utils/a$1;-><init>()V

    sput-object v0, Lcom/bytedance/tracing/internal/utils/a;->a:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static current()Ljava/util/Random;
    .locals 1

    sget-object v0, Lcom/bytedance/tracing/internal/utils/a;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Random;

    return-object v0
.end method

.method public static uniqueId()J
    .locals 5

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :goto_0
    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    invoke-static {}, Lcom/bytedance/tracing/internal/utils/a;->current()Ljava/util/Random;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Random;->nextLong()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    return-wide v0
.end method

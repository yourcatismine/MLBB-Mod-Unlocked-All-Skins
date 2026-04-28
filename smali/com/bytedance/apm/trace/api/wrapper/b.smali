.class public Lcom/bytedance/apm/trace/api/wrapper/b;
.super Ljava/lang/Object;
.source "TracingWrapperFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Lcom/bytedance/apm/trace/api/wrapper/c;)Lcom/bytedance/apm/trace/api/wrapper/a;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/bytedance/apm/trace/api/wrapper/b;->create(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Lcom/bytedance/apm/trace/api/wrapper/c;Z)Lcom/bytedance/apm/trace/api/wrapper/a;

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Lcom/bytedance/apm/trace/api/wrapper/c;Z)Lcom/bytedance/apm/trace/api/wrapper/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/api/wrapper/b$1;->a:[I

    invoke-virtual {p2}, Lcom/bytedance/apm/trace/api/wrapper/c;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p2, Lcom/bytedance/apm/trace/model/wrapper/c;

    new-instance v0, Lcom/bytedance/apm/trace/api/d;

    invoke-direct {v0, p0, p1, p3}, Lcom/bytedance/apm/trace/api/d;-><init>(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Z)V

    invoke-direct {p2, v0}, Lcom/bytedance/apm/trace/model/wrapper/c;-><init>(Lcom/bytedance/apm/trace/api/d;)V

    return-object p2

    :cond_1
    new-instance p2, Lcom/bytedance/apm/trace/model/wrapper/b;

    new-instance v0, Lcom/bytedance/apm/trace/api/d;

    invoke-direct {v0, p0, p1, p3}, Lcom/bytedance/apm/trace/api/d;-><init>(Ljava/lang/String;Lcom/bytedance/apm/trace/api/e;Z)V

    invoke-direct {p2, v0}, Lcom/bytedance/apm/trace/model/wrapper/b;-><init>(Lcom/bytedance/apm/trace/api/d;)V

    return-object p2
.end method

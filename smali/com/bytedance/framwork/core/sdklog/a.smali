.class public abstract Lcom/bytedance/framwork/core/sdklog/a;
.super Ljava/lang/Object;
.source "LogHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/sdklog/a$a;,
        Lcom/bytedance/framwork/core/sdklog/a$c;,
        Lcom/bytedance/framwork/core/sdklog/a$b;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/bytedance/framwork/core/sdklog/a$c;

.field protected c:Ljava/lang/String;

.field protected d:Lcom/bytedance/framwork/core/sdklog/a$b;

.field protected e:Lcom/bytedance/framwork/core/sdklog/d;

.field private f:J

.field private g:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/a$b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->d:Lcom/bytedance/framwork/core/sdklog/a$b;

    if-eqz p2, :cond_1

    invoke-interface {p2}, Lcom/bytedance/framwork/core/sdklog/a$b;->getLogType()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklog/d;->getInstance(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklog/d;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->e:Lcom/bytedance/framwork/core/sdklog/d;

    iget-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    invoke-virtual {p1, p2, p0}, Lcom/bytedance/framwork/core/sdklog/d;->registerLogHandler(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklog/a;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "type is empty."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "config is null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/a$b;Lcom/bytedance/framwork/core/sdklog/a$c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->d:Lcom/bytedance/framwork/core/sdklog/a$b;

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdklog/a;->b:Lcom/bytedance/framwork/core/sdklog/a$c;

    if-eqz p2, :cond_2

    if-eqz p3, :cond_1

    invoke-interface {p2}, Lcom/bytedance/framwork/core/sdklog/a$b;->getLogType()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklog/d;->getInstance(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklog/d;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->e:Lcom/bytedance/framwork/core/sdklog/d;

    iget-object p2, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    invoke-virtual {p1, p2, p0}, Lcom/bytedance/framwork/core/sdklog/d;->registerLogHandler(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklog/a;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "type is empty."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "responseConfig is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "config is null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    return-object v0
.end method

.method protected a([BZ)V
    .locals 0

    return-void
.end method

.method protected abstract a(Ljava/lang/String;[B)Z
.end method

.method b()Lcom/bytedance/framwork/core/sdklog/a$b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->d:Lcom/bytedance/framwork/core/sdklog/a$b;

    return-object v0
.end method

.method c()Lcom/bytedance/framwork/core/sdklog/a$c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->b:Lcom/bytedance/framwork/core/sdklog/a$c;

    return-object v0
.end method

.method d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public enqueue(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklog/c;->safeGetBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/framwork/core/sdklog/a;->enqueue([B)Z

    move-result p1

    return p1
.end method

.method public enqueue([B)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->e:Lcom/bytedance/framwork/core/sdklog/d;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklog/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/framwork/core/sdklog/d;->a(Ljava/lang/String;[B)Z

    move-result p1

    return p1
.end method

.method public getLastStopTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->f:J

    return-wide v0
.end method

.method public getStopMoreChannelInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklog/a;->g:J

    return-wide v0
.end method

.method public setLastStopTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->f:J

    return-void
.end method

.method public setLastSuccessChannel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->a:Ljava/lang/String;

    return-void
.end method

.method public setStopMoreChannelInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->g:J

    return-void
.end method

.method public updateConfig(Lcom/bytedance/framwork/core/sdklog/a$b;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklog/a;->d:Lcom/bytedance/framwork/core/sdklog/a$b;

    return-void
.end method

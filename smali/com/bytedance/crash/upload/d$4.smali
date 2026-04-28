.class final Lcom/bytedance/crash/upload/d$4;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/d;->a(Landroid/content/Context;Lcom/bytedance/crash/CrashCallbackEx;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/crash/upload/d$b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/bytedance/crash/upload/d$b;Lcom/bytedance/crash/upload/d$b;)I
    .locals 5

    iget-wide v0, p1, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    iget-wide v2, p2, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p1, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    iget-wide p1, p2, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/crash/upload/d$b;

    check-cast p2, Lcom/bytedance/crash/upload/d$b;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/upload/d$4;->a(Lcom/bytedance/crash/upload/d$b;Lcom/bytedance/crash/upload/d$b;)I

    move-result p1

    return p1
.end method

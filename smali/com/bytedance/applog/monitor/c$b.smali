.class Lcom/bytedance/applog/monitor/c$b;
.super Ljava/lang/Object;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/applog/monitor/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field a:I

.field b:J

.field c:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->c:J

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/applog/monitor/c$b;->c:J

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/applog/monitor/c$b;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    iput v0, p0, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget-wide v0, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->b:J

    iget-wide v0, p1, Lcom/bytedance/applog/monitor/c$b;->c:J

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->c:J

    return-void
.end method

.class public Lcom/ss/android/common/active/a$a;
.super Ljava/lang/Thread;
.source "ActiveUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/active/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Z

.field private final b:Lcom/ss/android/common/active/a$b;

.field private final c:Landroid/content/Context;

.field private final d:[Ljava/lang/String;

.field private final e:Z

.field private f:J


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;ZZLcom/ss/android/common/active/a$b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/active/a$a;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/ss/android/common/active/a$a;->d:[Ljava/lang/String;

    iput-boolean p3, p0, Lcom/ss/android/common/active/a$a;->a:Z

    iput-object p5, p0, Lcom/ss/android/common/active/a$a;->b:Lcom/ss/android/common/active/a$b;

    iput-boolean p4, p0, Lcom/ss/android/common/active/a$a;->e:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ss/android/common/active/a$a;->f:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Lcom/ss/android/common/active/a;->b()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    iget-wide v0, p0, Lcom/ss/android/common/active/a$a;->f:J

    invoke-static {v0, v1}, Lcom/ss/android/common/active/a;->a(J)J

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/active/a$a;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/ss/android/common/active/a$a;->d:[Ljava/lang/String;

    iget-boolean v4, p0, Lcom/ss/android/common/active/a$a;->a:Z

    iget-boolean v5, p0, Lcom/ss/android/common/active/a$a;->e:Z

    invoke-static {v0, v1, v4, v5}, Lcom/ss/android/common/active/a;->a(Landroid/content/Context;[Ljava/lang/String;ZZ)Z

    move-result v0

    iget-object v1, p0, Lcom/ss/android/common/active/a$a;->b:Lcom/ss/android/common/active/a$b;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Lcom/ss/android/common/active/a$b;->onResult(Z)V

    :cond_1
    if-eqz v0, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/ss/android/common/active/a;->b()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-lez v6, :cond_2

    sget-object v4, Lcom/bytedance/applog/monitor/c$a;->active:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->total_success:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {}, Lcom/ss/android/common/active/a;->b()J

    move-result-wide v6

    sub-long v6, v0, v6

    invoke-static {v4, v5, v6, v7}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    invoke-static {v2, v3}, Lcom/ss/android/common/active/a;->a(J)J

    :cond_2
    sget-object v2, Lcom/bytedance/applog/monitor/c$a;->active:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    iget-wide v4, p0, Lcom/ss/android/common/active/a$a;->f:J

    sub-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    :cond_3
    return-void
.end method

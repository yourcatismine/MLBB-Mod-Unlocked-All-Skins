.class final Lcom/bytedance/framwork/core/monitor/b$2;
.super Ljava/lang/Object;
.source "MonitorCommon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/monitor/b;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/bytedance/article/common/monitor/alog/a;


# direct methods
.method constructor <init>(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/monitor/b$2;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/framwork/core/monitor/b$2;->b:J

    iput-wide p4, p0, Lcom/bytedance/framwork/core/monitor/b$2;->c:J

    iput-object p6, p0, Lcom/bytedance/framwork/core/monitor/b$2;->d:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/framwork/core/monitor/b$2;->e:Lcom/bytedance/article/common/monitor/alog/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/framwork/core/monitor/b$2;->a:Ljava/lang/String;

    iget-wide v1, p0, Lcom/bytedance/framwork/core/monitor/b$2;->b:J

    iget-wide v3, p0, Lcom/bytedance/framwork/core/monitor/b$2;->c:J

    iget-object v5, p0, Lcom/bytedance/framwork/core/monitor/b$2;->d:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/framwork/core/monitor/b$2;->e:Lcom/bytedance/article/common/monitor/alog/a;

    invoke-static/range {v0 .. v6}, Lcom/bytedance/framwork/core/monitor/b;->tryUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/article/common/monitor/alog/a;)V

    return-void
.end method

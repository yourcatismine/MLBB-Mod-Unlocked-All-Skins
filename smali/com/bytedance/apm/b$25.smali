.class final Lcom/bytedance/apm/b$25;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->feedbackReport(JJZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:J

.field final synthetic c:Z


# direct methods
.method constructor <init>(JJZ)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/b$25;->a:J

    iput-wide p3, p0, Lcom/bytedance/apm/b$25;->b:J

    iput-boolean p5, p0, Lcom/bytedance/apm/b$25;->c:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/apm/b$25;->a:J

    iget-wide v3, p0, Lcom/bytedance/apm/b$25;->b:J

    iget-boolean v5, p0, Lcom/bytedance/apm/b$25;->c:Z

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/b;->reportLegacyMonitorLog(Landroid/content/Context;JJZ)V

    return-void
.end method

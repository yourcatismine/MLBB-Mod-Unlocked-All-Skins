.class Lcom/bytedance/apm/trace/f$1;
.super Ljava/lang/Object;
.source "TraceStats.java"

# interfaces
.implements Lcom/bytedance/apm/trace/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/trace/f;->a(ILjava/lang/String;Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/launch/h$a;

.field final synthetic b:I

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/bytedance/apm/trace/f;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/trace/f;Lcom/bytedance/apm/launch/h$a;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/f$1;->e:Lcom/bytedance/apm/trace/f;

    iput-object p2, p0, Lcom/bytedance/apm/trace/f$1;->a:Lcom/bytedance/apm/launch/h$a;

    iput p3, p0, Lcom/bytedance/apm/trace/f$1;->b:I

    iput-object p4, p0, Lcom/bytedance/apm/trace/f$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/apm/trace/f$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lockTime(J)V
    .locals 8

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/trace/f$1;->a:Lcom/bytedance/apm/launch/h$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/launch/h$a;->setLockTime(J)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/launch/evil/a;->fetchLaunchBinderData()J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/f$1;->a:Lcom/bytedance/apm/launch/h$a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/launch/h$a;->setBinderTime(J)V

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm/trace/f$1;->e:Lcom/bytedance/apm/trace/f;

    iget v2, p0, Lcom/bytedance/apm/trace/f$1;->b:I

    iget-object v3, p0, Lcom/bytedance/apm/trace/f$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedance/apm/trace/f$1;->d:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/apm/trace/f;->a(Lcom/bytedance/apm/trace/f;)J

    move-result-wide v5

    iget-object v7, p0, Lcom/bytedance/apm/trace/f$1;->a:Lcom/bytedance/apm/launch/h$a;

    invoke-static/range {v1 .. v7}, Lcom/bytedance/apm/trace/f;->a(Lcom/bytedance/apm/trace/f;ILjava/lang/String;Ljava/lang/String;JLcom/bytedance/apm/launch/h$a;)V

    return-void
.end method

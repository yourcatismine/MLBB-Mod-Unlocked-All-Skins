.class Lcom/bytedance/apm/trace/f$2;
.super Ljava/lang/Object;
.source "TraceStats.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    iput-object p1, p0, Lcom/bytedance/apm/trace/f$2;->e:Lcom/bytedance/apm/trace/f;

    iput-object p2, p0, Lcom/bytedance/apm/trace/f$2;->a:Lcom/bytedance/apm/launch/h$a;

    iput p3, p0, Lcom/bytedance/apm/trace/f$2;->b:I

    iput-object p4, p0, Lcom/bytedance/apm/trace/f$2;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/apm/trace/f$2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lcom/bytedance/apm/trace/f$2;->e:Lcom/bytedance/apm/trace/f;

    invoke-static {v0}, Lcom/bytedance/apm/trace/f;->b(Lcom/bytedance/apm/trace/f;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/a;->fetchLaunchBinderData()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v2, p0, Lcom/bytedance/apm/trace/f$2;->a:Lcom/bytedance/apm/launch/h$a;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/apm/launch/h$a;->setBinderTime(J)V

    :cond_0
    iget-object v3, p0, Lcom/bytedance/apm/trace/f$2;->e:Lcom/bytedance/apm/trace/f;

    iget v4, p0, Lcom/bytedance/apm/trace/f$2;->b:I

    iget-object v5, p0, Lcom/bytedance/apm/trace/f$2;->c:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/apm/trace/f$2;->d:Ljava/lang/String;

    invoke-static {v3}, Lcom/bytedance/apm/trace/f;->a(Lcom/bytedance/apm/trace/f;)J

    move-result-wide v7

    iget-object v9, p0, Lcom/bytedance/apm/trace/f$2;->a:Lcom/bytedance/apm/launch/h$a;

    invoke-static/range {v3 .. v9}, Lcom/bytedance/apm/trace/f;->a(Lcom/bytedance/apm/trace/f;ILjava/lang/String;Ljava/lang/String;JLcom/bytedance/apm/launch/h$a;)V

    return-void
.end method

.class Lcom/bytedance/monitor/util/thread/a$3;
.super Ljava/lang/Object;
.source "AsyncTaskManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/inner/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/monitor/util/thread/a;->c(Lcom/bytedance/monitor/util/thread/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/util/thread/a;


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/util/thread/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/a$3;->a:Lcom/bytedance/monitor/util/thread/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTid(J)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/monitor/util/thread/a$3;->a:Lcom/bytedance/monitor/util/thread/a;

    invoke-static {v0}, Lcom/bytedance/monitor/util/thread/a;->a(Lcom/bytedance/monitor/util/thread/a;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

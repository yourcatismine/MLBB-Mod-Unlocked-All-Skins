.class Lcom/bytedance/monitor/util/thread/inner/a$a;
.super Ljava/lang/Object;
.source "ApmInnerHandlerThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/util/thread/inner/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field a:Lcom/bytedance/monitor/util/thread/e;

.field b:J


# direct methods
.method public constructor <init>(Lcom/bytedance/monitor/util/thread/e;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/monitor/util/thread/inner/a$a;->a:Lcom/bytedance/monitor/util/thread/e;

    iput-wide p2, p0, Lcom/bytedance/monitor/util/thread/inner/a$a;->b:J

    return-void
.end method

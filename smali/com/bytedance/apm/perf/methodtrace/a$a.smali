.class Lcom/bytedance/apm/perf/methodtrace/a$a;
.super Ljava/lang/Object;
.source "MethodTraceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/perf/methodtrace/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:J

.field c:[Ljava/lang/StackTraceElement;

.field final synthetic d:Lcom/bytedance/apm/perf/methodtrace/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/methodtrace/a;Ljava/lang/String;J[Ljava/lang/StackTraceElement;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a$a;->d:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm/perf/methodtrace/a$a;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm/perf/methodtrace/a$a;->b:J

    iput-object p5, p0, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    return-void
.end method

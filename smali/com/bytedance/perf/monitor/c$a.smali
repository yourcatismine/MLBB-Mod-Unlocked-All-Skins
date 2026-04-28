.class final Lcom/bytedance/perf/monitor/c$a;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/perf/monitor/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field static final a:Lcom/bytedance/perf/monitor/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/perf/monitor/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/perf/monitor/c;-><init>(Lcom/bytedance/perf/monitor/c$1;)V

    sput-object v0, Lcom/bytedance/perf/monitor/c$a;->a:Lcom/bytedance/perf/monitor/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

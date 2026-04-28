.class Lcom/bytedance/apm/perf/e$a;
.super Ljava/lang/Object;
.source "PerfConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/perf/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/perf/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/perf/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/perf/e;-><init>(Lcom/bytedance/apm/perf/e$1;)V

    sput-object v0, Lcom/bytedance/apm/perf/e$a;->a:Lcom/bytedance/apm/perf/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm/perf/e;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/perf/e$a;->a:Lcom/bytedance/apm/perf/e;

    return-object v0
.end method

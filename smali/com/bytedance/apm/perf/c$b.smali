.class Lcom/bytedance/apm/perf/c$b;
.super Ljava/lang/Object;
.source "DataAggregator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/perf/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/perf/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/perf/c;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/c;-><init>()V

    sput-object v0, Lcom/bytedance/apm/perf/c$b;->a:Lcom/bytedance/apm/perf/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm/perf/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/perf/c$b;->a:Lcom/bytedance/apm/perf/c;

    return-object v0
.end method

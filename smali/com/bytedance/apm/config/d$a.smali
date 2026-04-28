.class public final Lcom/bytedance/apm/config/d$a;
.super Ljava/lang/Object;
.source "ApmReportConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:J


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/config/d$a;->a:I

    const-wide/32 v0, 0x7fffffff

    iput-wide v0, p0, Lcom/bytedance/apm/config/d$a;->b:J

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/config/d$a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/config/d$a;->a:I

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/config/d$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/d$a;->b:J

    return-wide v0
.end method


# virtual methods
.method public build()Lcom/bytedance/apm/config/d;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/config/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/apm/config/d;-><init>(Lcom/bytedance/apm/config/d$a;Lcom/bytedance/apm/config/d$1;)V

    return-object v0
.end method

.method public setOnceReportMaxSizeBytes(I)Lcom/bytedance/apm/config/d$a;
    .locals 2

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/config/d$a;->b:J

    return-object p0
.end method

.method public setReportMode(I)Lcom/bytedance/apm/config/d$a;
    .locals 2

    iput p1, p0, Lcom/bytedance/apm/config/d$a;->a:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-wide/32 v0, 0x7d000

    iput-wide v0, p0, Lcom/bytedance/apm/config/d$a;->b:J

    :cond_0
    return-object p0
.end method

.class public Lcom/bytedance/apm/config/d;
.super Ljava/lang/Object;
.source "ApmReportConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/d$a;
    }
.end annotation


# static fields
.field public static final REPORT_SMALL_BATCH_ONCE_SIZE_BYTES:I = 0x7d000


# instance fields
.field private a:I

.field private b:J


# direct methods
.method private constructor <init>(Lcom/bytedance/apm/config/d$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm/config/d$a;->a(Lcom/bytedance/apm/config/d$a;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/config/d;->a:I

    invoke-static {p1}, Lcom/bytedance/apm/config/d$a;->b(Lcom/bytedance/apm/config/d$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/d;->b:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/config/d$a;Lcom/bytedance/apm/config/d$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/config/d;-><init>(Lcom/bytedance/apm/config/d$a;)V

    return-void
.end method

.method public static newBuilder()Lcom/bytedance/apm/config/d$a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/d$a;

    invoke-direct {v0}, Lcom/bytedance/apm/config/d$a;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getOnceReportMaxSizeBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/d;->b:J

    return-wide v0
.end method

.method public getReportMode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/config/d;->a:I

    return v0
.end method

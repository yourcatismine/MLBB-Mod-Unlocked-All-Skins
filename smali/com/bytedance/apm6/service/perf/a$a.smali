.class public Lcom/bytedance/apm6/service/perf/a$a;
.super Ljava/lang/Object;
.source "ICpuDataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/service/perf/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:D

.field private c:I


# direct methods
.method public constructor <init>(Ljava/lang/String;DI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/service/perf/a$a;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm6/service/perf/a$a;->b:D

    iput p4, p0, Lcom/bytedance/apm6/service/perf/a$a;->c:I

    return-void
.end method


# virtual methods
.method public getCpuUsage()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/service/perf/a$a;->b:D

    return-wide v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/service/perf/a$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getTid()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/service/perf/a$a;->c:I

    return v0
.end method

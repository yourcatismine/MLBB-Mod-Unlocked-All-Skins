.class Lcom/bytedance/apm/trace/fps/a$a;
.super Ljava/lang/Object;
.source "FpsAggregateManger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/trace/fps/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:J

.field private b:I

.field public type:Ljava/lang/String;

.field public value:F


# direct methods
.method constructor <init>(Ljava/lang/String;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/a$a;->type:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/trace/fps/a$a;->value:F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/a$a;->a:J

    const/4 p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/trace/fps/a$a;->b:I

    return-void
.end method


# virtual methods
.method a()F
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/trace/fps/a$a;->b:I

    if-lez v0, :cond_0

    iget v1, p0, Lcom/bytedance/apm/trace/fps/a$a;->value:F

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method a(F)V
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/trace/fps/a$a;->value:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/bytedance/apm/trace/fps/a$a;->value:F

    iget p1, p0, Lcom/bytedance/apm/trace/fps/a$a;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/trace/fps/a$a;->b:I

    return-void
.end method

.method a(J)Z
    .locals 3

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/a$a;->a:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x1d4c0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

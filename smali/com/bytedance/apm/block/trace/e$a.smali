.class Lcom/bytedance/apm/block/trace/e$a;
.super Ljava/lang/Object;
.source "JankTracer.java"

# interfaces
.implements Lcom/bytedance/apm/block/trace/e$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/trace/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collectEnd()V
    .locals 0

    return-void
.end method

.method public doFrame(J[J)V
    .locals 0

    return-void
.end method

.method public needFilter()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

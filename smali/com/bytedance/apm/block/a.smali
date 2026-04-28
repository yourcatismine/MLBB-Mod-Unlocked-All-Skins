.class public abstract Lcom/bytedance/apm/block/a;
.super Ljava/lang/Object;
.source "AbsLooperObserver.java"


# instance fields
.field private a:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/a;->a:Z

    return-void
.end method


# virtual methods
.method public dispatchBegin(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm/block/a;->a:Z

    return-void
.end method

.method public dispatchEnd(JJJJZ)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/a;->a:Z

    return-void
.end method

.method public doFrame(Ljava/lang/String;JJ)V
    .locals 0

    return-void
.end method

.method public isDispatchBegin()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/a;->a:Z

    return v0
.end method

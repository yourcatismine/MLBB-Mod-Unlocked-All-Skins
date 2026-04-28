.class public Lcom/bytedance/apm/structure/c;
.super Lcom/bytedance/apm/structure/d;
.source "LimitStack.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/bytedance/apm/structure/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field a:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/structure/d;-><init>()V

    iput p1, p0, Lcom/bytedance/apm/structure/c;->a:I

    return-void
.end method


# virtual methods
.method public push(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget v0, p0, Lcom/bytedance/apm/structure/c;->b:I

    iget v1, p0, Lcom/bytedance/apm/structure/c;->a:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm/structure/c;->pop()Ljava/lang/Object;

    :cond_0
    invoke-super {p0, p1}, Lcom/bytedance/apm/structure/d;->push(Ljava/lang/Object;)V

    return-void
.end method

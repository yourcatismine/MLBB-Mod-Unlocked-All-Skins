.class public Lcom/bytedance/apm/structure/d;
.super Ljava/lang/Object;
.source "ListStack.java"

# interfaces
.implements Lcom/bytedance/apm/structure/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/apm/structure/a<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field b:I

.field private c:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/structure/d;->c:I

    iput v0, p0, Lcom/bytedance/apm/structure/d;->b:I

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    return-void
.end method

.method public isEmpty()Z
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/structure/d;->b:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public peek()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    iget v1, p0, Lcom/bytedance/apm/structure/d;->c:I

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public pop()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    iget v1, p0, Lcom/bytedance/apm/structure/d;->c:I

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    iget v2, p0, Lcom/bytedance/apm/structure/d;->c:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget v1, p0, Lcom/bytedance/apm/structure/d;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/bytedance/apm/structure/d;->b:I

    return-object v0
.end method

.method public push(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget p1, p0, Lcom/bytedance/apm/structure/d;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/structure/d;->b:I

    iget p1, p0, Lcom/bytedance/apm/structure/d;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/structure/d;->c:I

    return-void
.end method

.method public size()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/structure/d;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

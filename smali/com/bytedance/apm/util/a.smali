.class public abstract Lcom/bytedance/apm/util/a;
.super Ljava/lang/Object;
.source "AbsMinHeap.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    array-length p1, p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/util/a;->buildHeap(I)V

    return-void
.end method

.method private a(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private b(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0x1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method


# virtual methods
.method abstract a(Ljava/lang/Object;Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation
.end method

.method public buildHeap(I)V
    .locals 1

    div-int/lit8 v0, p1, 0x2

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/apm/util/a;->heapify(II)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getRoot()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public heapify(II)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/bytedance/apm/util/a;->a(I)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/util/a;->b(I)I

    move-result v1

    if-ge v0, p2, :cond_0

    iget-object v2, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    aget-object v3, v2, v0

    aget-object v2, v2, p1

    invoke-virtual {p0, v3, v2}, Lcom/bytedance/apm/util/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    if-ge v1, p2, :cond_1

    iget-object v2, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    aget-object v3, v2, v1

    aget-object v2, v2, v0

    invoke-virtual {p0, v3, v2}, Lcom/bytedance/apm/util/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    if-ne v1, p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0, p1, v1}, Lcom/bytedance/apm/util/a;->swap(II)V

    invoke-virtual {p0, v1, p2}, Lcom/bytedance/apm/util/a;->heapify(II)V

    return-void
.end method

.method public setRoot(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    array-length p1, v0

    invoke-virtual {p0, v1, p1}, Lcom/bytedance/apm/util/a;->heapify(II)V

    return-void
.end method

.method public swap(II)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/util/a;->a:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aget-object v2, v0, p2

    aput-object v2, v0, p1

    aput-object v1, v0, p2

    return-void
.end method

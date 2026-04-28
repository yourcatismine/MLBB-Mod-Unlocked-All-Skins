.class public Lmaster/flame/danmaku/danmaku/model/android/Danmakus;
.super Ljava/lang/Object;
.source "Danmakus.java"

# interfaces
.implements Lmaster/flame/danmaku/danmaku/model/IDanmakus;


# instance fields
.field private endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

.field private endSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

.field public items:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            ">;"
        }
    .end annotation
.end field

.field private mComparator:Lmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;

.field private mDuplicateMergingEnabled:Z

.field private mLockObject:Ljava/lang/Object;

.field private volatile mSize:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mSortType:I

.field private startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

.field private startSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

.field private subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(IZLmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;)V

    return-void
.end method

.method public constructor <init>(IZLmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    if-nez p1, :cond_0

    if-nez p3, :cond_3

    new-instance p3, Lmaster/flame/danmaku/danmaku/model/IDanmakus$TimeComparator;

    invoke-direct {p3, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$TimeComparator;-><init>(Z)V

    goto :goto_0

    :cond_0
    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    new-instance p3, Lmaster/flame/danmaku/danmaku/model/IDanmakus$YPosComparator;

    invoke-direct {p3, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$YPosComparator;-><init>(Z)V

    goto :goto_0

    :cond_1
    const/4 p3, 0x2

    if-ne p1, p3, :cond_2

    new-instance p3, Lmaster/flame/danmaku/danmaku/model/IDanmakus$YPosDescComparator;

    invoke-direct {p3, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$YPosDescComparator;-><init>(Z)V

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    :cond_3
    :goto_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    goto :goto_1

    :cond_4
    iput-boolean p2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    invoke-virtual {p3, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;->setDuplicateMergingEnabled(Z)V

    new-instance p2, Ljava/util/TreeSet;

    invoke-direct {p2, p3}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    iput-object p3, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mComparator:Lmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;

    :goto_1
    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->setItems(Ljava/util/Collection;)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(IZ)V

    return-void
.end method

.method private createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 1

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/Danmaku;

    invoke-direct {v0, p1}, Lmaster/flame/danmaku/danmaku/model/Danmaku;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private setDuplicateMergingEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mComparator:Lmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;

    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$BaseComparator;->setDuplicateMergingEnabled(Z)V

    iput-boolean p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    return-void
.end method

.method private subset(JJ)Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/Collection<",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            ">;"
        }
    .end annotation

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    if-nez v0, :cond_1

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-boolean v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(Z)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    iput-object v1, v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-nez v0, :cond_2

    const-string/jumbo v0, "start"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_2
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-nez v0, :cond_3

    const-string v0, "end"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_3
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {v0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {p1, p3, p4}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast p1, Ljava/util/SortedSet;

    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object p3, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endSubItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-interface {p1, p2, p3}, Ljava/util/SortedSet;->subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public addItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public clear()V
    .locals 3

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Collection;->clear()V

    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    const-string/jumbo v0, "start"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    const-string v0, "end"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_1
    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public contains(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public first()Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    return-object v0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast v0, Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public forEach(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer<",
            "-",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            "*>;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;->before()V

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;->accept(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    goto :goto_0

    :cond_4
    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    :goto_1
    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;->after()V

    return-void
.end method

.method public forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer<",
            "-",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            "*>;)V"
        }
    .end annotation

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->forEach(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getCollection()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public last()Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    return-object v0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast v0, Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public obtainSynchronizer()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    return-object v0
.end method

.method public removeItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isOutside()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setVisibility(Z)V

    :cond_1
    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    invoke-interface {v2, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    monitor-exit v1

    const/4 p1, 0x1

    return p1

    :cond_2
    monitor-exit v1

    return v0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setItems(Ljava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->clear()V

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    invoke-interface {v2, p1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    :goto_0
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_1

    iput v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    if-nez p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    :goto_1
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setSubItemsDuplicateMergingEnabled(Z)V
    .locals 2

    iput-boolean p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    if-nez v0, :cond_0

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(Z)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object v1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    iput-object v1, v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->setDuplicateMergingEnabled(Z)V

    return-void
.end method

.method public size()I
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public sub(JJ)Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 5

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    const/4 v1, 0x4

    if-nez v0, :cond_2

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    if-ne v0, v1, :cond_1

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    iput-object v2, v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object v3, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    invoke-virtual {v2, v3}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->setItems(Ljava/util/Collection;)V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-boolean v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mDuplicateMergingEnabled:Z

    invoke-direct {v0, v2}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(Z)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object v2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    iput-object v2, v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    :cond_2
    :goto_0
    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mSortType:I

    if-ne v0, v1, :cond_3

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    return-object p1

    :cond_3
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-nez v0, :cond_4

    const-string/jumbo v0, "start"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_4
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-nez v0, :cond_5

    const-string v0, "end"

    invoke-direct {p0, v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->createItem(Ljava/lang/String;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_5
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v0

    sub-long v0, p1, v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_6

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v0

    cmp-long v2, p3, v0

    if-gtz v2, :cond_6

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    return-object p1

    :cond_6
    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {v0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {p1, p3, p4}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->mLockObject:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    iget-object p2, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    iget-object p3, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->items:Ljava/util/Collection;

    check-cast p3, Ljava/util/SortedSet;

    iget-object p4, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->startItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->endItem:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-interface {p3, p4, v0}, Ljava/util/SortedSet;->subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;

    move-result-object p3

    invoke-virtual {p2, p3}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->setItems(Ljava/util/Collection;)V

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subItems:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    return-object p1

    :catchall_1
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p2

    :cond_7
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public subnew(JJ)Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->subset(JJ)Ljava/util/Collection;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    new-instance p1, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {p1, p2}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

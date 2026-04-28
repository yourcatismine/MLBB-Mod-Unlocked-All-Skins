.class final Lcom/unity3d/player/p;
.super Ljava/lang/Object;


# static fields
.field private static a:Z

.field private static b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static c:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/unity3d/player/p;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/unity3d/player/p;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/p;->d:Z

    iput-boolean v0, p0, Lcom/unity3d/player/p;->e:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/unity3d/player/p;->f:Z

    iput-boolean v0, p0, Lcom/unity3d/player/p;->g:Z

    return-void
.end method

.method static a()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/unity3d/player/p;->a:Z

    return-void
.end method

.method static a(Z)V
    .locals 1

    sget-object v0, Lcom/unity3d/player/p;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static b()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/unity3d/player/p;->a:Z

    return-void
.end method

.method static c()Z
    .locals 1

    sget-boolean v0, Lcom/unity3d/player/p;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/unity3d/player/p;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static d()Z
    .locals 1

    sget-boolean v0, Lcom/unity3d/player/p;->a:Z

    return v0
.end method

.method static e()Z
    .locals 1

    sget-object v0, Lcom/unity3d/player/p;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method static f()Z
    .locals 1

    sget-object v0, Lcom/unity3d/player/p;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method


# virtual methods
.method final b(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/unity3d/player/p;->d:Z

    sget-object v0, Lcom/unity3d/player/p;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method final c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/p;->f:Z

    return-void
.end method

.method final d(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/p;->g:Z

    return-void
.end method

.method final e(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/p;->e:Z

    return-void
.end method

.method final f(Z)Z
    .locals 1

    sget-boolean v0, Lcom/unity3d/player/p;->a:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/unity3d/player/p;->d:Z

    if-eqz p1, :cond_1

    :cond_0
    iget-boolean p1, p0, Lcom/unity3d/player/p;->f:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/unity3d/player/p;->e:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method final g()Z
    .locals 1

    iget-boolean v0, p0, Lcom/unity3d/player/p;->f:Z

    return v0
.end method

.method final h()Z
    .locals 1

    iget-boolean v0, p0, Lcom/unity3d/player/p;->g:Z

    return v0
.end method

.method final i()Z
    .locals 1

    iget-boolean v0, p0, Lcom/unity3d/player/p;->e:Z

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

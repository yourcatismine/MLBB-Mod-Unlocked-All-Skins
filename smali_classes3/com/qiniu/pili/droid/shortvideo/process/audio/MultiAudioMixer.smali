.class public Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;
.super Ljava/lang/Object;
.source "MultiAudioMixer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;
    }
.end annotation


# static fields
.field private static final g:Z


# instance fields
.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

.field private volatile c:Z

.field private volatile d:Z

.field private volatile e:Z

.field private volatile f:J

.field private mMixerId:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->a()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->g:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->mMixerId:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    return-void
.end method

.method private static a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiAudioMixer"

    const-string v2, "onAudioMixCompleted !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;->a()V

    :cond_0
    return-void
.end method

.method private static a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;I)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAudioMixFailed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;->a(I)V

    :cond_0
    return-void
.end method

.method private static a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;[BJ)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAudioMixed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;->a([BJ)V

    :cond_0
    return-void
.end method

.method private a([Ljava/nio/ByteBuffer;[FJ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->mix([Ljava/nio/ByteBuffer;[F)[B

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

    invoke-static {p2, p1, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;[BJ)V

    :cond_0
    return-void
.end method

.method private b()V
    .locals 8

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "doAudioMixing +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c(J)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    move-result-object v5

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [F

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v1, v7, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v7}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e()Ljava/nio/ByteBuffer;

    move-result-object v7

    aput-object v7, v5, v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v7}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getVolume()F

    move-result v7

    aput v7, v6, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v5, v6, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a([Ljava/nio/ByteBuffer;[FJ)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "doAudioMixing -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V

    return-void
.end method

.method private b(J)V
    .locals 7

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "doAudioMixing +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c(J)Ljava/util/ArrayList;

    move-result-object v0

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->f:J

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    const/4 v1, 0x1

    cmp-long v5, p1, v3

    if-ltz v5, :cond_0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    new-array v0, v1, [Ljava/nio/ByteBuffer;

    new-array v1, v1, [F

    const/16 v3, 0x800

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    aput-object v3, v0, v4

    const/4 v3, 0x0

    aput v3, v1, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [F

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e()Ljava/nio/ByteBuffer;

    move-result-object v5

    aput-object v5, v1, v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v5}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getVolume()F

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    move-object v0, v1

    move-object v1, v3

    :goto_1
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a([Ljava/nio/ByteBuffer;[FJ)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "doAudioMixing -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private c(J)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/ArrayList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v2, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b(J)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    move-result-object v3

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    move-result-object v3

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->e()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Ljava/nio/ByteBuffer;)I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private c()Z
    .locals 5

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->f:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private d()V
    .locals 1

    :goto_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private e()V
    .locals 4

    const-wide/16 v0, 0x0

    :goto_0
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    if-nez v2, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b(J)V

    const-wide/16 v2, 0x5ab3

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private f()V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "releaseAudioResample +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    iget-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->a()V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->release()Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "releaseAudioResample -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g()V
    .locals 12

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "triggerAudioResample +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->d()Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    move-result-object v3

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getFilepath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getStartTime()J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getEndTime()J

    move-result-wide v7

    const v9, 0xac44

    const/4 v10, 0x1

    const/16 v11, 0x800

    invoke-virtual/range {v3 .. v11}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Ljava/lang/String;JJIII)Z

    goto :goto_0

    :cond_0
    const/16 v0, 0x800

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->init(I)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "triggerAudioResample -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private native init(I)Z
.end method

.method private native mix([Ljava/nio/ByteBuffer;[F)[B
.end method

.method private native release()Z
.end method


# virtual methods
.method public a()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancel +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancel -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->f:J

    return-void
.end method

.method public a(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;",
            "Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;",
            ")V"
        }
    .end annotation

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->g:Z

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->s:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "can\'t found pldroid_amix.so !"

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;)V

    const/16 p1, 0xc

    invoke-static {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;I)V

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "mix +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "mix already started"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;I)V

    return-void

    :cond_1
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getFilepath()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;

    invoke-direct {v3, v0}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->hasAudio()Z

    move-result v0

    xor-int/2addr v0, v1

    if-eqz v0, :cond_3

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->getDurationMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->f:J

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLMediaFile;->release()V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e:Z

    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "mix -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "invalid params !"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-static {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;I)V

    return-void
.end method

.method public run()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "run +"

    const-string v2, "MultiAudioMixer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->g()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->e()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d()V

    :goto_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->f()V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->c:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->d:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "run -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

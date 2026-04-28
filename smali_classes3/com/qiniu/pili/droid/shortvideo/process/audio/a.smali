.class public Lcom/qiniu/pili/droid/shortvideo/process/audio/a;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;,
        Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;,
        Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;,
        Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;
    }
.end annotation


# static fields
.field private static final G:Z


# instance fields
.field private A:F

.field private B:F

.field private C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

.field private D:J

.field private E:Z

.field private F:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;"
        }
    .end annotation
.end field

.field private b:I

.field private c:I

.field private d:J

.field private e:I

.field private f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private g:Lcom/qiniu/droid/shortvideo/q/b;

.field private h:Lcom/qiniu/droid/shortvideo/q/b;

.field private i:J

.field private j:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private k:Ljava/lang/String;

.field private l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

.field private m:Ljava/nio/ByteBuffer;

.field private n:J

.field private o:Landroid/media/MediaFormat;

.field private volatile p:Z

.field private volatile q:Z

.field private volatile r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

.field private s:Ljava/nio/ByteBuffer;

.field private t:I

.field private u:Z

.field private v:Ljava/lang/Object;

.field private w:Z

.field private x:Ljava/lang/Object;

.field private y:Z

.field private z:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->a()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->G:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n:J

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->v:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->x:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z:Ljava/lang/Object;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->A:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->B:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->E:Z

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;

    invoke-direct {v1, p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->F:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge p1, v1, :cond_2

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v1, v2, :cond_1

    new-instance v1, Lcom/qiniu/droid/shortvideo/u/f;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v0, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->d()I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->a()I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "found output audio format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " in file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "MultiAudioComposer"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    return p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    return-object p0
.end method

.method private a(IIII)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a()Z

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->B:F

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->A:F

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a(FF)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a(IIII)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setupAudioMixer : mainSampleRate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mainChannels "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " otherSampleRate "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " otherChannels "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MultiAudioComposer"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/qiniu/droid/shortvideo/q/b$d;Lcom/qiniu/droid/shortvideo/q/b$c;)V
    .locals 4

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->b()Landroid/media/MediaExtractor;

    move-result-object v2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    if-eqz p2, :cond_0

    invoke-virtual {v1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    :cond_0
    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    :cond_2
    return-void
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "compose audio + "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiAudioComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$f;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V

    invoke-direct {p0, v1, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/droid/shortvideo/q/b$d;Lcom/qiniu/droid/shortvideo/q/b$c;)V

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v1, v3, v4}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;

    invoke-direct {v3, p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :goto_0
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "compose audio -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;IIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(IIII)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->y:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    return p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->D:J

    return-wide p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->s:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method private b(IIII)V
    .locals 7

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    const/16 v3, 0x10

    const/16 v6, 0x10

    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->init(IIIIII)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n:J

    return-void
.end method

.method private b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 8

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    const-wide/16 v3, 0x0

    :goto_0
    cmp-long p1, v3, v1

    if-gez p1, :cond_0

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    iget-wide v6, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    add-long/2addr v6, v3

    invoke-virtual {p1, v0, v5, v6, v7}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d:J

    add-long/2addr v3, v5

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f()V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;IIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(IIII)V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->u:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    return p0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->t:I

    return p1
.end method

.method private c(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 13

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    invoke-direct {p0, v0, v1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(IIII)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v9, v1, v3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    if-nez p1, :cond_0

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    :cond_0
    const-wide/16 v1, 0x0

    move-wide v11, v1

    :goto_0
    cmp-long p1, v11, v9

    if-gez p1, :cond_1

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    if-nez p1, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a(Ljava/nio/ByteBuffer;IJJZ)V

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d:J

    add-long/2addr v11, v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;->a(Ljava/nio/ByteBuffer;IJJZ)V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->w:Z

    return p1
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z:Ljava/lang/Object;

    return-object p0
.end method

.method private d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 4

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "the item has no audio format, do not need startSrcExtractor ! item path is : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "MultiAudioComposer"

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->b()Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    invoke-direct {p1, p0, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->C:Lcom/qiniu/pili/droid/shortvideo/process/audio/a$e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v1, p1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;

    invoke-direct {v1, p0, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V

    invoke-virtual {p1, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;

    invoke-direct {v1, p0, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V

    invoke-virtual {p1, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    return-void
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->E:Z

    return p1
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    return-object p0
.end method

.method private e()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    return-wide v0
.end method

.method private f()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_2
    return-void
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d:J

    return-wide v0
.end method

.method private g()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_0
    return-void
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/a$a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->j:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-object p0
.end method

.method private h()Z
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/droid/shortvideo/q/b$d;Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->y:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    :try_start_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :cond_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method static synthetic i(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n:J

    return-wide v0
.end method

.method static synthetic j(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g()V

    return-void
.end method

.method static synthetic k(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic l(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e:I

    return p0
.end method

.method static synthetic m(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    return-object p0
.end method

.method static synthetic n(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    return p0
.end method

.method static synthetic o(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f()V

    return-void
.end method

.method static synthetic p(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->v:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic q(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->u:Z

    return p0
.end method

.method static synthetic r(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->x:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic s(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->w:Z

    return p0
.end method

.method static synthetic t(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->s:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic u(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->t:I

    return p0
.end method

.method static synthetic v(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->D:J

    return-wide v0
.end method

.method static synthetic w(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method static synthetic x(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->E:Z

    return p0
.end method

.method static synthetic y(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    return-object p0
.end method

.method static synthetic z(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiAudioComposer"

    const-string v2, "cancel compose"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiAudioComposer"

    const-string v2, "cancel compose failed"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(FF)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->A:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->B:F

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->j:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 5

    const-string v0, "MultiAudioComposer"

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setAudioMixFile error, the audio mix file can not be null !"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, p1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v2

    if-eqz v2, :cond_1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setAudioMixFile the mix file is : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "setAudioMixFile error, there is no audio format can be found! the file is : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    return-void
.end method

.method public declared-synchronized b()V
    .locals 4

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiAudioComposer"

    const-string v2, "destroy +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n:J

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->destroy(J)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->l:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;->a()Z

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d:J

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e:I

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a:Ljava/util/LinkedList;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->g:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->m:Ljava/nio/ByteBuffer;

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->n:J

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->i:J

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->k:Ljava/lang/String;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->p:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->r:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->s:Ljava/nio/ByteBuffer;

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->t:I

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->u:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->w:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->y:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiAudioComposer"

    const-string v2, "destroy -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z

    return v0
.end method

.method public declared-synchronized d()Z
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->o:Landroid/media/MediaFormat;

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->G:Z

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit p0

    return v0

    :cond_0
    :try_start_1
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    mul-int/lit16 v0, v0, 0x800

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v0, 0x400

    int-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    :try_start_2
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-long v0, v0

    :try_start_3
    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d:J

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->F:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z

    :cond_1
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->q:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

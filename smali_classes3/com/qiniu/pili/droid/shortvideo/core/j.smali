.class public Lcom/qiniu/pili/droid/shortvideo/core/j;
.super Ljava/lang/Object;
.source "ShortAudioRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;
.implements Lcom/qiniu/pili/droid/shortvideo/core/i$b;


# instance fields
.field protected A:Landroid/content/res/AssetFileDescriptor;

.field private B:Z

.field private C:Z

.field protected D:Z

.field private E:Ljava/lang/String;

.field private F:D

.field private G:J

.field private H:J

.field protected volatile I:D

.field private J:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private K:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private L:Lcom/qiniu/droid/shortvideo/q/b;

.field private M:Landroid/media/MediaExtractor;

.field private N:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;

.field private volatile O:J

.field private final P:Ljava/lang/Object;

.field private Q:J

.field private R:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private S:J

.field private T:I

.field private volatile U:Z

.field private V:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b$a;

.field private W:Lcom/qiniu/droid/shortvideo/q/b$c;

.field protected X:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field protected volatile a:Z

.field protected volatile b:Z

.field protected volatile c:Z

.field protected volatile d:Z

.field protected volatile e:Z

.field protected volatile f:Z

.field protected g:Ljava/util/concurrent/CountDownLatch;

.field protected h:Landroid/content/Context;

.field protected i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

.field protected j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

.field protected k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

.field protected l:Lcom/qiniu/droid/shortvideo/b/a;

.field private m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

.field protected n:Lcom/qiniu/pili/droid/shortvideo/core/i;

.field private o:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

.field protected p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

.field private volatile q:Z

.field private volatile r:Z

.field private s:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field protected t:D

.field private u:Z

.field private v:Lcom/qiniu/pili/droid/shortvideo/core/a;

.field private w:Landroid/media/MediaPlayer;

.field private x:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->u:Z

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->v:Lcom/qiniu/pili/droid/shortvideo/core/a;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->H:J

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->J:Ljava/util/Stack;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->V:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j$e;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->W:Lcom/qiniu/droid/shortvideo/q/b$c;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j$f;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$f;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->X:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string v2, "init"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->H:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/j;)Lcom/qiniu/pili/droid/shortvideo/encode/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/j;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->N:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;

    return-object p1
.end method

.method private a(J)V
    .locals 6

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->H:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v0

    const v1, 0xfa000

    div-int v0, v1, v0

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr p1, v2

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result v0

    div-int/2addr v1, v0

    int-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr p1, v0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    sub-long v0, p1, v0

    long-to-double v0, v0

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v4

    const-wide v4, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v4

    add-double/2addr v2, v0

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->H:J

    sub-long/2addr p1, v2

    long-to-double p1, p1

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v2

    div-double/2addr p1, v4

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    :goto_0
    return-void
.end method

.method private a(Ljava/lang/Object;)V
    .locals 9

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "configMusicPlayer..."

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->r:Z

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    :cond_1
    :try_start_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    move-object v0, p1

    check-cast v0, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v0, p1

    check-cast v0, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    check-cast p1, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    :goto_0
    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->C:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->r:Z

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->v()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz p1, :cond_4

    invoke-interface {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/j;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->U:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/j;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->T:I

    return p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->O:J

    return-wide p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J

    return-wide p1
.end method

.method private c(Z)V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    if-eqz p1, :cond_2

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->size()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    :goto_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->size()I

    move-result p1

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1

    :cond_1
    :goto_2
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->size()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_2

    :cond_2
    instance-of p1, v0, Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    if-eqz p1, :cond_3

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_3
    move-object p1, v0

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    iput-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    if-eqz p1, :cond_5

    move-object v5, v0

    check-cast v5, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_5
    move-object p1, v0

    check-cast p1, Landroid/content/res/AssetFileDescriptor;

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    iput-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/Object;)V

    :cond_6
    :goto_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->B:Z

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J

    return-void
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/j;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->U:Z

    return p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/j;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->x()V

    return-void
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/j;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->u()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/j;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/j;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->N:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/j;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b$a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->V:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b$a;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/pili/droid/shortvideo/core/j;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->O:J

    return-wide v0
.end method

.method static synthetic j(Lcom/qiniu/pili/droid/shortvideo/core/j;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->Q:J

    return-wide v0
.end method

.method static synthetic k(Lcom/qiniu/pili/droid/shortvideo/core/j;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic l(Lcom/qiniu/pili/droid/shortvideo/core/j;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->s()Z

    move-result p0

    return p0
.end method

.method private s()Z
    .locals 6

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->O:J

    long-to-double v0, v0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->I:D

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double v2, v2, v4

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private t()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->D:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private u()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->N:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;->a()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->N:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b;

    :cond_2
    return-void
.end method

.method private v()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->r:Z

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->B:Z

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->T:I

    return-void
.end method

.method private w()V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startMusicExtractorInternal + "

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/content/res/AssetFileDescriptor;)Landroid/media/MediaExtractor;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->a(Ljava/lang/String;)Landroid/media/MediaExtractor;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/media/MediaExtractor;)Landroid/media/MediaFormat;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "start music extractor failed!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v1, Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->M:Landroid/media/MediaExtractor;

    invoke-direct {v1, v3, v0}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->W:Lcom/qiniu/droid/shortvideo/q/b$c;

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/j$c;

    invoke-direct {v1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->L:Lcom/qiniu/droid/shortvideo/q/b;

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/q/b;->a(J)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startMusicExtractorInternal - "

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private x()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onDurationTooShort()V

    :cond_0
    return-void
.end method

.method public a(D)V
    .locals 11

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->q:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->l()Z

    move-result v0

    const-string v1, "ShortAudioRecorderCore"

    if-eqz v0, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "can\'t set speed while recording!!!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v6

    if-lez v0, :cond_2

    rem-double v8, p1, v4

    cmpl-double v10, v8, v2

    if-eqz v10, :cond_4

    :cond_2
    cmpg-double v8, p1, v6

    if-gez v8, :cond_3

    div-double/2addr v6, p1

    rem-double/2addr v6, v4

    cmpl-double v4, v6, v2

    if-eqz v4, :cond_4

    :cond_3
    if-nez v0, :cond_5

    :cond_4
    const/4 v0, 0x1

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "set record speed to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->v:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(D)V

    goto :goto_1

    :cond_6
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "only support multiple of 2 !!!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public a(I)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->T:I

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string/jumbo v1, "setMusicPosition failed, you must set music file firstly!"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "prepare +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->h:Landroid/content/Context;

    iput-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance p1, Lcom/qiniu/droid/shortvideo/b/a;

    invoke-direct {p1, p2}, Lcom/qiniu/droid/shortvideo/b/a;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->isHWCodecEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;

    invoke-direct {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/SWAudioEncoder;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->k()Lcom/qiniu/pili/droid/shortvideo/core/i;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p4}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(J)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/pili/droid/shortvideo/core/i$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->X:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/b/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V

    const/16 p1, 0x400

    int-to-double p1, p1

    const-wide p3, 0x412e848000000000L    # 1000000.0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, p3

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->getSamplerate()I

    move-result p3

    int-to-double p3, p3

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, p3

    double-to-long p1, p1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->Q:J

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "prepare -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/content/res/AssetFileDescriptor;)V
    .locals 2

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->t:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->l()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v1, "Cannot add audio file when recording!"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->v()V

    return-void

    :cond_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->o:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

    return-void
.end method

.method public final a(Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "concatSections +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->e:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "unauthorized !"

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    if-eqz p1, :cond_0

    invoke-interface {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "cannot concat sections while readying !!!"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    if-eqz p1, :cond_2

    invoke-interface {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_2
    return-void

    :cond_3
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_4

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->q:Z

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->s:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "concatSections -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .locals 0

    iput-boolean p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->C:Z

    invoke-virtual {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "destroy + clearSections: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Z)Z

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "destroy -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/content/Context;Lcom/qiniu/droid/shortvideo/u/b;)Z
    .locals 3

    if-nez p2, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortAudioRecorderCore"

    const-string v0, "Error on recoverFromDraft, null draft"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->e()Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->d()Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/u/b;->a()Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {p0, p1, v1, v0, v2}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->k()Lcom/qiniu/pili/droid/shortvideo/core/i;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(J)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/pili/droid/shortvideo/core/i$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/droid/shortvideo/u/b;)Z

    move-result p1

    return p1
.end method

.method protected a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z
    .locals 1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    :cond_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public declared-synchronized a(Ljava/lang/String;)Z
    .locals 7

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string v2, "beginSection +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->c:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->IsRecordSpeedVariable()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->u:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v3

    long-to-double v3, v3

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    double-to-long v3, v3

    :try_start_2
    invoke-virtual {v0, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setMaxRecordDuration(J)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->u:Z

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->r:Z

    if-nez v0, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v2, "player is not prepared!"

    invoke-virtual {p1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v1

    :cond_2
    :try_start_3
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-ltz v0, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v2, "reached the max record duration"

    invoke-virtual {p1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v1

    :cond_4
    :try_start_4
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->E:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->v:Lcom/qiniu/pili/droid/shortvideo/core/a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/j$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/j$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Lcom/qiniu/pili/droid/shortvideo/core/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->B:Z

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    :cond_5
    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->x:Ljava/util/Stack;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->R:Ljava/util/Stack;

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->S:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v1, "beginSection -"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return v2

    :cond_7
    :goto_0
    :try_start_5
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string/jumbo v2, "section begin ongoing !!!"

    invoke-virtual {p1, v0, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->m()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string v2, "formats are set, begin section now."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->E:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Ljava/lang/String;)Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->g:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onRecordStarted()V

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->t()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->w()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->v:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mute: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->D:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/b/a;->a(Z)V

    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .locals 8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->j:Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget-object v7, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLCameraSetting;Lcom/qiniu/pili/droid/shortvideo/PLMicrophoneSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLFaceBeautySetting;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;)Z

    move-result p1

    return p1
.end method

.method public c()Lorg/json/JSONObject;
    .locals 6

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x1

    cmpl-double v5, v0, v2

    if-nez v5, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->D:Z

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "operation_record_microphone_capture"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operation_record_section"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "operation_record_speed"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_record_mute"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "data_type"

    :try_start_1
    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->t:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->l()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortAudioRecorderCore"

    const-string v1, "cannot add audio file when recording!"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->v()V

    return-void

    :cond_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Z)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->z:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->A:Landroid/content/res/AssetFileDescriptor;

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/Object;)V

    return-void
.end method

.method protected declared-synchronized d()V
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->o()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string/jumbo v2, "sources are set, we are ready now."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onReady()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public e()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancelConcat +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cancelConcat -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public f()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "deleteAllSections +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Z)Z

    move-result v0

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/util/Stack;->empty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->v()V

    :cond_1
    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_2

    invoke-direct {p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Z)V

    :cond_2
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "deleteAllSections -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_3
    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "cannot delete sections while working !!!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public g()Z
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "deleteLastSection +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/i;->c()Z

    move-result v0

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->y:Ljava/util/Stack;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/util/Stack;->empty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->v()V

    :cond_1
    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_2

    invoke-direct {p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->c(Z)V

    :cond_2
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "deleteLastSection -"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_3
    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "cannot delete while working !!!"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public declared-synchronized h()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string v2, "endSection +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortAudioRecorderCore"

    const-string v2, "not started !!!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :cond_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->t()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->U:Z

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->s()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    :cond_2
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1

    :cond_3
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->x()V

    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ShortAudioRecorderCore"

    const-string v3, "endSection -"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return v1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected declared-synchronized i()V
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->c:Z

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->n()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ShortAudioRecorderCore"

    const-string v3, "formats are unset, end section now."

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->d()Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->f:Z

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onRecordStopped()V

    :cond_0
    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->q:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->q:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->n:Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->s:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/i;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->v:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public j()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method protected k()Lcom/qiniu/pili/droid/shortvideo/core/i;
    .locals 4

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->k:Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/i;-><init>(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    return-object v0
.end method

.method protected l()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->d:Z

    return v0
.end method

.method protected m()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    return v0
.end method

.method protected n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected o()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->b:Z

    return v0
.end method

.method public onAudioFrameAvailable([BJ)V
    .locals 10

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->b:Z

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->b:Z

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->d()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->o:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;->onAudioFrameAvailable([BJ)V

    :cond_1
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->l()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v4

    long-to-float v0, v4

    const v4, 0x3f828f5c    # 1.02f

    mul-float v0, v0, v4

    float-to-double v5, v0

    cmpl-double v0, v2, v5

    if-ltz v0, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortAudioRecorderCore"

    const-string p3, "reached the max record duration"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->p()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->t()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(J)V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_3
    invoke-direct {p0, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(J)V

    :goto_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mVideoTailMs: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, "; END: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v5

    long-to-float v3, v5

    mul-float v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ShortAudioRecorderCore"

    invoke-virtual {v0, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->H:J

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v4, :cond_4

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-wide v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    long-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v5, v2, v5

    double-to-long v5, v5

    double-to-long v7, v2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    add-int/lit8 v9, v0, 0x1

    invoke-interface/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onSectionRecording(JJI)V

    :cond_4
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->t()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->v:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const-wide/16 v2, 0x3e8

    div-long/2addr p2, v2

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Ljava/nio/ByteBuffer;IJ)V

    goto :goto_1

    :cond_5
    iget-boolean p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    if-nez p2, :cond_6

    array-length p1, p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->m:Lcom/qiniu/pili/droid/shortvideo/encode/a;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    const-wide/16 v0, 0x0

    invoke-virtual {p2, p1, p3, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Ljava/nio/ByteBuffer;IJ)Z

    :cond_6
    :goto_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->t()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->s()Z

    move-result p2

    if-nez p2, :cond_7

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->P:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    :cond_7
    monitor-exit p1

    goto :goto_2

    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p2

    :cond_8
    :goto_2
    return-void
.end method

.method public onAudioRecordFailed(I)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->o:Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioFrameListener;->onAudioRecordFailed(I)V

    :cond_0
    return-void
.end method

.method public onSectionDecreased(JJI)V
    .locals 10

    if-nez p5, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->IsRecordSpeedVariable()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->u:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->i:Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->getMaxRecordDuration()J

    move-result-wide v1

    long-to-double v1, v1

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;->setMaxRecordDuration(J)Lcom/qiniu/pili/droid/shortvideo/PLRecordSetting;

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-le v0, p5, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->J:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->J:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    :goto_1
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const-wide/16 v2, 0x0

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    :goto_2
    move-wide v7, v2

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Section decreased speed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, "; Section count"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "RecDurationStackSz: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "; Total duration: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, "; Section duration: "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, "; Recording duration: "

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "ShortAudioRecorderCore"

    invoke-virtual {v2, p4, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v4, :cond_4

    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, v0

    double-to-long v5, p1

    move v9, p5

    invoke-interface/range {v4 .. v9}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onSectionDecreased(JJI)V

    :cond_4
    return-void
.end method

.method public onSectionIncreased(JJI)V
    .locals 17

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    sub-long v5, v3, v1

    long-to-double v5, v5

    long-to-double v7, v1

    iget-wide v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v7, v9

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v11

    double-to-long v14, v5

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->J:Ljava/util/Stack;

    new-instance v6, Ljava/lang/Double;

    invoke-direct {v6, v9, v10}, Ljava/lang/Double;-><init>(D)V

    invoke-virtual {v5, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->K:Ljava/util/Stack;

    new-instance v6, Ljava/lang/Long;

    invoke-direct {v6, v14, v15}, Ljava/lang/Long;-><init>(J)V

    invoke-virtual {v5, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    add-long/2addr v5, v1

    iput-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->G:J

    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "Section increased speed: "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v9, "; Section count"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p5

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "; Total duration: "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "; Section duration: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "; Recording duration: "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v5, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v11, :cond_0

    iget-wide v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/j;->t:D

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v1

    double-to-long v12, v7

    move/from16 v16, p5

    invoke-interface/range {v11 .. v16}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onSectionIncreased(JJI)V

    :cond_0
    return-void
.end method

.method public p()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->F:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onRecordCompleted()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->B:Z

    :cond_1
    return-void
.end method

.method public q()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pause +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->h()Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->b:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->e:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/b/a;->b()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pause -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public r()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resume +"

    const-string v2, "ShortAudioRecorderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->o()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "sources already ready !!!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "source readying !!!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->a:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->l:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/b/a;->a()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j;->p:Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;

    if-eqz v0, :cond_2

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLRecordStateListener;->onError(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->g:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resume -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

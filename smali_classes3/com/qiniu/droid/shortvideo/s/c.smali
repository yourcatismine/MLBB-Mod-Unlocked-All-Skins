.class public Lcom/qiniu/droid/shortvideo/s/c;
.super Ljava/lang/Object;
.source "MultiVideoMixer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/s/c$e;
    }
.end annotation


# static fields
.field public static D:Ljava/lang/String; = "MultiVideoMixer"


# instance fields
.field private A:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private B:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private final C:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/droid/shortvideo/s/e;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/qiniu/droid/shortvideo/n/g;

.field private e:Lcom/qiniu/droid/shortvideo/p/g;

.field private f:Lcom/qiniu/droid/shortvideo/n/d;

.field private volatile g:Landroid/view/Surface;

.field private h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private j:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private k:Ljava/lang/String;

.field private l:Landroid/media/MediaFormat;

.field private m:Landroid/media/MediaFormat;

.field private n:J

.field private volatile o:J

.field private p:I

.field private q:Ljava/util/concurrent/CountDownLatch;

.field private volatile r:Z

.field private volatile s:Z

.field private volatile t:Z

.field private volatile u:I

.field private v:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation
.end field

.field private w:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

.field private x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private y:I

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->u:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->y:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->z:I

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/c$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/c$b;-><init>(Lcom/qiniu/droid/shortvideo/s/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->A:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/c$c;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/c$c;-><init>(Lcom/qiniu/droid/shortvideo/s/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->B:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/c$d;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/c$d;-><init>(Lcom/qiniu/droid/shortvideo/s/c;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->C:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/c;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->m:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/c;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->g:Landroid/view/Surface;

    return-object p1
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 5

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;-><init>(Ljava/lang/String;Z)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->isLooping()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setLooping(Z)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getStartTimeMs()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setOffsetInVideo(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVolume()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setVolume(F)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->isLooping()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->n:J

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setDurationInVideo(J)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    :cond_1
    return-object v0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/encode/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    return-object p0
.end method

.method private a(I)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exceptionalStop + "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/c;->a()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->k()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exceptionalStop - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/c;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/c;->a(I)V

    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "dest video path is wrong!"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "failed to mkdir: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    if-nez p4, :cond_0

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/c;->C:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0xa

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_6

    if-eqz p2, :cond_6

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lcom/qiniu/droid/shortvideo/s/c;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mix: destVideoPath is wrong!"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v0

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    if-nez p3, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mix failed, item is null !"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v0

    :cond_4
    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mix failed, the dest video path must be different with src videos !"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v0

    :cond_5
    return v3

    :cond_6
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mix: invalid params !"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/c;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->n:J

    return-wide v0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/c;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->l:Landroid/media/MediaFormat;

    return-object p1
.end method

.method private b()V
    .locals 5

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/d;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->f:Lcom/qiniu/droid/shortvideo/n/d;

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->f:Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->g:Landroid/view/Surface;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->d:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/u/d;->a(II)Lcom/qiniu/droid/shortvideo/p/g;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->e:Lcom/qiniu/droid/shortvideo/p/g;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v1

    const/16 v3, 0x1908

    invoke-static {v2, v0, v1, v3}, Lcom/qiniu/droid/shortvideo/u/d;->a(Ljava/nio/ByteBuffer;III)I

    move-result v0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method private c()Z
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->u:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private d()V
    .locals 10

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v2, v0

    :goto_0
    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/c;->n:J

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    const/4 v8, 0x1

    cmp-long v9, v0, v4

    if-gtz v9, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->s:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qiniu/droid/shortvideo/s/e;

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/s/e;->b()Lcom/qiniu/droid/shortvideo/q/b$c;

    move-result-object v5

    check-cast v5, Lcom/qiniu/droid/shortvideo/s/c$e;

    :goto_2
    invoke-virtual {v5}, Lcom/qiniu/droid/shortvideo/s/c$e;->a()Z

    move-result v9

    if-nez v9, :cond_0

    invoke-virtual {v5}, Lcom/qiniu/droid/shortvideo/s/c$e;->b()Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_2

    :cond_0
    const/4 v5, 0x0

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    invoke-virtual {v4, v1, v8}, Lcom/qiniu/droid/shortvideo/s/e;->a(IZ)I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    iget v9, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    invoke-virtual {v4, v9, v5}, Lcom/qiniu/droid/shortvideo/s/e;->a(IZ)I

    move-result v4

    iput v4, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->e:Lcom/qiniu/droid/shortvideo/p/g;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->p:I

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->d:Lcom/qiniu/droid/shortvideo/n/g;

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    mul-long v4, v4, v6

    invoke-virtual {v0, v4, v5}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->d:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    mul-long v4, v4, v6

    invoke-virtual {v0, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mixVideoFrame, mix timestamp is : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    goto/16 :goto_0

    :cond_3
    iput-boolean v8, p0, Lcom/qiniu/droid/shortvideo/s/c;->r:Z

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/s/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->e()V

    return-void
.end method

.method private e()V
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->w:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->n:J

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->w:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->v:Ljava/util/List;

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/c$a;

    invoke-direct {v2, p0}, Lcom/qiniu/droid/shortvideo/s/c$a;-><init>(Lcom/qiniu/droid/shortvideo/s/c;)V

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V

    return-void
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/s/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->k()V

    return-void
.end method

.method private f()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->d:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->e:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->f:Lcom/qiniu/droid/shortvideo/n/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/s/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->i()V

    return-void
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/c;->j:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method private g()V
    .locals 6

    new-instance v0, Landroid/media/MediaFormat;

    invoke-direct {v0}, Landroid/media/MediaFormat;-><init>()V

    const-string/jumbo v1, "sample-rate"

    const v2, 0xac44

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const/4 v3, 0x1

    const-string v4, "channel-count"

    invoke-virtual {v0, v4, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    const-string v4, "bitrate"

    invoke-virtual {v0, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0, v3}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->A:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    return-void
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/s/c;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    return-wide v0
.end method

.method private h()V
    .locals 7

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->b:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->q:Ljava/util/concurrent/CountDownLatch;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/e;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v4

    invoke-direct {v2, v1, v3, v4}, Lcom/qiniu/droid/shortvideo/s/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;II)V

    new-instance v3, Lcom/qiniu/droid/shortvideo/s/c$e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getVideoPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;->getStartTimeMs()I

    move-result v1

    int-to-long v5, v1

    invoke-direct {v3, p0, v4, v5, v6}, Lcom/qiniu/droid/shortvideo/s/c$e;-><init>(Lcom/qiniu/droid/shortvideo/s/c;Ljava/lang/String;J)V

    invoke-virtual {v2, v3}, Lcom/qiniu/droid/shortvideo/s/e;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/s/e;->d()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/s/c;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/c;->q:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method private declared-synchronized i()V
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v2, "startMuxer +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->y:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->y:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "not ready to start muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_0
    :try_start_3
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->j:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->k:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/c;->m:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->l:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v2, "start muxer failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/c;->a()V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v2, "start muxer success!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :goto_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v2, "startMuxer -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private j()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/droid/shortvideo/s/e;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/e;->e()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/s/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/c;->r:Z

    return p0
.end method

.method private declared-synchronized k()V
    .locals 6

    const-string/jumbo v0, "stop muxer "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v3, "stopMuxer +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->z:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->z:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v3, :cond_0

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "not ready to stop muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->j:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v4, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    if-eqz v2, :cond_2

    const-string/jumbo v5, "success"

    goto :goto_1

    :cond_2
    const-string v5, "fail"

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->j:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->x:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->b:Ljava/util/LinkedList;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->b:Ljava/util/LinkedList;

    :cond_3
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->v:Ljava/util/List;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->v:Ljava/util/List;

    :cond_4
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->c:Ljava/util/LinkedList;

    :cond_5
    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->m:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->l:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->g:Landroid/view/Surface;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->d:Lcom/qiniu/droid/shortvideo/n/g;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->e:Lcom/qiniu/droid/shortvideo/p/g;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->f:Lcom/qiniu/droid/shortvideo/n/d;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->o:J

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->t:Z

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->r:Z

    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->z:I

    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->y:I

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->s:Z

    if-eqz v0, :cond_7

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/c;->s:Z

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->k:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->c()Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->u:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->u:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    goto :goto_2

    :cond_7
    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->k:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/c;->k:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string/jumbo v2, "stopMuxer -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private l()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->q:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->t:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "cancel mix"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->s:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->w:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a()V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "cancel mix failed"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized a(Ljava/util/List;Ljava/lang/String;JLcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;",
            ">;",
            "Ljava/lang/String;",
            "J",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object v1, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string v2, "mixItems +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p5, p6}, Lcom/qiniu/droid/shortvideo/s/c;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    if-nez p6, :cond_1

    :try_start_1
    iget-object p6, p0, Lcom/qiniu/droid/shortvideo/s/c;->C:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_1
    iput-object p6, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-boolean p6, p0, Lcom/qiniu/droid/shortvideo/s/c;->t:Z

    const/4 v0, 0x1

    if-eqz p6, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mix already started +"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    :cond_2
    :try_start_2
    iput-object p5, p0, Lcom/qiniu/droid/shortvideo/s/c;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    new-instance p6, Ljava/util/LinkedList;

    invoke-direct {p6, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object p6, p0, Lcom/qiniu/droid/shortvideo/s/c;->b:Ljava/util/LinkedList;

    new-instance p6, Ljava/util/LinkedList;

    invoke-direct {p6}, Ljava/util/LinkedList;-><init>()V

    iput-object p6, p0, Lcom/qiniu/droid/shortvideo/s/c;->v:Ljava/util/List;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/c;->k:Ljava/lang/String;

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/c;->n:J

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;

    invoke-direct {p0, p2}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoMixItem;)Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/c;->v:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {p1, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/c;->B:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c;->h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->t:Z

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    const-string p3, "mixItems +"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public run()V
    .locals 1

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->g()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->b()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->h()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->l()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->d()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->j()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/c;->f()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c;->h:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    return-void
.end method

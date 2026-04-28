.class public Lcom/qiniu/droid/shortvideo/s/b;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/s/b$g;,
        Lcom/qiniu/droid/shortvideo/s/b$h;
    }
.end annotation


# static fields
.field private static final M:Z


# instance fields
.field private A:J

.field private B:J

.field private C:J

.field private D:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

.field private E:Ljava/nio/ByteBuffer;

.field private F:J

.field private G:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;"
        }
    .end annotation
.end field

.field private H:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;"
        }
    .end annotation
.end field

.field private final I:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private J:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private K:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private L:Lcom/qiniu/droid/shortvideo/o/a$b;

.field private a:Z

.field private final b:Ljava/lang/Object;

.field private c:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/lang/String;

.field private f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private j:Lcom/qiniu/droid/shortvideo/o/a;

.field private k:Lcom/qiniu/droid/shortvideo/q/b;

.field private l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private m:Lcom/qiniu/droid/shortvideo/q/b;

.field private n:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private o:I

.field private p:I

.field private q:Landroid/media/MediaFormat;

.field private r:Landroid/media/MediaFormat;

.field private volatile s:Landroid/view/Surface;

.field private t:I

.field private u:I

.field private v:J

.field private w:I

.field private volatile x:Z

.field private volatile y:Z

.field private volatile z:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/i;->d()Lcom/qiniu/droid/shortvideo/u/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/i;->a()Z

    move-result v0

    sput-boolean v0, Lcom/qiniu/droid/shortvideo/s/b;->M:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->a:Z

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->b:Ljava/lang/Object;

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->o:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->p:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->z:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->F:J

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$c;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/b$c;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->I:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$d;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/b$d;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->J:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$e;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/b$e;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->K:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$f;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/b$f;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->L:Lcom/qiniu/droid/shortvideo/o/a$b;

    return-void
.end method

.method static synthetic A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->d:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->F:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->q:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->s:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->D:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->D:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->E:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method private a(I)V
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exceptionalStop + "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->z:I

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/b;->a()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/b;->e()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "exceptionalStop - "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/util/LinkedList;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/LinkedList;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/b;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->a:Z

    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "MultiVideoComposer"

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "dest video path is wrong!"

    invoke-virtual {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "failed to mkdir: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private a(Ljava/util/LinkedList;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->isValidRange()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    if-nez p4, :cond_0

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/b;->I:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_0
    const/16 v0, 0xa

    const-string v1, "MultiVideoComposer"

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    if-eqz p2, :cond_6

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: destVideoPath is wrong!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/4 v3, 0x1

    if-ne p3, v3, :cond_3

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p3, "compose: only one src videos, ignore !"

    invoke-virtual {p2, v1, p3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {p4, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    return v2

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose failed, the dest video path must be different with src videos !"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v2

    :cond_5
    return v3

    :cond_6
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: invalid params !"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v2
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/b;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    return-wide p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/b;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->r:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->c:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->c(Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 9

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "compose audio + "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, p1, v1, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->b()Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$g;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/qiniu/droid/shortvideo/s/b$g;-><init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/s/b$a;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$a;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/b$a;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->H:Ljava/util/LinkedList;

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/LinkedList;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->H:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v7

    mul-long v7, v7, v5

    invoke-virtual {v0, v3, v4, v7, v8}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/b$b;

    invoke-direct {v1, p0, v0}, Lcom/qiniu/droid/shortvideo/s/b$b;-><init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/u/f;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "compose audio -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b()Z
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->z:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/b;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->B:J

    return-wide p1
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->b:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->a:Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->b:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/b;->e()V

    return-void
.end method

.method private c(Ljava/lang/String;)V
    .locals 13

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "compose video + "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, p1, v1, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->h()Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->i()Landroid/media/MediaFormat;

    move-result-object v4

    invoke-direct {p1, v1, v4}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->k:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->i()Landroid/media/MediaFormat;

    move-result-object p1

    const-string/jumbo v1, "rotation-degrees"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    :goto_0
    move v8, p1

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    const-string/jumbo v1, "rotation"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->m()I

    move-result p1

    const/4 v8, 0x0

    :goto_1
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->n()Ljava/util/List;

    move-result-object v1

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    invoke-direct {p0, v4}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/LinkedList;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_3

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v7, v9, v4

    if-ltz v7, :cond_2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    sub-long/2addr v9, v4

    iget-wide v11, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    move-object v11, v6

    goto :goto_4

    :cond_4
    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    const-wide/16 v6, 0x0

    cmp-long v9, v4, v6

    if-lez v9, :cond_6

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_5

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-wide v9, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    add-long/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    move-object v11, v4

    goto :goto_4

    :cond_6
    move-object v11, v1

    :goto_4
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    if-nez v1, :cond_9

    new-instance v1, Lcom/qiniu/droid/shortvideo/o/a;

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/s/b;->s:Landroid/view/Surface;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->o()I

    move-result v6

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->k()I

    move-result v7

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v9

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v10

    move-object v4, v1

    invoke-direct/range {v4 .. v11}, Lcom/qiniu/droid/shortvideo/o/a;-><init>(Landroid/view/Surface;IIIIILjava/util/List;)V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->L:Lcom/qiniu/droid/shortvideo/o/a$b;

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/droid/shortvideo/o/a$b;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p1, v0, :cond_7

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    goto :goto_5

    :cond_7
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    :goto_5
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result p1

    if-lez p1, :cond_8

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->b(I)V

    :cond_8
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/a;->a()V

    goto :goto_6

    :cond_9
    invoke-virtual {v1, p1}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->o()I

    move-result v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->k()I

    move-result v0

    invoke-virtual {p1, v1, v0, v8, v11}, Lcom/qiniu/droid/shortvideo/o/a;->a(IIILjava/util/List;)V

    :goto_6
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "compose video -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized d()V
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string/jumbo v2, "startMuxer +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->o:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->o:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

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

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->n:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->e:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/b;->q:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->r:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string/jumbo v2, "start muxer failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/b;->a()V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string/jumbo v2, "start muxer success!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :goto_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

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

.method static synthetic d(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/b;->d()V

    return-void
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->n:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method private declared-synchronized e()V
    .locals 6

    const-string/jumbo v0, "stop muxer "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiVideoComposer"

    const-string/jumbo v3, "stopMuxer +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->p:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->p:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v3, :cond_0

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string v2, "not ready to stop muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->n:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v4, "MultiVideoComposer"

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

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->n:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->c:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->d:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->H:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->q:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->r:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->k:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->s:Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/o/a;->b()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    :cond_3
    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->D:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->E:Ljava/nio/ByteBuffer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->F:J

    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->o:I

    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->p:I

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->B:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->y:Z

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->x:Z

    if-eqz v0, :cond_5

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->x:Z

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->e:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/b;->b()Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->z:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->z:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    goto :goto_2

    :cond_5
    if-eqz v2, :cond_6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->e:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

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

.method static synthetic f(Lcom/qiniu/droid/shortvideo/s/b;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    return-wide v0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/s/b;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->F:J

    return-wide v0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->k:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic k(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/b;->c()V

    return-void
.end method

.method static synthetic l(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    return-object p0
.end method

.method static synthetic m(Lcom/qiniu/droid/shortvideo/s/b;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->A:J

    return-wide v0
.end method

.method static synthetic n(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method static synthetic o(Lcom/qiniu/droid/shortvideo/s/b;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->t:I

    return p0
.end method

.method static synthetic p(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->b:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic q(Lcom/qiniu/droid/shortvideo/s/b;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->a:Z

    return p0
.end method

.method static synthetic r(Lcom/qiniu/droid/shortvideo/s/b;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->x:Z

    return p0
.end method

.method static synthetic s(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/o/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->j:Lcom/qiniu/droid/shortvideo/o/a;

    return-object p0
.end method

.method static synthetic t(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->E:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic u(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->m:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method static synthetic v(Lcom/qiniu/droid/shortvideo/s/b;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->u:I

    return p0
.end method

.method static synthetic w(Lcom/qiniu/droid/shortvideo/s/b;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->w:I

    return p0
.end method

.method static synthetic x(Lcom/qiniu/droid/shortvideo/s/b;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->B:J

    return-wide v0
.end method

.method static synthetic y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    return-object p0
.end method

.method static synthetic z(Lcom/qiniu/droid/shortvideo/s/b;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->v:J

    return-wide v0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->y:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->x:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string v2, "cancel compose"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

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

.method public declared-synchronized a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiVideoComposer"

    const-string v2, "compose +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->y:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "MultiVideoComposer"

    const-string p3, "compose already started"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    invoke-direct {p0, p1, p2, p4, p5}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return v1

    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-wide v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->isValidRange()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getRangeTime()J

    move-result-wide v5

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getVideoPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v5

    :goto_1
    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    goto :goto_0

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-wide v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    goto :goto_2

    :cond_4
    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    iput-wide v2, p0, Lcom/qiniu/droid/shortvideo/s/b;->C:J

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->c:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->d:Ljava/util/LinkedList;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b;->e:Ljava/lang/String;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/s/b;->h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-nez p5, :cond_5

    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/s/b;->I:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_5
    iput-object p5, p0, Lcom/qiniu/droid/shortvideo/s/b;->f:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iput-object p4, p0, Lcom/qiniu/droid/shortvideo/s/b;->g:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const/4 p2, 0x0

    :goto_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/4 p5, 0x1

    if-ge p2, p3, :cond_7

    new-instance p3, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p3, v0, v1, p5}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/u/f;->d()I

    move-result v1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/b;->t:I

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/u/f;->a()I

    move-result p3

    iput p3, p0, Lcom/qiniu/droid/shortvideo/s/b;->u:I

    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "found output audio format: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " in file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MultiVideoComposer"

    invoke-virtual {p3, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    :goto_4
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {p1, p4}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b;->J:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    if-eqz v0, :cond_8

    sget-boolean p1, Lcom/qiniu/droid/shortvideo/s/b;->M:Z

    if-eqz p1, :cond_8

    iget p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->u:I

    mul-int/lit16 p1, p1, 0x800

    iput p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->w:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 p1, 0x400

    int-to-double p1, p1

    const-wide p3, 0x412e848000000000L    # 1000000.0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, p3

    :try_start_3
    iget p3, p0, Lcom/qiniu/droid/shortvideo/s/b;->t:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    int-to-double p3, p3

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, p3

    double-to-long p1, p1

    :try_start_4
    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->v:J

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "output audio frame size in bytes: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/qiniu/droid/shortvideo/s/b;->w:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " interval in Us: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/b;->v:J

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "MultiVideoComposer"

    invoke-virtual {p1, p3, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    iget p2, p0, Lcom/qiniu/droid/shortvideo/s/b;->u:I

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    iget p2, p0, Lcom/qiniu/droid/shortvideo/s/b;->t:I

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->K:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b;->l:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    :cond_8
    iput-boolean p5, p0, Lcom/qiniu/droid/shortvideo/s/b;->y:Z

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "MultiVideoComposer"

    const-string p3, "compose -"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return p5

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_6

    :goto_5
    throw p1

    :goto_6
    goto :goto_5
.end method

.method public declared-synchronized b(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->G:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b;->H:Ljava/util/LinkedList;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getVideoPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

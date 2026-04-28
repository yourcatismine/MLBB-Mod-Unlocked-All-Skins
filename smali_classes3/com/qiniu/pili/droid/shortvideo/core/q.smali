.class public Lcom/qiniu/pili/droid/shortvideo/core/q;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/q$l;,
        Lcom/qiniu/pili/droid/shortvideo/core/q$m;,
        Lcom/qiniu/pili/droid/shortvideo/core/q$n;
    }
.end annotation


# instance fields
.field private volatile A:Z

.field private A0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private B:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private B0:Lcom/qiniu/droid/shortvideo/o/a$b;

.field private C:I

.field private C0:Lcom/qiniu/droid/shortvideo/q/b$c;

.field private D:I

.field private D0:Lcom/qiniu/droid/shortvideo/q/b$a;

.field private E:I

.field private E0:Lcom/qiniu/droid/shortvideo/q/b$e;

.field private F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private final F0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private G:Lcom/qiniu/droid/shortvideo/o/a;

.field private volatile H:Z

.field private I:I

.field private J:I

.field private K:I

.field private L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

.field private M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private N:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private volatile O:Z

.field private volatile P:Z

.field private volatile Q:I

.field private R:J

.field private S:J

.field private T:J

.field private volatile U:Z

.field private V:I

.field private W:I

.field private X:I

.field private Y:I

.field private Z:I

.field private a:Landroid/content/Context;

.field private a0:D

.field private b:Ljava/lang/String;

.field private b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

.field private c:Ljava/lang/String;

.field private c0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;",
            ">;"
        }
    .end annotation
.end field

.field private d:Z

.field private volatile d0:I

.field private e:Z

.field private e0:Z

.field private f:Z

.field private f0:I

.field private final g:Ljava/lang/Object;

.field private g0:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

.field private final h:Ljava/lang/Object;

.field private h0:Ljava/nio/ByteBuffer;

.field private i:Ljava/lang/Object;

.field private i0:I

.field private j:Landroid/media/MediaExtractor;

.field private j0:Z

.field private k:Landroid/media/MediaExtractor;

.field private k0:Ljava/lang/Object;

.field private l:Landroid/media/MediaExtractor;

.field private l0:Z

.field private m:Landroid/media/MediaFormat;

.field private m0:Ljava/lang/Object;

.field private n:Landroid/media/MediaFormat;

.field private n0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation
.end field

.field private o:Landroid/media/MediaFormat;

.field private o0:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

.field private p:Landroid/media/MediaFormat;

.field private volatile p0:J

.field private q:Ljava/lang/Object;

.field private volatile q0:J

.field private r:Lcom/qiniu/droid/shortvideo/q/b;

.field private r0:I

.field private s:Lcom/qiniu/droid/shortvideo/q/b;

.field private s0:I

.field private t:Lcom/qiniu/droid/shortvideo/q/b;

.field private t0:I

.field private u:Ljava/lang/Thread;

.field private u0:I

.field private v:Landroid/media/MediaFormat;

.field private v0:Lcom/qiniu/droid/shortvideo/p/d;

.field private w:Landroid/media/MediaFormat;

.field private w0:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private x0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

.field private y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private y0:Lorg/json/JSONObject;

.field private z:Ljava/lang/Object;

.field private z0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->d:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f:Z

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->g:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->h:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->q:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z:Ljava/lang/Object;

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q:I

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k0:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m0:Ljava/lang/Object;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$g;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$h;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$h;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->A0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$i;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$i;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B0:Lcom/qiniu/droid/shortvideo/o/a$b;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$j;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$j;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C0:Lcom/qiniu/droid/shortvideo/q/b$c;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$k;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D0:Lcom/qiniu/droid/shortvideo/q/b$a;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->E0:Lcom/qiniu/droid/shortvideo/q/b$e;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$b;

    invoke-direct {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;->transcode_init:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a:Landroid/content/Context;

    invoke-static {p1, p3}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->R:J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v3, 0x3e8

    mul-long v0, v0, v3

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->S:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v0

    mul-int p1, p1, v0

    mul-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f0:I

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "transcode from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "init -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic A(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f()Z

    move-result p0

    return p0
.end method

.method static synthetic B(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r0:I

    return p0
.end method

.method static synthetic C(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s0:I

    return p0
.end method

.method static synthetic D(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->V:I

    return p0
.end method

.method static synthetic E(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->W:I

    return p0
.end method

.method static synthetic F(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a$b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B0:Lcom/qiniu/droid/shortvideo/o/a$b;

    return-object p0
.end method

.method static synthetic G(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c()Z

    move-result p0

    return p0
.end method

.method static synthetic H(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->X:I

    return p0
.end method

.method static synthetic I(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i()V

    return-void
.end method

.method static synthetic J(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h()V

    return-void
.end method

.method static synthetic K(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->K:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->K:I

    return v0
.end method

.method static synthetic L(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method static synthetic M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic N(Lcom/qiniu/pili/droid/shortvideo/core/q;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    return-wide v0
.end method

.method static synthetic O(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method static synthetic P(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m()V

    return-void
.end method

.method static synthetic Q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    return-object p0
.end method

.method static synthetic S(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g()Z

    move-result p0

    return p0
.end method

.method static synthetic T(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method static synthetic U(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C0:Lcom/qiniu/droid/shortvideo/q/b$c;

    return-object p0
.end method

.method static synthetic V(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D0:Lcom/qiniu/droid/shortvideo/q/b$a;

    return-object p0
.end method

.method static synthetic W(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b$e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->E0:Lcom/qiniu/droid/shortvideo/q/b$e;

    return-object p0
.end method

.method static synthetic X(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->N:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    return-object p0
.end method

.method static synthetic Y(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->v0:Lcom/qiniu/droid/shortvideo/p/d;

    return-object p0
.end method

.method static synthetic Z(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->h:Ljava/lang/Object;

    return-object p0
.end method

.method private a(Landroid/media/MediaFormat;)I
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "mime"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "audio/mp4a-latm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "channel-count"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    mul-int/lit16 p1, p1, 0x400

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(I)I

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;II)I
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Ljava/nio/ByteBuffer;II)I

    move-result p0

    return p0
.end method

.method private a(Ljava/nio/ByteBuffer;II)I
    .locals 1

    const/4 v0, -0x1

    if-eq p3, v0, :cond_0

    if-ge p2, p3, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-lt v0, p3, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return p3

    :cond_0
    return p2
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p0:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j:Landroid/media/MediaExtractor;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaExtractor;)Landroid/media/MediaExtractor;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l:Landroid/media/MediaExtractor;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/o/a;)Lcom/qiniu/droid/shortvideo/o/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->G:Lcom/qiniu/droid/shortvideo/o/a;

    return-object p1
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;II)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 3

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getResourceId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_0
    new-instance v1, Lcom/qiniu/droid/shortvideo/p/d;

    invoke-direct {v1, v0}, Lcom/qiniu/droid/shortvideo/p/d;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getAlpha()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/qiniu/droid/shortvideo/p/d;->b(F)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getY()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/qiniu/droid/shortvideo/p/d;->b(FF)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getWidth()F

    move-result v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;->getHeight()F

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/qiniu/droid/shortvideo/p/d;->c(FF)V

    :cond_1
    invoke-virtual {v1, p2, p3}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/d;->p()Z

    return-object v1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/p/d;)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->v0:Lcom/qiniu/droid/shortvideo/p/d;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;II)Lcom/qiniu/droid/shortvideo/p/d;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;II)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/q/b;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/a;)Lcom/qiniu/pili/droid/shortvideo/core/a;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/encode/e;)Lcom/qiniu/pili/droid/shortvideo/encode/e;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->g0:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->u:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->h0:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/util/List;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private a(III)V
    .locals 9

    const-string v0, "durationUs"

    const-string v1, "bitrate"

    const-string v2, " X "

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    if-nez v3, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v4, "transcode_time"

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    const-string/jumbo v5, "width"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    const-string v5, "height"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string v5, "original_video_size"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {v3, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {v3, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v4

    :goto_0
    if-nez v1, :cond_2

    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v3, 0x14

    invoke-virtual {v1, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v8, v3

    move-object v3, v1

    move-object v1, v8

    goto :goto_1

    :cond_2
    move-object v3, v4

    :goto_1
    const-string v5, "null"

    if-nez v1, :cond_3

    move-object v1, v5

    :cond_3
    :try_start_2
    iget-object v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string v7, "original_bitrate"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v6, 0x3e8

    div-long/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    :cond_4
    if-nez v4, :cond_6

    if-nez v3, :cond_5

    new-instance v3, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v3}, Landroid/media/MediaMetadataRetriever;-><init>()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    :cond_5
    const/16 v0, 0x9

    invoke-virtual {v3, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    :cond_6
    if-nez v4, :cond_7

    goto :goto_2

    :cond_7
    move-object v5, v4

    :goto_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string v1, "duration"

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string v0, "dst_video_size"

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string p2, "dst_bitrate"

    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ""

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return-void
.end method

.method private a(IZ)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exceptionalStop + "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q:I

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->j()V

    :cond_0
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exceptionalStop - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(J)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;

    invoke-virtual {v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->isIncludeTimeUs(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->getSpeed()D

    move-result-wide p1

    goto :goto_0

    :cond_1
    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a()D

    move-result-wide v0

    cmpl-double v2, v0, p1

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/a;->b()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(D)V

    :cond_2
    return-void
.end method

.method private a(Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;)V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;->c()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    move-result-object v4

    invoke-virtual {v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;->a()J

    move-result-wide v4

    mul-long v4, v4, v2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l:Landroid/media/MediaExtractor;

    invoke-direct {v2, v3, p1}, Lcom/qiniu/droid/shortvideo/q/a;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l:Landroid/media/MediaExtractor;

    invoke-direct {v2, v3, p1}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    :goto_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v2, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/core/q$f;

    invoke-direct {v2, p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q$f;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)V

    invoke-virtual {p2, v2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->f()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->d(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {p1, v0, v1, v4, v5}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    return-void
.end method

.method private a(Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;Landroid/media/MediaFormat;)V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/q/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k:Landroid/media/MediaExtractor;

    invoke-direct {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/q/a;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/qiniu/droid/shortvideo/q/b;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k:Landroid/media/MediaExtractor;

    invoke-direct {v0, v1, p1}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0, p2}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q$e;

    invoke-direct {v0, p0, p1, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)V

    invoke-virtual {p2, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$d;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    iget-wide p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->R:J

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->S:J

    invoke-virtual {p1, p2, p3, v0, v1}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;III)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(III)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IZ)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Landroid/media/MediaFormat;Lcom/qiniu/droid/shortvideo/q/b$c;Landroid/media/MediaFormat;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->A:Z

    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/c;->b:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static synthetic a0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e:Z

    return p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0:I

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0:J

    return-wide p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaExtractor;)Landroid/media/MediaExtractor;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k:Landroid/media/MediaExtractor;

    return-object p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    return-object p0
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    return-object p1
.end method

.method private b(III)V
    .locals 4

    invoke-direct {p0, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(III)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const-string v1, "ShortVideoTranscoderCore"

    if-nez v0, :cond_4

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0, p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    const-string v0, "frame-rate"

    invoke-virtual {p3, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {p3, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->E:I

    if-lez v0, :cond_0

    if-le p3, v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    if-eqz v2, :cond_1

    move p3, v0

    :cond_1
    invoke-virtual {v3, p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingFps(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    :cond_2
    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "config video encoder: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " fps"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    const-string v0, "i-frame-interval"

    invoke-virtual {p3, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {v3, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    mul-int v2, v2, v0

    invoke-virtual {p3, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setIFrameInterval(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    :cond_3
    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "config video encoder: I Interval:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getIFrameInterval()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->V:I

    if-eqz p3, :cond_5

    iget p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->X:I

    goto :goto_1

    :cond_5
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/u/g;->e(Ljava/lang/Object;)I

    move-result p3

    :goto_1
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(I)I

    move-result p3

    :cond_6
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    const/16 v2, 0xb4

    if-eqz p3, :cond_8

    if-ne p3, v2, :cond_7

    goto :goto_2

    :cond_7
    move v3, p2

    goto :goto_3

    :cond_8
    :goto_2
    move v3, p1

    :goto_3
    if-eqz p3, :cond_9

    if-ne p3, v2, :cond_a

    :cond_9
    move p1, p2

    :cond_a
    invoke-virtual {v0, v3, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setPreferredEncodingSize(II)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    const-string p2, "profile"

    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    const/16 p2, 0x8

    if-ne p1, p2, :cond_b

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->BASELINE:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->CONSTANT_QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrateMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "source video\'s profile is high, change it to baseline and set bitrate mode to CONSTANT_QUALITY_PRIORITY !"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    if-eqz p1, :cond_c

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    :cond_c
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-wide p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    return-void
.end method

.method private b(Landroid/media/MediaFormat;)V
    .locals 3

    const-string/jumbo v0, "sample-rate"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    const-string v1, "channel-count"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    const-string v2, "bitrate"

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "bitrate"

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0xac44

    :goto_0
    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v2}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    invoke-virtual {v2, v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v2, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setBitrate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {p1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->A0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z:Ljava/lang/Object;

    monitor-enter p1

    :goto_1
    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->A:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f:Z

    return p1
.end method

.method static synthetic b0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f:Z

    return p0
.end method

.method private c(I)I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y:I

    add-int/2addr p1, v0

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/k;->b(I)I

    move-result p1

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->i0:I

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n:Landroid/media/MediaFormat;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o:Landroid/media/MediaFormat;

    return-object p1
.end method

.method private c(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    const/4 v3, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v1, v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/q;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(J)V

    return-void
.end method

.method private c()Z
    .locals 2

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0xb4

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->d:Z

    return p1
.end method

.method static synthetic c0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->d0:I

    return p0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    return-object p0
.end method

.method private d()Z
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j0:Z

    return p1
.end method

.method static synthetic d0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->g:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l:Landroid/media/MediaExtractor;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Landroid/media/MediaFormat;)V

    return-void
.end method

.method private e()Z
    .locals 13

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f0:I

    mul-int/lit8 v0, v0, 0xa

    int-to-long v2, v0

    iget-wide v4, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-wide v6, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    sub-long/2addr v4, v6

    sub-long/2addr v4, v2

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v4, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "availMem: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const/high16 v8, 0x100000

    int-to-long v9, v8

    div-long/2addr v6, v9

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "M, threshold: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v6, v9

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "M, leftMem: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-wide v11, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    sub-long/2addr v6, v11

    div-long/2addr v6, v9

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "M, safeMem: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr v2, v9

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "M, oneFrame: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->f0:I

    div-int/2addr v1, v8

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v4, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0:Z

    return p1
.end method

.method static synthetic e0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->d:Z

    return p0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o:Landroid/media/MediaFormat;

    return-object p0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->v:Landroid/media/MediaFormat;

    return-object p1
.end method

.method private f()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->P:Z

    return p1
.end method

.method static synthetic f0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->J:I

    return v0
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->w:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    return-object p0
.end method

.method private g()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/u/k;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic g0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d()Z

    move-result p0

    return p0
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Landroid/media/MediaFormat;)I

    move-result p0

    return p0
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->q:Ljava/lang/Object;

    return-object p0
.end method

.method private h()V
    .locals 3

    new-instance v0, Landroid/media/MediaFormat;

    invoke-direct {v0}, Landroid/media/MediaFormat;-><init>()V

    const-string/jumbo v1, "sample-rate"

    const v2, 0xac44

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "channel-count"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Landroid/media/MediaFormat;)V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0:Ljava/util/List;

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/core/q$d;

    invoke-direct {v2, p0}, Lcom/qiniu/pili/droid/shortvideo/core/q$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a(Ljava/util/List;Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;)V

    return-void
.end method

.method static synthetic h0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->w0:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->R:J

    return-wide v0
.end method

.method private declared-synchronized i()V
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "startMuxer +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->O:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "transcode is already canceled"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C:I

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string v2, "not ready to start muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_1
    :try_start_4
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->v:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->w:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "start muxer failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "start muxer success!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :goto_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "startMuxer -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic i0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->I:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->I:I

    return v0
.end method

.method static synthetic j(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p:Landroid/media/MediaFormat;

    return-object p0
.end method

.method private declared-synchronized j()V
    .locals 6

    const-string/jumbo v0, "stop muxer "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ShortVideoTranscoderCore"

    const-string/jumbo v3, "stopMuxer +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D:I

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v3, :cond_0

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string v2, "not ready to stop muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v4, "ShortVideoTranscoderCore"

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

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->B:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j:Landroid/media/MediaExtractor;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k:Landroid/media/MediaExtractor;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l:Landroid/media/MediaExtractor;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->G:Lcom/qiniu/droid/shortvideo/o/a;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->g0:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->h0:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b0:Lcom/qiniu/pili/droid/shortvideo/core/a;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->v:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->w:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p:Landroid/media/MediaFormat;

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->I:I

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->J:I

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->K:I

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->C:I

    iput v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->D:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p0:J

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0:J

    iput-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0:Z

    iput-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->H:Z

    iput-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->A:Z

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->O:Z

    if-eqz v0, :cond_4

    iput-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->O:Z

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->P:Z

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    goto :goto_2

    :cond_3
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Q:I

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    if-eqz v2, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string/jumbo v1, "transcode_time"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    const-string/jumbo v1, "transcode_time"

    invoke-virtual {v0, v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const-string v1, "data_type"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->y0:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :catch_0
    :cond_6
    :goto_2
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->P:Z

    if-eqz v0, :cond_7

    iput-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->P:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_7
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "stopMuxer -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic j0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e()Z

    move-result p0

    return p0
.end method

.method static synthetic k(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method private k()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string/jumbo v2, "stopVideoStuff"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->G:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/a;->c()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    return-void
.end method

.method static synthetic k0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k:Landroid/media/MediaExtractor;

    return-object p0
.end method

.method static synthetic l(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->g0:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioMixer;

    return-object p0
.end method

.method private l()V
    .locals 8

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->S:J

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->R:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->getRangeTimeMs()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    sub-long/2addr v2, v4

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->getRangeTimeMs()J

    move-result-wide v4

    mul-long v4, v4, v6

    long-to-double v4, v4

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->getSpeed()D

    move-result-wide v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    double-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    goto :goto_0

    :cond_0
    long-to-double v0, v0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mDurationUs is updated to : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic l0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->O:Z

    return p0
.end method

.method static synthetic m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method private declared-synchronized m()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->q0:J

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->p0:J

    add-long/2addr v0, v2

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    const-wide/16 v3, 0x2

    mul-long v1, v1, v3

    long-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic m0(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k()V

    return-void
.end method

.method static synthetic n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    return-object p0
.end method

.method static synthetic n0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method static synthetic o(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/a$a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->z0:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-object p0
.end method

.method static synthetic o0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->k0:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic p(Lcom/qiniu/pili/droid/shortvideo/core/q;)D
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    return-wide v0
.end method

.method static synthetic p0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j0:Z

    return p0
.end method

.method static synthetic q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0:Z

    return p0
.end method

.method static synthetic q0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->m0:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->G:Lcom/qiniu/droid/shortvideo/o/a;

    return-object p0
.end method

.method static synthetic r0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0:Z

    return p0
.end method

.method static synthetic s(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->j()V

    return-void
.end method

.method static synthetic s0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic t(Lcom/qiniu/pili/droid/shortvideo/core/q;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->S:J

    return-wide v0
.end method

.method static synthetic t0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Thread;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->u:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic u(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->i:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic u0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->h0:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic v(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->U:Z

    return p0
.end method

.method static synthetic v0(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->i0:I

    return p0
.end method

.method static synthetic w(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z:I

    return p0
.end method

.method static synthetic x(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->E:I

    return p0
.end method

.method static synthetic y(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t0:I

    return p0
.end method

.method static synthetic z(Lcom/qiniu/pili/droid/shortvideo/core/q;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->u0:I

    return p0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 4

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t0:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "operation_transcode_clip_video"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "operation_transcode_video"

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

.method public a(D)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0:Ljava/util/ArrayList;

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l()V

    return-void
.end method

.method public a(I)V
    .locals 0

    if-lez p1, :cond_0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->E:I

    :cond_0
    return-void
.end method

.method public a(IIII)V
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->X:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->r0:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->s0:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->t0:I

    iput p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->u0:I

    return-void
.end method

.method public a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->V:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->W:I

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->X:I

    invoke-virtual {p0, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    return-void
.end method

.method public a(JJ)V
    .locals 3

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->R:J

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->S:J

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "set range to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " duration: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->T:J

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, p2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->x0:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->N:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    iput-boolean p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->U:Z

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->w0:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->L:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->i:Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/String;JJZ)V
    .locals 3

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;-><init>()V

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Z)V

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v1

    long-to-int p1, v1

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(I)V

    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V

    invoke-virtual {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0:Ljava/util/List;

    return-void
.end method

.method public a(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setMuteEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e:Z

    return-void
.end method

.method public a(IIIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->Z:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p5}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iput p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y:I

    invoke-virtual {p0, p1, p2, p3, p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public a(IIIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 6

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->g0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p6}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iput p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y:I

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p5

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 9

    const-string v0, "file video setDataSource failed: "

    const-string v1, "dst bitrate: "

    monitor-enter p0

    :try_start_0
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "ShortVideoTranscoderCore"

    const-string/jumbo v4, "transcode +"

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p4, :cond_0

    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->F0:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_0
    iput-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object p4

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/b;->Y:Lcom/qiniu/pili/droid/shortvideo/core/b;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual {p4, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez p4, :cond_1

    monitor-exit p0

    return v2

    :cond_1
    :try_start_1
    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c:Ljava/lang/String;

    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string/jumbo p3, "the dst video path must be different with src video path, please check the constructor\'s param!"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/16 p2, 0xe

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v2

    :cond_2
    :try_start_2
    iget-boolean p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->H:Z

    if-eqz p4, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string/jumbo p3, "transcode already started +"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v2

    :cond_3
    const/4 p4, 0x1

    :try_start_3
    iput-boolean p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->H:Z

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(I)I

    move-result v6

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/u/g;->b(I)I

    move-result v7

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " dst width: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " dst height: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rotate by: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Y:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "ShortVideoTranscoderCore"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/media/MediaExtractor;

    invoke-direct {p1}, Landroid/media/MediaExtractor;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j:Landroid/media/MediaExtractor;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->j:Landroid/media/MediaExtractor;

    const-string/jumbo p2, "video/"

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/u/g;->a(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoTranscoderCore"

    const-string p3, "cannot find video in file!"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->M:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/16 p2, 0xd

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v2

    :cond_4
    :try_start_6
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/core/q$c;

    move-object v3, p2

    move-object v4, p0

    move v8, p3

    invoke-direct/range {v3 .. v8}, Lcom/qiniu/pili/droid/shortvideo/core/q$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;IIII)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return p4

    :catch_0
    move-exception p1

    :try_start_7
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "ShortVideoTranscoderCore"

    invoke-virtual {p2, p3, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a(IIIZLcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->g0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p5}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iput-boolean p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->e0:Z

    invoke-virtual {p0, p1, p2, p3, p5}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 3

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z:I

    const/16 v1, 0xb4

    if-eqz v0, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result v0

    :goto_1
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z:I

    if-eqz v2, :cond_3

    if-ne v2, v1, :cond_2

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result v1

    goto :goto_3

    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v1

    :goto_3
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->b:Ljava/lang/String;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/u/g;->a(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->H:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string v2, "cancelTranscode"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->O:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->o0:Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer;->a()V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoTranscoderCore"

    const-string v2, "cancelTranscode failed"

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

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z:I

    return-void
.end method

.method public b(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->c0:Ljava/util/ArrayList;

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q;->a0:D

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortVideoTranscoderCore"

    const-string/jumbo v1, "setSpeedTimeRanges : reset mSpeed to 1.0 "

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

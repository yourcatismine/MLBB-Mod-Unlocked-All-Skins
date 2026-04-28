.class public Lcom/qiniu/droid/shortvideo/s/a;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/s/a$i;,
        Lcom/qiniu/droid/shortvideo/s/a$h;
    }
.end annotation


# instance fields
.field private A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

.field private volatile B:J

.field private volatile C:J

.field private D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private E:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private F:Lcom/qiniu/droid/shortvideo/o/a$b;

.field private final G:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private a:Z

.field private final b:Ljava/lang/Object;

.field private c:Ljava/lang/String;

.field private d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private f:I

.field private g:I

.field private h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private j:Lcom/qiniu/droid/shortvideo/o/a;

.field private k:Lcom/qiniu/droid/shortvideo/q/b;

.field private l:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private m:I

.field private n:I

.field private o:Landroid/media/MediaFormat;

.field private p:Landroid/media/MediaFormat;

.field private volatile q:Landroid/view/Surface;

.field private volatile r:Z

.field private volatile s:Z

.field private volatile t:I

.field private u:J

.field private v:J

.field private w:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;"
        }
    .end annotation
.end field

.field private x:Lcom/qiniu/droid/shortvideo/p/g;

.field private y:Lcom/qiniu/droid/shortvideo/p/l;

.field private z:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->a:Z

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->b:Ljava/lang/Object;

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->m:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->n:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->t:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/a$b;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$c;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/a$c;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->E:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$d;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/a$d;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->F:Lcom/qiniu/droid/shortvideo/o/a$b;

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$g;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/s/a$g;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->G:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-void
.end method

.method private a(Lcom/qiniu/droid/shortvideo/u/f;)I
    .locals 2

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->i()Landroid/media/MediaFormat;

    move-result-object v0

    const-string/jumbo v1, "rotation-degrees"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "rotation"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->m()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->B:J

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->p:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->q:Landroid/view/Surface;

    return-object p1
.end method

.method private a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;
    .locals 7

    new-instance v6, Lcom/qiniu/droid/shortvideo/p/h;

    invoke-direct {v6, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;-><init>(J)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result p1

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result p2

    invoke-virtual {v6, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;->a(II)Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    sget-object v5, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p1, v5, :cond_0

    move-object v0, v6

    move v1, p3

    move v2, p4

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIIILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    goto :goto_0

    :cond_0
    sget-object v5, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v0, v6

    move v1, p3

    move v2, p4

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIIILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    :goto_0
    return-object v6
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;JIIII)Lcom/qiniu/droid/shortvideo/p/h;
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/qiniu/droid/shortvideo/s/a;->a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;

    move-result-object p0

    return-object p0
.end method

.method private a(II)Lcom/qiniu/droid/shortvideo/p/l;
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/l;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/l;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    return-object v0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;II)Lcom/qiniu/droid/shortvideo/s/a$i;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/qiniu/droid/shortvideo/s/a;->c(II)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/qiniu/droid/shortvideo/u/f;J)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qiniu/droid/shortvideo/u/f;",
            "J)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->n()Ljava/util/List;

    move-result-object p1

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :cond_1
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

    const-string v2, "MultiItemComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->t:I

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/a;->a()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->h()V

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

.method private a(IIIILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->F:Lcom/qiniu/droid/shortvideo/o/a$b;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/o/a$b;->onSurfaceDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {v0, p4}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p4, p1, p2, p3, p5}, Lcom/qiniu/droid/shortvideo/o/a;->a(IIILjava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;IIIILjava/util/List;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/qiniu/droid/shortvideo/s/a;->b(IIIILjava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 21

    move-object/from16 v8, p0

    invoke-direct/range {p0 .. p1}, Lcom/qiniu/droid/shortvideo/s/a;->d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v2

    invoke-direct {v8, v1, v2}, Lcom/qiniu/droid/shortvideo/s/a;->c(II)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v2

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v5

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v6

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v7

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/qiniu/droid/shortvideo/s/a;->a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/qiniu/droid/shortvideo/s/a;->b()V

    new-instance v2, Lcom/qiniu/droid/shortvideo/k/a;

    invoke-direct {v2}, Lcom/qiniu/droid/shortvideo/k/a;-><init>()V

    new-instance v3, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/qiniu/droid/shortvideo/k/a;->a(Ljava/io/InputStream;I)I

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->a()V

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->d()I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/qiniu/droid/shortvideo/k/a;->a(I)I

    move-result v7

    mul-int/lit16 v7, v7, 0x3e8

    int-to-long v10, v7

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->f()Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-static {v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-static {v7}, Lcom/qiniu/droid/shortvideo/u/d;->a(Landroid/graphics/Bitmap;)I

    move-result v12

    const-wide/16 v13, 0x0

    :goto_0
    cmp-long v15, v13, v3

    if-gtz v15, :cond_2

    iget-boolean v15, v8, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    if-nez v15, :cond_2

    cmp-long v15, v13, v10

    if-ltz v15, :cond_1

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->a()V

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->d()I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/qiniu/droid/shortvideo/k/a;->a(I)I

    move-result v7

    mul-int/lit16 v7, v7, 0x3e8

    int-to-long v5, v7

    add-long/2addr v10, v5

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/k/a;->f()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v12}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/u/d;->a(Landroid/graphics/Bitmap;)I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    move-object v7, v5

    move v12, v6

    :cond_1
    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v5

    sub-long v17, v3, v13

    move-object v6, v2

    move-wide/from16 v19, v3

    const-wide/16 v15, 0x3e8

    mul-long v2, v17, v15

    invoke-virtual {v1, v12, v5, v2, v3}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIJ)I

    move-result v2

    iget-object v3, v8, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    invoke-virtual {v3, v2}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result v2

    const/16 v3, 0x4000

    invoke-static {v3}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object v3, v8, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v3, v2}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    iget-object v2, v8, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    iget-wide v3, v8, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    mul-long v3, v3, v15

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/o/a;->a(J)V

    iget-object v2, v8, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-wide v3, v8, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    mul-long v3, v3, v15

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    iget-wide v2, v8, Lcom/qiniu/droid/shortvideo/s/a;->z:J

    add-long/2addr v13, v2

    iget-wide v4, v8, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    add-long/2addr v4, v2

    iput-wide v4, v8, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    move-object v2, v6

    move-wide v5, v15

    move-wide/from16 v3, v19

    goto :goto_0

    :cond_2
    invoke-static {v12}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/h;->o()V

    invoke-direct/range {p0 .. p0}, Lcom/qiniu/droid/shortvideo/s/a;->f()V

    :cond_3
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;)Z
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->e()Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/s/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->a:Z

    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "MultiItemComposer"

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

.method private a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    if-nez p4, :cond_0

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/a;->G:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_0
    const/16 v0, 0xa

    const/4 v1, 0x0

    const-string v2, "MultiItemComposer"

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    if-eqz p2, :cond_6

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lcom/qiniu/droid/shortvideo/s/a;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: destVideoPath is wrong!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/4 v3, 0x1

    if-ne p3, v3, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: only one src videos, ignore !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v1

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose failed, the dest video path must be different with src videos !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v1

    :cond_5
    return v3

    :cond_6
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: invalid params !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v1
.end method

.method private b(Lcom/qiniu/droid/shortvideo/u/f;)I
    .locals 2

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->i()Landroid/media/MediaFormat;

    move-result-object p1

    const-string/jumbo v0, "rotation-degrees"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "rotation"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->C:J

    return-wide p1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->o:Landroid/media/MediaFormat;

    return-object p1
.end method

.method private b(II)Lcom/qiniu/droid/shortvideo/p/g;
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/g;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/g;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/g;->a(II)Z

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->p()Z

    return-object v0
.end method

.method private b()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->f:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->g:I

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/s/a;->a(II)Lcom/qiniu/droid/shortvideo/p/l;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    if-nez v0, :cond_1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->f:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->g:I

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/s/a;->b(II)Lcom/qiniu/droid/shortvideo/p/g;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    :cond_1
    return-void
.end method

.method private b(IIIILjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    new-instance v8, Lcom/qiniu/droid/shortvideo/o/a;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->q:Landroid/view/Surface;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v6

    move-object v0, v8

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/qiniu/droid/shortvideo/o/a;-><init>(Landroid/view/Surface;IIIIILjava/util/List;)V

    iput-object v8, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->F:Lcom/qiniu/droid/shortvideo/o/a$b;

    invoke-virtual {v8, p1}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/droid/shortvideo/o/a$b;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    new-instance p2, Lcom/qiniu/droid/shortvideo/s/a$a;

    invoke-direct {p2, p0}, Lcom/qiniu/droid/shortvideo/s/a$a;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/droid/shortvideo/o/a$a;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p1, p4}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    :goto_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/a;->a()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->c()V

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method

.method private b(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 13

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/a;->c(II)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v5

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v6

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/a$i;->c()I

    move-result v7

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/a$i;->a()I

    move-result v8

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/qiniu/droid/shortvideo/s/a;->a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;

    move-result-object v2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->b()V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    const-wide/16 v7, 0x0

    :goto_0
    cmp-long p1, v7, v3

    if-gtz p1, :cond_0

    iget-boolean p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    if-nez p1, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result p1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result v9

    sub-long v10, v3, v7

    mul-long v10, v10, v5

    invoke-virtual {v2, p1, v9, v10, v11}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIJ)I

    move-result p1

    iget-object v9, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    invoke-virtual {v9, p1}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result p1

    const/16 v9, 0x4000

    invoke-static {v9}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object v9, p0, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v9, p1}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    iget-wide v9, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    mul-long v9, v9, v5

    invoke-virtual {p1, v9, v10}, Lcom/qiniu/droid/shortvideo/o/a;->a(J)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-wide v9, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    mul-long v9, v9, v5

    invoke-virtual {p1, v9, v10}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    iget-wide v9, p0, Lcom/qiniu/droid/shortvideo/s/a;->z:J

    add-long/2addr v7, v9

    iget-wide v11, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/a$i;->b()I

    move-result p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/p/h;->o()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->f()V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 9

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/q/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->h()Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->i()Landroid/media/MediaFormat;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Lcom/qiniu/droid/shortvideo/q/b;-><init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->k:Lcom/qiniu/droid/shortvideo/q/b;

    invoke-direct {p0, v0}, Lcom/qiniu/droid/shortvideo/s/a;->b(Lcom/qiniu/droid/shortvideo/u/f;)I

    move-result v6

    invoke-direct {p0, v0}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/u/f;)I

    move-result v7

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    invoke-direct {p0, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/u/f;J)Ljava/util/List;

    move-result-object v8

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    if-nez p1, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->o()I

    move-result v4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->k()I

    move-result v5

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/qiniu/droid/shortvideo/s/a;->b(IIIILjava/util/List;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->o()I

    move-result v4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->k()I

    move-result v5

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/qiniu/droid/shortvideo/s/a;->a(IIIILjava/util/List;)V

    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->B:J

    return-wide v0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/s/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    return-wide p1
.end method

.method private c(II)Lcom/qiniu/droid/shortvideo/s/a$i;
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a$i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/qiniu/droid/shortvideo/s/a$i;-><init>(Lcom/qiniu/droid/shortvideo/s/a;III)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private c(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;
    .locals 4

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p1

    iget v2, p0, Lcom/qiniu/droid/shortvideo/s/a;->f:I

    iget v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->g:I

    invoke-static {p1, v2, v3}, Lcom/qiniu/droid/shortvideo/l/b;->b(Ljava/lang/String;II)I

    move-result p1

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-direct {v2, p0, p1, v1, v0}, Lcom/qiniu/droid/shortvideo/s/a$i;-><init>(Lcom/qiniu/droid/shortvideo/s/a;III)V

    return-object v2
.end method

.method private c()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/qiniu/droid/shortvideo/s/a;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->IMAGE:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/a$e;

    invoke-direct {v2, p0, v0}, Lcom/qiniu/droid/shortvideo/s/a$e;-><init>(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/o/a;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->GIF:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    new-instance v2, Lcom/qiniu/droid/shortvideo/s/a$f;

    invoke-direct {v2, p0, v0}, Lcom/qiniu/droid/shortvideo/s/a$f;-><init>(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    invoke-virtual {v1, v2}, Lcom/qiniu/droid/shortvideo/o/a;->a(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private d(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v0, v1, :cond_1

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->e(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a;->c(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->i()V

    return-void
.end method

.method private d()Z
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->t:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/s/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->C:J

    return-wide v0
.end method

.method private e(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)Lcom/qiniu/droid/shortvideo/s/a$i;
    .locals 3

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;)V

    const-wide/16 v1, 0x0

    const/4 p1, 0x1

    invoke-virtual {v0, v1, v2, p1}, Lcom/qiniu/droid/shortvideo/u/f;->a(JZ)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object p1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->toBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/d;->a(Landroid/graphics/Bitmap;)I

    move-result v0

    new-instance v1, Lcom/qiniu/droid/shortvideo/s/a$i;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->getHeight()I

    move-result p1

    invoke-direct {v1, p0, v0, v2, p1}, Lcom/qiniu/droid/shortvideo/s/a$i;-><init>(Lcom/qiniu/droid/shortvideo/s/a;III)V

    return-object v1
.end method

.method private e()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getItemType()Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;->VIDEO:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem$ItemType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->k:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method

.method private f()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->c()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_0
    return-void
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/s/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    return-wide v0
.end method

.method private declared-synchronized g()V
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string/jumbo v2, "startMuxer +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->m:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->m:I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->m:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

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

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->l:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/s/a;->o:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->p:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string/jumbo v2, "start muxer failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/a;->a()V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string/jumbo v2, "start muxer success!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :goto_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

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

.method static synthetic h(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    return-object p0
.end method

.method private declared-synchronized h()V
    .locals 6

    const-string/jumbo v0, "stop muxer "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiItemComposer"

    const-string/jumbo v3, "stopMuxer +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->n:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->n:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->n:I

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string v2, "not ready to stop muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->l:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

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

    const-string v4, "MultiItemComposer"

    if-eqz v2, :cond_2

    const-string/jumbo v5, "success"

    goto :goto_1

    :cond_2
    const-string v5, "fail"

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->l:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->o:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->p:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->k:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->q:Landroid/view/Surface;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/o/a;->b()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    :cond_3
    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->m:I

    iput v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->n:I

    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/a;->u:J

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->s:Z

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/a;->B:J

    iput-wide v4, p0, Lcom/qiniu/droid/shortvideo/s/a;->C:J

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    :cond_4
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    :cond_5
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->F:Lcom/qiniu/droid/shortvideo/o/a$b;

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/o/a$b;->onSurfaceDestroy()V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    if-eqz v0, :cond_7

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->c:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->t:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->t:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    goto :goto_2

    :cond_7
    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->c:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->c:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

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

.method static synthetic i(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/o/a;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->j:Lcom/qiniu/droid/shortvideo/o/a;

    return-object p0
.end method

.method private declared-synchronized i()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->C:J

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/s/a;->B:J

    add-long/2addr v0, v2

    long-to-float v0, v0

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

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

.method static synthetic j(Lcom/qiniu/droid/shortvideo/s/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->f:I

    return p0
.end method

.method static synthetic k(Lcom/qiniu/droid/shortvideo/s/a;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->g:I

    return p0
.end method

.method static synthetic l(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->b()V

    return-void
.end method

.method static synthetic m(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/p/l;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    return-object p0
.end method

.method static synthetic n(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->b:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic o(Lcom/qiniu/droid/shortvideo/s/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->a:Z

    return p0
.end method

.method static synthetic p(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/encode/e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    return-object p0
.end method

.method static synthetic q(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method static synthetic r(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->f()V

    return-void
.end method

.method static synthetic s(Lcom/qiniu/droid/shortvideo/s/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    return p0
.end method

.method static synthetic t(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->h()V

    return-void
.end method

.method static synthetic u(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/s/a;->g()V

    return-void
.end method

.method static synthetic v(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/s/a;->l:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->s:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->r:Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

    const-string v2, "cancel compose"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiItemComposer"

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

.method public declared-synchronized a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Ljava/lang/String;",
            "FF",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p8

    monitor-enter p0

    :try_start_0
    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v6, "MultiItemComposer"

    const-string v7, "compose +"

    invoke-virtual {v5, v6, v7}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v5, v1, Lcom/qiniu/droid/shortvideo/s/a;->s:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiItemComposer"

    const-string v3, "compose already started"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v6

    :cond_0
    :try_start_1
    invoke-direct {p0, p1, p2, v3, v4}, Lcom/qiniu/droid/shortvideo/s/a;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v5, :cond_1

    monitor-exit p0

    return v6

    :cond_1
    :try_start_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    iget-wide v7, v1, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    invoke-virtual {v6}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    mul-long v9, v9, v11

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v5, v1, Lcom/qiniu/droid/shortvideo/s/a;->w:Ljava/util/LinkedList;

    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->c:Ljava/lang/String;

    move-object/from16 v2, p7

    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->h:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    if-nez v4, :cond_3

    iget-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->G:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    goto :goto_1

    :cond_3
    move-object v2, v4

    :goto_1
    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iput-object v3, v1, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual/range {p3 .. p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v2

    iput v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->f:I

    iget-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v2

    iput v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->g:I

    invoke-virtual/range {p3 .. p3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v2

    int-to-long v4, v2

    const-wide/32 v6, 0xf4240

    div-long/2addr v6, v4

    iput-wide v6, v1, Lcom/qiniu/droid/shortvideo/s/a;->z:J

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {v2, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object v3, v1, Lcom/qiniu/droid/shortvideo/s/a;->D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v2, v3}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->i:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    new-instance v2, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {v2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;-><init>(Ljava/util/List;)V

    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a;->E:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v2, v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    move-object/from16 v2, p4

    invoke-virtual {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    move/from16 v2, p5

    move/from16 v3, p6

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(FF)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/s/a;->A:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-wide v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    const-wide/16 v4, 0x2

    mul-long v2, v2, v4

    iput-wide v2, v1, Lcom/qiniu/droid/shortvideo/s/a;->v:J

    :cond_4
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/qiniu/droid/shortvideo/s/a;->s:Z

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v3, "MultiItemComposer"

    const-string v4, "compose -"

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

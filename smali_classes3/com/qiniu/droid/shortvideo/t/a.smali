.class public Lcom/qiniu/droid/shortvideo/t/a;
.super Ljava/lang/Object;
.source "MultiImageComposer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/t/a$d;
    }
.end annotation


# static fields
.field private static final E:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;


# instance fields
.field private A:Lcom/qiniu/droid/shortvideo/n/d;

.field private B:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field private C:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

.field private a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private b:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private c:I

.field private d:I

.field private e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

.field private f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

.field private g:Landroid/media/MediaFormat;

.field private h:Landroid/media/MediaFormat;

.field private i:Lcom/qiniu/droid/shortvideo/q/b;

.field private volatile j:Landroid/view/Surface;

.field private k:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;"
        }
    .end annotation
.end field

.field private l:Ljava/lang/String;

.field private m:I

.field private n:I

.field private o:J

.field private p:J

.field private q:J

.field private r:Ljava/lang/String;

.field private s:Z

.field private volatile t:Z

.field private volatile u:Z

.field private volatile v:I

.field private w:Lcom/qiniu/droid/shortvideo/n/g;

.field private x:Lcom/qiniu/droid/shortvideo/p/g;

.field private y:Lcom/qiniu/droid/shortvideo/p/l;

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/t/a$c;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/t/a$c;-><init>()V

    sput-object v0, Lcom/qiniu/droid/shortvideo/t/a;->E:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->c:I

    iput v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->d:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->v:I

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->B:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    new-instance v0, Lcom/qiniu/droid/shortvideo/t/a$a;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/t/a$a;-><init>(Lcom/qiniu/droid/shortvideo/t/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->C:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    new-instance v0, Lcom/qiniu/droid/shortvideo/t/a$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/t/a$b;-><init>(Lcom/qiniu/droid/shortvideo/t/a;)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/t/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->h:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/t/a;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->j:Landroid/view/Surface;

    return-object p1
.end method

.method private a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;
    .locals 7

    new-instance v6, Lcom/qiniu/droid/shortvideo/p/h;

    invoke-direct {v6, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;-><init>(J)V

    iget p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->m:I

    iget p2, p0, Lcom/qiniu/droid/shortvideo/t/a;->n:I

    invoke-virtual {v6, p1, p2}, Lcom/qiniu/droid/shortvideo/p/h;->a(II)Z

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/t/a;->B:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    move-object v0, v6

    move v1, p3

    move v2, p4

    move v3, p5

    move v4, p6

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIIILcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)Z

    return-object v6
.end method

.method private a(II)Lcom/qiniu/droid/shortvideo/p/l;
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/p/l;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/p/l;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/p/k;->a(II)Z

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->p()Z

    return-object v0
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/t/a;Lcom/qiniu/droid/shortvideo/q/b;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->i:Lcom/qiniu/droid/shortvideo/q/b;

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

    const-string v2, "MultiImageComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->v:I

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/t/a;->a()V

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/t/a;->d()V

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

.method static synthetic a(Lcom/qiniu/droid/shortvideo/t/a;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/t/a;->a(I)V

    return-void
.end method

.method private a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;IIII)V
    .locals 18

    move-object/from16 v7, p0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "compose once +"

    const-string v8, "MultiImageComposer"

    invoke-virtual {v0, v8, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v0

    iget v1, v7, Lcom/qiniu/droid/shortvideo/t/a;->m:I

    iget v2, v7, Lcom/qiniu/droid/shortvideo/t/a;->n:I

    invoke-static {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/l/b;->b(Ljava/lang/String;II)I

    move-result v15

    if-nez v15, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "compose once error, the texture id is 0!"

    invoke-virtual {v0, v8, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getTransitionTimeMs()J

    move-result-wide v1

    move-object/from16 v0, p0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/qiniu/droid/shortvideo/t/a;->a(JIIII)Lcom/qiniu/droid/shortvideo/p/h;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    const-wide/16 v5, 0x0

    move-wide/from16 v16, v5

    :goto_0
    cmp-long v9, v16, v1

    if-gtz v9, :cond_2

    iget-boolean v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    if-nez v9, :cond_2

    cmp-long v9, v16, v5

    if-nez v9, :cond_1

    const/4 v9, 0x1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    const/4 v14, 0x0

    :goto_1
    iget-wide v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->p:J

    mul-long v12, v9, v3

    iget v10, v7, Lcom/qiniu/droid/shortvideo/t/a;->z:I

    move-object v9, v0

    move v11, v15

    move-wide/from16 p1, v12

    invoke-virtual/range {v9 .. v14}, Lcom/qiniu/droid/shortvideo/p/h;->a(IIJZ)I

    move-result v9

    iget-object v10, v7, Lcom/qiniu/droid/shortvideo/t/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    invoke-virtual {v10, v9}, Lcom/qiniu/droid/shortvideo/p/k;->b(I)I

    move-result v9

    const/16 v10, 0x4000

    invoke-static {v10}, Landroid/opengl/GLES20;->glClear(I)V

    iget-object v10, v7, Lcom/qiniu/droid/shortvideo/t/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v10, v9}, Lcom/qiniu/droid/shortvideo/p/g;->a(I)V

    iget-object v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->w:Lcom/qiniu/droid/shortvideo/n/g;

    move-wide/from16 v10, p1

    invoke-virtual {v9, v10, v11}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->w:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v9}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    iget-object v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v9, v10, v11}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    iget-wide v9, v7, Lcom/qiniu/droid/shortvideo/t/a;->o:J

    add-long v16, v16, v9

    iget-wide v11, v7, Lcom/qiniu/droid/shortvideo/t/a;->p:J

    add-long/2addr v11, v9

    iput-wide v11, v7, Lcom/qiniu/droid/shortvideo/t/a;->p:J

    goto :goto_0

    :cond_2
    iget v1, v7, Lcom/qiniu/droid/shortvideo/t/a;->z:I

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/l/b;->a(I)V

    iput v15, v7, Lcom/qiniu/droid/shortvideo/t/a;->z:I

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/h;->o()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "compose once -"

    invoke-virtual {v0, v8, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/t/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->s:Z

    return p0
.end method

.method private a(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "MultiImageComposer"

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "dst video path is wrong!"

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

    sget-object p4, Lcom/qiniu/droid/shortvideo/t/a;->E:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    :cond_0
    const/16 v0, 0xa

    const/4 v1, 0x0

    const-string v2, "MultiImageComposer"

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    if-eqz p2, :cond_5

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lcom/qiniu/droid/shortvideo/t/a;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: dstVideoPath is wrong!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-virtual {p3}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose failed, the dst video path must be different with src path !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v1

    :cond_4
    const/4 p1, 0x1

    return p1

    :cond_5
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "compose: invalid params !"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return v1
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/t/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/t/a;->g:Landroid/media/MediaFormat;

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

.method private b()Z
    .locals 1

    iget v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->v:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/t/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    return p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/encode/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    return-object p0
.end method

.method private declared-synchronized c()V
    .locals 5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string/jumbo v2, "startMuxer +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string v2, "composer is already canceled"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->c:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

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

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->l:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/t/a;->h:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->g:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;I)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string/jumbo v2, "start muxer failed!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/t/a;->a()V

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string/jumbo v2, "start muxer success!"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    :goto_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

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

.method private declared-synchronized d()V
    .locals 6

    const-string/jumbo v0, "stop muxer "

    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiImageComposer"

    const-string/jumbo v3, "stopMuxer +"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->d:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->d:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    if-eqz v3, :cond_0

    const/4 v3, 0x2

    if-ge v1, v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string v2, "not ready to stop muxer."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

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

    const-string v4, "MultiImageComposer"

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

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->k:Ljava/util/LinkedList;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->h:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->g:Landroid/media/MediaFormat;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->i:Lcom/qiniu/droid/shortvideo/q/b;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->j:Landroid/view/Surface;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->w:Lcom/qiniu/droid/shortvideo/n/g;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->A:Lcom/qiniu/droid/shortvideo/n/d;

    iput v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->c:I

    iput v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->d:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->q:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->p:J

    iput v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->z:I

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->t:Z

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    if-eqz v0, :cond_4

    iput-boolean v3, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->l:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/t/a;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->v:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->v:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    goto :goto_2

    :cond_4
    if-eqz v2, :cond_5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->l:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->l:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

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

.method static synthetic d(Lcom/qiniu/droid/shortvideo/t/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/t/a;->d()V

    return-void
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/t/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/t/a;->c()V

    return-void
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/t/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->q:J

    return-wide v0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/droid/shortvideo/t/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->r:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic j(Lcom/qiniu/droid/shortvideo/t/a;)Lcom/qiniu/droid/shortvideo/q/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/t/a;->i:Lcom/qiniu/droid/shortvideo/q/b;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->t:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

    const-string v2, "cancel compose"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "MultiImageComposer"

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

.method public declared-synchronized a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    monitor-enter p0

    :try_start_0
    sget-object v6, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v7, "MultiImageComposer"

    const-string v8, "compose +"

    invoke-virtual {v6, v7, v8}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v6, v1, Lcom/qiniu/droid/shortvideo/t/a;->t:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiImageComposer"

    const-string v3, "compose already started"

    invoke-virtual {v0, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v7

    :cond_0
    :try_start_1
    invoke-direct {p0, v0, v3, v4, v5}, Lcom/qiniu/droid/shortvideo/t/a;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v6, :cond_1

    monitor-exit p0

    return v7

    :cond_1
    :try_start_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    iget-wide v9, v1, Lcom/qiniu/droid/shortvideo/t/a;->q:J

    invoke-virtual {v8}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getDurationMs()J

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    mul-long v11, v11, v13

    add-long/2addr v9, v11

    iput-wide v9, v1, Lcom/qiniu/droid/shortvideo/t/a;->q:J

    goto :goto_0

    :cond_2
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v6, v1, Lcom/qiniu/droid/shortvideo/t/a;->k:Ljava/util/LinkedList;

    iput-object v3, v1, Lcom/qiniu/droid/shortvideo/t/a;->l:Ljava/lang/String;

    if-nez v5, :cond_3

    sget-object v0, Lcom/qiniu/droid/shortvideo/t/a;->E:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    goto :goto_1

    :cond_3
    move-object v0, v5

    :goto_1
    iput-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->a:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual/range {p6 .. p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v0

    iput v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->m:I

    invoke-virtual/range {p6 .. p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v0

    iput v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->n:I

    invoke-virtual/range {p6 .. p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v0

    int-to-long v5, v0

    const-wide/32 v8, 0xf4240

    div-long/2addr v8, v5

    iput-wide v8, v1, Lcom/qiniu/droid/shortvideo/t/a;->o:J

    move-object/from16 v0, p5

    iput-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->B:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    iput-object v2, v1, Lcom/qiniu/droid/shortvideo/t/a;->r:Ljava/lang/String;

    move/from16 v0, p3

    iput-boolean v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->s:Z

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/f;

    const/4 v3, 0x1

    invoke-direct {v0, v2, v7, v3}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;ZZ)V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->c()Landroid/media/MediaFormat;

    move-result-object v2

    new-instance v5, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-direct {v5}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;-><init>()V

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->a()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setChannels(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->d()I

    move-result v0

    invoke-virtual {v5, v0}, Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;->setSampleRate(I)Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-direct {v0, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/c;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLAudioEncodeSetting;)V

    iput-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    iget-object v5, v1, Lcom/qiniu/droid/shortvideo/t/a;->D:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v0, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->f:Lcom/qiniu/pili/droid/shortvideo/encode/c;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "found audio format: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "MultiImageComposer"

    invoke-virtual {v0, v5, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-direct {v0, v4}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object v2, v1, Lcom/qiniu/droid/shortvideo/t/a;->C:Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    invoke-virtual {v0, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object v0, v1, Lcom/qiniu/droid/shortvideo/t/a;->e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    iput-boolean v3, v1, Lcom/qiniu/droid/shortvideo/t/a;->t:Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "MultiImageComposer"

    const-string v4, "compose -"

    invoke-virtual {v0, v2, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v3

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public run()V
    .locals 12

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "run +"

    const-string v2, "MultiImageComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/d;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->A:Lcom/qiniu/droid/shortvideo/n/d;

    new-instance v0, Lcom/qiniu/droid/shortvideo/n/g;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->A:Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/t/a;->j:Landroid/view/Surface;

    const/4 v5, 0x0

    invoke-direct {v0, v1, v4, v5}, Lcom/qiniu/droid/shortvideo/n/g;-><init>(Lcom/qiniu/droid/shortvideo/n/d;Landroid/view/Surface;Z)V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->w:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->a()V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->m:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->n:I

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/t/a;->b(II)Lcom/qiniu/droid/shortvideo/p/g;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    iget v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->m:I

    iget v1, p0, Lcom/qiniu/droid/shortvideo/t/a;->n:I

    invoke-direct {p0, v0, v1}, Lcom/qiniu/droid/shortvideo/t/a;->a(II)Lcom/qiniu/droid/shortvideo/p/l;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->k:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    iget-boolean v4, p0, Lcom/qiniu/droid/shortvideo/t/a;->u:Z

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v3, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {v7}, Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;->getFilePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    if-nez v5, :cond_1

    iget v5, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    :cond_1
    move v8, v5

    if-nez v1, :cond_2

    iget v1, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    :cond_2
    move v9, v1

    iget v5, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    move-object v6, p0

    move v10, v5

    move v11, v1

    invoke-direct/range {v6 .. v11}, Lcom/qiniu/droid/shortvideo/t/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;IIII)V

    goto :goto_0

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->w:Lcom/qiniu/droid/shortvideo/n/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/g;->d()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->y:Lcom/qiniu/droid/shortvideo/p/l;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/k;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->x:Lcom/qiniu/droid/shortvideo/p/g;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/p/g;->o()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->A:Lcom/qiniu/droid/shortvideo/n/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/d;->b()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/t/a;->e:Lcom/qiniu/pili/droid/shortvideo/encode/e;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "run -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

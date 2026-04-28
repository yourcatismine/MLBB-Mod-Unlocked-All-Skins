.class public Lcom/qiniu/pili/droid/shortvideo/core/m;
.super Ljava/lang/Object;
.source "ShortVideoEditorCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/m$e;
    }
.end annotation


# instance fields
.field private A:I

.field private B:Landroid/opengl/GLSurfaceView;

.field private C:Z

.field private D:I

.field private E:I

.field private F:I

.field private G:Ljava/lang/String;

.field private H:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private J:Z

.field protected K:D

.field private L:J

.field M:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;",
            ">;"
        }
    .end annotation
.end field

.field private N:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private O:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private P:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field private Q:Lcom/qiniu/droid/shortvideo/r/c;

.field private a:Landroid/content/Context;

.field private b:I

.field private c:I

.field private d:Lcom/qiniu/droid/shortvideo/r/b;

.field private e:Lcom/qiniu/droid/shortvideo/r/a;

.field private f:Lcom/qiniu/droid/shortvideo/s/d;

.field private g:Ljava/lang/Object;

.field private h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

.field private i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private j:Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;

.field private k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

.field private l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

.field private m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

.field private volatile n:Z

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:F

.field private s:F

.field private t:F

.field private u:Lcom/qiniu/pili/droid/shortvideo/core/q;

.field private v:J

.field private w:J

.field private x:Landroid/view/ViewGroup;

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/core/m$e;",
            ">;"
        }
    .end annotation
.end field

.field private z:I


# direct methods
.method public constructor <init>(Landroid/opengl/GLSurfaceView;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->p:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->t:F

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init without PLVideoEditSetting +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->B:Landroid/opengl/GLSurfaceView;

    new-instance v0, Lcom/qiniu/droid/shortvideo/r/b;

    invoke-direct {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    new-instance p1, Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/qiniu/droid/shortvideo/s/d;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/r/b;->a(Landroid/media/MediaPlayer$OnCompletionListener;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "init without PLVideoEditSetting -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/opengl/GLSurfaceView;Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->p:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->t:F

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/opengl/GLSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->B:Landroid/opengl/GLSurfaceView;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    new-instance p2, Lcom/qiniu/droid/shortvideo/r/b;

    invoke-direct {p2, p1}, Lcom/qiniu/droid/shortvideo/r/b;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1, p0}, Lcom/qiniu/droid/shortvideo/r/b;->a(Landroid/media/MediaPlayer$OnCompletionListener;)V

    new-instance p1, Lcom/qiniu/droid/shortvideo/s/d;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/qiniu/droid/shortvideo/s/d;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->isGifPreviewEnabled()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/s/d;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getDestFilepath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pl-edited-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".mp4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->setDestFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->setDestFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->L:J

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "init -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    return-object p0
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    return-void
.end method

.method private a(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    :cond_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    check-cast p1, Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Landroid/content/res/AssetFileDescriptor;)V

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-nez p1, :cond_2

    new-instance p1, Lcom/qiniu/droid/shortvideo/r/a;

    invoke-direct {p1}, Lcom/qiniu/droid/shortvideo/r/a;-><init>()V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    :cond_2
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->e()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b()Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Landroid/content/res/AssetFileDescriptor;)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Ljava/lang/String;)V

    :goto_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(F)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->a()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(I)V

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->n()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(I)V

    :cond_4
    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(FF)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z

    return p1
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->O:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-object p0
.end method

.method private b(Landroid/view/View;)V
    .locals 6

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->L:J

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Landroid/view/View;JJ)V

    return-void
.end method

.method private b(Landroid/view/View;JJ)V
    .locals 8

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoEditorCore"

    const-string p3, "addView failed : view is null"

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->B:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->B:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    :cond_1
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/m;Landroid/view/View;JJ)V

    instance-of p2, p1, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    iget p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    sub-int/2addr p3, p4

    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    iget p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    sub-int/2addr p2, p3

    invoke-interface {p1, p2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :goto_0
    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GLSurfaceView does not have a parent, it cannot be root view!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private b(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->C:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->j()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(D)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Ljava/util/List;)V

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->a(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {v1, v2, v3, v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/qiniu/pili/droid/shortvideo/core/m;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->C:Z

    return p1
.end method

.method static synthetic c(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method private c(Landroid/view/View;)Lcom/qiniu/pili/droid/shortvideo/core/m$e;
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a()Landroid/view/View;

    move-result-object v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private c(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/c;->c(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getVolume()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/s/d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    return-object p0
.end method

.method private d(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    const-string v1, "ShortVideoEditorCore"

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Landroid/view/View;)Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removeView failed : view is not find , it must be added first!"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "group or view is null, cannot remove."

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Lcom/qiniu/pili/droid/shortvideo/core/m;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    return p0
.end method

.method static synthetic f(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/c;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    return-object p0
.end method

.method static synthetic g(Lcom/qiniu/pili/droid/shortvideo/core/m;)J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->L:J

    return-wide v0
.end method

.method static synthetic h(Lcom/qiniu/pili/droid/shortvideo/core/m;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    return-object p0
.end method

.method static synthetic i(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    return-object p0
.end method

.method static synthetic j(Lcom/qiniu/pili/droid/shortvideo/core/m;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->z:I

    return p0
.end method

.method private j()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/c;->c()I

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

.method static synthetic k(Lcom/qiniu/pili/droid/shortvideo/core/m;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->A:I

    return p0
.end method

.method private k()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pauseAudioPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->d()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/c;->e()V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pauseAudioPlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic l(Lcom/qiniu/pili/droid/shortvideo/core/m;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    return p0
.end method

.method private l()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a()Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/qiniu/pili/droid/shortvideo/PLTextView;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/PLTextView;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->x:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic m(Lcom/qiniu/pili/droid/shortvideo/core/m;)I
    .locals 0

    iget p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    return p0
.end method

.method private m()V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resumeAudioPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->f()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->f()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/r/c;->b(J)V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resumeAudioPlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private n()V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startAudioPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->e()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->f()I

    move-result v1

    int-to-long v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/r/c;->a(J)V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startAudioPlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic n(Lcom/qiniu/pili/droid/shortvideo/core/m;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->C:Z

    return p0
.end method

.method private o()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stopAudioPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->g()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/c;->f()V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stopAudioPlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private p()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a()Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/core/m$d;

    invoke-direct {v3, p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/m$d;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/core/m$e;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 6

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/view/View;->layout(IIII)V

    invoke-virtual {p1, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method public a()Lorg/json/JSONObject;
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/d;->c()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/s/d;->g()Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/4 v3, 0x1

    :goto_1
    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->I:Ljava/lang/String;

    if-nez v5, :cond_2

    const/4 v5, 0x0

    goto :goto_2

    :cond_2
    const/4 v5, 0x1

    :goto_2
    iget-object v6, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->G:Ljava/lang/String;

    if-nez v6, :cond_3

    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    const/4 v6, 0x1

    :goto_3
    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :cond_4
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    invoke-static {v10}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a(Lcom/qiniu/pili/droid/shortvideo/core/m$e;)Landroid/view/View;

    move-result-object v11

    instance-of v11, v11, Lcom/qiniu/pili/droid/shortvideo/PLImageView;

    if-eqz v11, :cond_5

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    invoke-static {v10}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a(Lcom/qiniu/pili/droid/shortvideo/core/m$e;)Landroid/view/View;

    move-result-object v11

    instance-of v11, v11, Lcom/qiniu/pili/droid/shortvideo/PLTextView;

    if-eqz v11, :cond_6

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_6
    invoke-static {v10}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->a(Lcom/qiniu/pili/droid/shortvideo/core/m$e;)Landroid/view/View;

    move-result-object v10

    instance-of v10, v10, Lcom/qiniu/pili/droid/shortvideo/PLPaintView;

    if-eqz v10, :cond_4

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_7
    iget-wide v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpl-double v7, v10, v12

    if-nez v7, :cond_8

    const/4 v7, 0x0

    goto :goto_5

    :cond_8
    const/4 v7, 0x1

    :goto_5
    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    if-eqz v10, :cond_9

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    add-int/2addr v7, v10

    :cond_9
    iget v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->c:I

    if-nez v10, :cond_a

    const/4 v10, 0x0

    goto :goto_6

    :cond_a
    const/4 v10, 0x1

    :goto_6
    iget-object v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-nez v11, :cond_b

    const/4 v11, 0x0

    goto :goto_7

    :cond_b
    const/4 v11, 0x1

    :goto_7
    iget-object v12, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v12, :cond_c

    invoke-virtual {v12}, Lcom/qiniu/droid/shortvideo/r/c;->c()I

    move-result v12

    goto :goto_8

    :cond_c
    const/4 v12, 0x0

    :goto_8
    iget-wide v13, v0, Lcom/qiniu/pili/droid/shortvideo/core/m;->v:J

    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    if-nez v17, :cond_d

    goto :goto_9

    :cond_d
    const/4 v2, 0x1

    :goto_9
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v13, "operation_edit_image"

    invoke-virtual {v4, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_watermark"

    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_filter"

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_mv"

    invoke-virtual {v4, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_text"

    invoke-virtual {v4, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_paint"

    invoke-virtual {v4, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_speed"

    invoke-virtual {v4, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_rotate"

    invoke-virtual {v4, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_audio_mix"

    invoke-virtual {v4, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_edit_multi_audio_mix"

    invoke-virtual {v4, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "operation_trim_video"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "data_type"

    :try_start_1
    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v4

    :catch_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public a(D)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(DZ)V

    return-void
.end method

.method public a(DZ)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->J:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/u/k;->a(D)Z

    move-result v0

    const-string v1, "ShortVideoEditorCore"

    if-eqz v0, :cond_3

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "reset speedTimeRanges to null! "

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p3, p1, p2}, Lcom/qiniu/droid/shortvideo/r/b;->a(D)V

    :cond_2
    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "set speed to: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "only support multiple of 2 !!!"

    invoke-virtual {p1, v1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public a(FF)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setAudioMixVolume: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    invoke-direct {v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;)V

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->p:Z

    :goto_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p2}, Lcom/qiniu/droid/shortvideo/r/a;->a(F)V

    :cond_2
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p2, p1}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setAudioMixVolume -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(I)V
    .locals 7

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "seekTo +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;->a(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    int-to-long v3, p1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;->c()J

    move-result-wide v5

    add-long/2addr v3, v5

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    int-to-long v3, p1

    invoke-virtual {v0, v3, v4}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/c;->a(I)V

    :cond_2
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "seekTo -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(JJ)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setAudioMixFileRange: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {p3, v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    invoke-virtual {p3, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V

    iget-boolean p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Lcom/qiniu/droid/shortvideo/r/b;->a(I)V

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    invoke-virtual {p3, p1, p2}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setAudioMixFileRange -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/content/res/AssetFileDescriptor;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->N:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setAudioMixAsset +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c()V

    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/Object;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "setAudioMixAsset -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/view/View;JJ)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setViewTimeline +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setViewTimeline failed : view is null"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Landroid/view/View;)Lcom/qiniu/pili/droid/shortvideo/core/m$e;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->b(J)V

    invoke-virtual {p1, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/core/m$e;->c(J)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "set view start time : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " duration : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setViewTimeline failed : view is not find , it must be added first!"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setViewTimeline -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setDisplayMode :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->H:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "addGifWatermark +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "addGifWatermark -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->H:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "addImageView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Landroid/view/View;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "addImageView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 4

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->O:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "addMixAudioFile +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-nez v0, :cond_1

    new-instance v0, Lcom/qiniu/droid/shortvideo/r/c;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/r/c;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getFilepath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/c;->a()Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    move-result-object v0

    if-nez v0, :cond_4

    :try_start_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "no main audio file yet, create a default main audio file"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "create main audio file failed : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/c;->a(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    :goto_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "add mix audio file : the file path is "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getFilepath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "addMixAudioFile -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->M:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "addPaintView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Landroid/view/View;)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "addPaintView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->K:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "addTextView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Landroid/view/View;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "addTextView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    const-string v1, "ShortVideoEditorCore"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/qiniu/droid/shortvideo/r/b;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v2, "reset PLVideoEditSetting"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->isGifPreviewEnabled()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/b;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getDestFilepath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pl-edited-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".mp4"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->setDestFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->setDestFilepath(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->L:J

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "set PLVideoEditSetting success"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/b;->g()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->n()V

    :cond_2
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->N:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-void
.end method

.method public declared-synchronized a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 8

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string/jumbo v2, "save +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->e:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "unauthorized !"

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    if-eqz p1, :cond_1

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->j()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-nez v0, :cond_4

    if-nez p1, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->p:Z

    if-nez v0, :cond_4

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_4

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->j()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    if-nez v0, :cond_4

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->c:I

    if-nez v0, :cond_4

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoEditorCore"

    const-string v0, "no filter, mv, watermark, speed, mixed audio selected, text effect, rotation, and no external listener, return the original file."

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    if-eqz p1, :cond_3

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->n:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :cond_4
    :try_start_3
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getDestFilepath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->N:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->p:Z

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Z)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->c:I

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(I)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->g:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->j()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/c;->b()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Ljava/util/List;)V

    :cond_5
    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->w:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_6

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->v:J

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    mul-long v0, v0, v5

    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(JJ)V

    :cond_6
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->l()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->j()Z

    move-result v0

    if-nez v0, :cond_7

    if-nez p1, :cond_7

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    :cond_7
    new-instance v0, Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/d;->f()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/s/d;->h()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/d;->d()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/s/d;->e()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Ljava/lang/String;II)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/d;->g()Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/s/d;->c()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/util/Set;)V

    new-instance v6, Lcom/qiniu/pili/droid/shortvideo/core/m$a;

    invoke-direct {v6, p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/m;Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Lcom/qiniu/droid/shortvideo/s/d;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/s/d;->d()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    iget v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->F:I

    move v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(IIILcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    goto :goto_0

    :cond_8
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {p1, v6, p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V

    :cond_9
    :goto_0
    new-instance p1, Lcom/qiniu/pili/droid/shortvideo/core/m$b;

    invoke-direct {p1, p0}, Lcom/qiniu/pili/droid/shortvideo/core/m$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/m;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->b(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "ShortVideoEditorCore"

    const-string/jumbo v0, "save -"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->j:Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->I:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setWatermark +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "setWatermark -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->N:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "setAudioMixFile +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(Ljava/lang/Object;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "setAudioMixFile -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->c()V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->L:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setMVEffect mv file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mask file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->G:Ljava/lang/String;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->H:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->F:I

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->f(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->d(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->e(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->F:I

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {v0, p1, p2, v1, v3}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(II)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setMVEffect -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->R:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setFilter: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->I:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->J:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Z)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "setFilter -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->J:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->M:Ljava/util/List;

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->K:D

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "ShortVideoEditorCore"

    const-string/jumbo v1, "setSpeedTimeRanges : reset mSpeed to 1.0 "

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "muteOriginAudio + isMute: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    cmpl-float v1, v1, v0

    if-nez v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->k:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "origin audio has already muted!"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->r:F

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->t:F

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    invoke-virtual {p0, v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(FF)V

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->t:F

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->s:F

    invoke-virtual {p0, p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->a(FF)V

    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "muteOriginAudio -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string v2, "cancelSave +"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->C:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->h()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->u:Lcom/qiniu/pili/droid/shortvideo/core/q;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string v2, "cancelSave -"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public b(I)V
    .locals 4

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->P:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/k;->a(I)Z

    move-result v0

    const-string v1, "ShortVideoEditorCore"

    if-nez v0, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "rotate must be 0, (-)90, (-)180, (-)270"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->c:I

    if-ne v0, p1, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "already in target rotation !"

    invoke-virtual {p1, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->c:I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;->b(I)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->G:Ljava/lang/String;

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->H:Ljava/lang/String;

    iget v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/r/b;->a(II)V

    :cond_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->I:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget-boolean v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->J:Z

    invoke-virtual {v0, p1, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Ljava/lang/String;Z)V

    :cond_4
    return-void
.end method

.method public b(JJ)V
    .locals 4

    const-wide/16 v0, 0x0

    const-string v2, "ShortVideoEditorCore"

    cmp-long v3, p1, v0

    if-ltz v3, :cond_1

    cmp-long v0, p3, p1

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->v:J

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->w:J

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "set range to: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " duration: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr p3, p1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "beginMs must not smaller than 0, endMs must bigger than 0 and beginMs"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->H:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "removeGifWatermark +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removeGifWatermark -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLImageView;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "removeImageView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->d(Landroid/view/View;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removeImageView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "removeMixAudioFile +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/c;->b(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V

    :cond_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removeMixAudioFile -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLPaintView;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "removePaintView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->d(Landroid/view/View;)V

    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->b:I

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removePaintView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLTextView;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "removeTextView +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->d(Landroid/view/View;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "removeTextView -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "startPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->l:Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEditSetting;->getSourceFilepath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/r/b;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/b;->g()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->n()V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo p2, "startPlayback -"

    invoke-virtual {p1, v2, p2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "not set source filepath !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "not set PLVideoEditSetting !"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->I:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->P:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string/jumbo v2, "setAudioMixLooping"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a(Z)V

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->q:Z

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/r/a;->a(Z)V

    :cond_1
    return-void
.end method

.method public c()V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "clearAudioMix +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    const-wide/16 v3, 0x0

    invoke-direct {v1, v3, v4, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/r/a;->a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->o()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "clearAudioMix -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->H:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "updateGifWatermark +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/s/d;->c(Lcom/qiniu/pili/droid/shortvideo/PLGifWatermarkSetting;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v0, "updateGifWatermark -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->I:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->O:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    return-void
.end method

.method public c(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setPlaybackLoop: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Z)V

    return-void
.end method

.method public d()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->a()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public e()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->b()[Lcom/qiniu/pili/droid/shortvideo/PLBuiltinFilter;

    move-result-object v0

    return-object v0
.end method

.method public f()I
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoEditorCore"

    const-string v2, "getCurrentPosition"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->a()I

    move-result v0

    return v0
.end method

.method public g()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pausePlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->e()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->b(Z)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->k()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "pausePlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public h()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resumePlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->f()V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->m()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "resumePlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public i()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stopPlayback +"

    const-string v2, "ShortVideoEditorCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/b;->i()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->o()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->h:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "stopPlayback -"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->j:Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoPlayerListener;->onCompletion()V

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/c;->d()V

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->o:Z

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/a;->e()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/a;->d()V

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->e:Lcom/qiniu/droid/shortvideo/r/a;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->m:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;->c()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    :cond_3
    return-void
.end method

.method public onDrawFrame(IIIJ[F)I
    .locals 8

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->g:Ljava/lang/Object;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/qiniu/droid/shortvideo/n/d;->c()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->g:Ljava/lang/Object;

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v1, :cond_1

    move v2, p1

    move v3, p2

    move v4, p3

    move-wide v5, p4

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result v0

    if-lez v0, :cond_1

    move p1, v0

    :cond_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v1, :cond_2

    move v2, p1

    move v3, p2

    move v4, p3

    move-wide v5, p4

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onDrawFrame(IIIJ[F)I

    move-result p6

    if-lez p6, :cond_2

    move v1, p6

    goto :goto_0

    :cond_2
    move v1, p1

    :goto_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/s/d;->i()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/s/d;->a(II)V

    :cond_3
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->P:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    const-wide/16 p1, 0x3e8

    div-long v2, p4, p1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/r/b;->a()I

    move-result p1

    int-to-long v5, p1

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/qiniu/droid/shortvideo/s/d;->a(IJZJ)I

    move-result p1

    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->p()V

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->Q:Lcom/qiniu/droid/shortvideo/r/c;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/qiniu/droid/shortvideo/r/c;->a()Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p3}, Lcom/qiniu/droid/shortvideo/r/b;->d()F

    move-result p3

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getVolume()F

    move-result p4

    cmpl-float p3, p3, p4

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getVolume()F

    move-result p2

    invoke-virtual {p3, p2}, Lcom/qiniu/droid/shortvideo/r/b;->a(F)V

    :cond_4
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->B:Landroid/opengl/GLSurfaceView;

    new-instance p3, Lcom/qiniu/pili/droid/shortvideo/core/m$c;

    invoke-direct {p3, p0}, Lcom/qiniu/pili/droid/shortvideo/core/m$c;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/m;)V

    invoke-virtual {p2, p3}, Landroid/opengl/GLSurfaceView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return p1
.end method

.method public onSurfaceChanged(II)V
    .locals 1

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->z:I

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->A:I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceChanged(II)V

    :cond_1
    iget p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->D:I

    if-nez p1, :cond_2

    iget p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    if-eqz p2, :cond_3

    :cond_2
    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->d:Lcom/qiniu/droid/shortvideo/r/b;

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->E:I

    invoke-virtual {p2, p1, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(II)V

    :cond_3
    return-void
.end method

.method public onSurfaceCreated()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceCreated()V

    :cond_1
    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->k:Lcom/qiniu/pili/droid/shortvideo/PLEffectPlugin;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->f:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/d;->a()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->h:Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFilterListener;->onSurfaceDestroy()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m;->g:Ljava/lang/Object;

    return-void
.end method

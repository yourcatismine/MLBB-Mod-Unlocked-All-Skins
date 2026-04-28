.class public Lcom/qiniu/droid/shortvideo/d/c;
.super Ljava/lang/Object;
.source "ImageComposerSaver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/d/c$d;
    }
.end annotation


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/j/e;

.field private b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

.field private c:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

.field private d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

.field private e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field private f:D

.field private volatile g:Lcom/qiniu/droid/shortvideo/d/c$d;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->a:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/c;D)D
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->f:D

    return-wide p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/c;Lcom/qiniu/droid/shortvideo/d/c$d;)Lcom/qiniu/droid/shortvideo/d/c$d;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/c;Lcom/qiniu/pili/droid/shortvideo/muxer/b;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->c:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p1
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/d/c;->c()V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/droid/shortvideo/d/c;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/d/c;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->c:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->c()Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->c:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    :cond_0
    if-eqz p1, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/d/c$d;->d:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/d/c$d;->c:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    :goto_0
    sget-object p1, Lcom/qiniu/droid/shortvideo/d/c$c;->a:[I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/16 v0, 0x15

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->h:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    :goto_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/d/c$d;->a:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    return-void
.end method

.method static synthetic b(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    return-object p0
.end method

.method static synthetic c(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/d/c$d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    return-object p0
.end method

.method private c()V
    .locals 1

    new-instance v0, Lcom/qiniu/droid/shortvideo/d/c$b;

    invoke-direct {v0, p0}, Lcom/qiniu/droid/shortvideo/d/c$b;-><init>(Lcom/qiniu/droid/shortvideo/d/c;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic d(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->c:Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    return-object p0
.end method

.method static synthetic e(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/j/e;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->a:Lcom/qiniu/droid/shortvideo/j/e;

    return-object p0
.end method

.method static synthetic f(Lcom/qiniu/droid/shortvideo/d/c;)D
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->f:D

    return-wide v0
.end method

.method static synthetic g(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    return-object p0
.end method

.method static synthetic h(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/droid/shortvideo/d/c;->b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->e:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->e()Z

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/j/e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->a:Lcom/qiniu/droid/shortvideo/j/e;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 2

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object p3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/b;->g0:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {p3, v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result p3

    if-nez p3, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->e:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    const/16 p2, 0x8

    invoke-interface {p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    return-void

    :cond_0
    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->a:Lcom/qiniu/droid/shortvideo/d/c$d;

    if-eq p3, v0, :cond_1

    return-void

    :cond_1
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->f:D

    sget-object p3, Lcom/qiniu/droid/shortvideo/d/c$d;->b:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/d/c;->g:Lcom/qiniu/droid/shortvideo/d/c$d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/d/c;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/d/c;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-virtual {p2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result p2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v0

    invoke-virtual {p3, p2, v0}, Lcom/qiniu/droid/shortvideo/j/e;->a(II)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->h:Ljava/lang/String;

    new-instance p2, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/d/c;->d:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    invoke-direct {p2, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/d/c;->b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    new-instance p3, Lcom/qiniu/droid/shortvideo/d/c$a;

    invoke-direct {p3, p0, p1}, Lcom/qiniu/droid/shortvideo/d/c$a;-><init>(Lcom/qiniu/droid/shortvideo/d/c;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c;->b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->d()Z

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c;->b:Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->e()Z

    :cond_0
    return-void
.end method

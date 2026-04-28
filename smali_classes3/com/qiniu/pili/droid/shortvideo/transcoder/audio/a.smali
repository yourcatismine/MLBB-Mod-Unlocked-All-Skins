.class public Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;
.super Ljava/lang/Object;
.source "AudioEditSetting.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Landroid/content/res/AssetFileDescriptor;

.field private c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

.field private d:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

.field private e:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->e:Z

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;-><init>(FF)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->d:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    return-void
.end method


# virtual methods
.method public a()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    return-object v0
.end method

.method public a(I)V
    .locals 0

    return-void
.end method

.method public a(Landroid/content/res/AssetFileDescriptor;)V
    .locals 5

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b:Landroid/content/res/AssetFileDescriptor;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a:Ljava/lang/String;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->d:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 5

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b:Landroid/content/res/AssetFileDescriptor;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->b(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;-><init>(JJ)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->c:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/d;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->e:Z

    return-void
.end method

.method public b()Landroid/content/res/AssetFileDescriptor;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b:Landroid/content/res/AssetFileDescriptor;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public d()Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->d:Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;

    return-object v0
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->b:Landroid/content/res/AssetFileDescriptor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public f()Z
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/a;->e:Z

    return v0
.end method

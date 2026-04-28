.class public Lcom/bytedance/android/alog/Alog$b;
.super Ljava/lang/Object;
.source "Alog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/alog/Alog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:I

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private h:I

.field private i:Ljava/lang/String;

.field private j:I

.field private k:I

.field private l:Ljava/lang/String;

.field private m:I

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private r:I

.field private s:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->b:I

    iput-boolean v0, p0, Lcom/bytedance/android/alog/Alog$b;->c:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    const/high16 v1, 0x200000

    iput v1, p0, Lcom/bytedance/android/alog/Alog$b;->f:I

    const/high16 v1, 0x1400000

    iput v1, p0, Lcom/bytedance/android/alog/Alog$b;->g:I

    const/4 v1, 0x7

    iput v1, p0, Lcom/bytedance/android/alog/Alog$b;->h:I

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog$b;->i:Ljava/lang/String;

    const/high16 v1, 0x10000

    iput v1, p0, Lcom/bytedance/android/alog/Alog$b;->j:I

    const/high16 v1, 0x30000

    iput v1, p0, Lcom/bytedance/android/alog/Alog$b;->k:I

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog$b;->l:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->a()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->m:I

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->b()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->n:I

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->c()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->o:I

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->d()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->p:I

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->e()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->q:I

    invoke-static {}, Lcom/bytedance/android/alog/Alog;->f()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/alog/Alog$b;->r:I

    const-string v0, "b012e20c9aab1cb5257aca2069cb79a9339b3a2224f771c78d64972137936eaf0b2f7ebd8d46c2607e1d7fe7723d40b147b8ecfa8fe2eaeee05210c75822381a"

    iput-object v0, p0, Lcom/bytedance/android/alog/Alog$b;->s:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/android/alog/Alog;
    .locals 23

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "default"

    iput-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    :cond_0
    invoke-static {}, Lcom/bytedance/android/alog/Alog;->g()Ljava/util/ArrayList;

    move-result-object v2

    monitor-enter v2

    :try_start_0
    invoke-static {}, Lcom/bytedance/android/alog/Alog;->g()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v5, v1, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    monitor-exit v2

    return-object v4

    :cond_2
    invoke-static {}, Lcom/bytedance/android/alog/Alog;->g()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v3, v1, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    if-nez v0, :cond_4

    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/alog"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/alog"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    :cond_4
    :goto_0
    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->i:Ljava/lang/String;

    if-nez v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/alog"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->i:Ljava/lang/String;

    :cond_5
    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->l:Ljava/lang/String;

    if-nez v0, :cond_6

    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/android/alog/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->l:Ljava/lang/String;

    :cond_6
    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->j:I

    const/16 v2, 0x1000

    div-int/2addr v0, v2

    mul-int/lit16 v0, v0, 0x1000

    iput v0, v1, Lcom/bytedance/android/alog/Alog$b;->j:I

    iget v3, v1, Lcom/bytedance/android/alog/Alog$b;->k:I

    div-int/2addr v3, v2

    mul-int/lit16 v3, v3, 0x1000

    iput v3, v1, Lcom/bytedance/android/alog/Alog$b;->k:I

    if-ge v0, v2, :cond_7

    iput v2, v1, Lcom/bytedance/android/alog/Alog$b;->j:I

    :cond_7
    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->j:I

    mul-int/lit8 v2, v0, 0x2

    if-ge v3, v2, :cond_8

    mul-int/lit8 v0, v0, 0x2

    iput v0, v1, Lcom/bytedance/android/alog/Alog$b;->k:I

    :cond_8
    new-instance v0, Lcom/bytedance/android/alog/Alog;

    move-object v2, v0

    iget-object v3, v1, Lcom/bytedance/android/alog/Alog$b;->a:Landroid/content/Context;

    iget v4, v1, Lcom/bytedance/android/alog/Alog$b;->b:I

    iget-boolean v5, v1, Lcom/bytedance/android/alog/Alog$b;->c:Z

    iget-object v6, v1, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    iget-object v7, v1, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    iget v8, v1, Lcom/bytedance/android/alog/Alog$b;->f:I

    iget v9, v1, Lcom/bytedance/android/alog/Alog$b;->g:I

    iget v10, v1, Lcom/bytedance/android/alog/Alog$b;->h:I

    iget-object v11, v1, Lcom/bytedance/android/alog/Alog$b;->i:Ljava/lang/String;

    iget v12, v1, Lcom/bytedance/android/alog/Alog$b;->j:I

    iget v13, v1, Lcom/bytedance/android/alog/Alog$b;->k:I

    iget-object v14, v1, Lcom/bytedance/android/alog/Alog$b;->l:Ljava/lang/String;

    iget v15, v1, Lcom/bytedance/android/alog/Alog$b;->m:I

    move-object/from16 v22, v0

    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->n:I

    move/from16 v16, v0

    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->o:I

    move/from16 v17, v0

    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->p:I

    move/from16 v18, v0

    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->q:I

    move/from16 v19, v0

    iget v0, v1, Lcom/bytedance/android/alog/Alog$b;->r:I

    move/from16 v20, v0

    iget-object v0, v1, Lcom/bytedance/android/alog/Alog$b;->s:Ljava/lang/String;

    move-object/from16 v21, v0

    invoke-direct/range {v2 .. v21}, Lcom/bytedance/android/alog/Alog;-><init>(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)V

    return-object v22

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public setAppVersion(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->l:Ljava/lang/String;

    return-object p0
.end method

.method public setAsymCrypt(Lcom/bytedance/android/alog/Alog$a;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$a;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->r:I

    return-object p0
.end method

.method public setCacheFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->i:Ljava/lang/String;

    return-object p0
.end method

.method public setCacheFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->j:I

    return-object p0
.end method

.method public setCacheFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->k:I

    return-object p0
.end method

.method public setCompress(Lcom/bytedance/android/alog/Alog$c;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$c;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->p:I

    return-object p0
.end method

.method public setInstanceName(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->d:Ljava/lang/String;

    :cond_2
    return-object p0
.end method

.method public setLevel(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->b:I

    return-object p0
.end method

.method public setLogFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->e:Ljava/lang/String;

    return-object p0
.end method

.method public setLogFileExpDays(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->h:I

    return-object p0
.end method

.method public setLogFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->f:I

    return-object p0
.end method

.method public setLogFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->g:I

    return-object p0
.end method

.method public setMode(Lcom/bytedance/android/alog/Alog$d;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$d;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->m:I

    return-object p0
.end method

.method public setPrefixFormat(Lcom/bytedance/android/alog/Alog$e;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$e;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->o:I

    return-object p0
.end method

.method public setServerPublicKey(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$b;->s:Ljava/lang/String;

    return-object p0
.end method

.method public setSymCrypt(Lcom/bytedance/android/alog/Alog$f;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$f;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->q:I

    return-object p0
.end method

.method public setSyslog(Z)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/android/alog/Alog$b;->c:Z

    return-object p0
.end method

.method public setTimeFormat(Lcom/bytedance/android/alog/Alog$g;)Lcom/bytedance/android/alog/Alog$b;
    .locals 0

    invoke-virtual {p1}, Lcom/bytedance/android/alog/Alog$g;->a()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/alog/Alog$b;->n:I

    return-object p0
.end method

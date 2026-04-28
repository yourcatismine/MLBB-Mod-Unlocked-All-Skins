.class public Lcom/ss/android/agilelogger/b$a;
.super Ljava/lang/Object;
.source "ALogConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/agilelogger/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:I

.field private c:I

.field private d:I

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:Z

.field private i:I

.field private j:Ljava/lang/String;

.field private k:Z

.field private l:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xe

    iput v0, p0, Lcom/ss/android/agilelogger/b$a;->b:I

    const/high16 v0, 0x1400000

    iput v0, p0, Lcom/ss/android/agilelogger/b$a;->c:I

    const/high16 v0, 0x200000

    iput v0, p0, Lcom/ss/android/agilelogger/b$a;->d:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/android/agilelogger/b$a;->g:Z

    iput-boolean v0, p0, Lcom/ss/android/agilelogger/b$a;->h:Z

    const/4 v1, 0x3

    iput v1, p0, Lcom/ss/android/agilelogger/b$a;->i:I

    const-string v1, "fecbb32b759120b672045f74edc41d159b6a426ffc863b9e0be9ad4be12824546f549959b838993a430344f15197221e87bd362298814c75f5068148b980306f"

    iput-object v1, p0, Lcom/ss/android/agilelogger/b$a;->j:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/ss/android/agilelogger/b$a;->k:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/agilelogger/b$a;->l:Z

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/ss/android/agilelogger/b$a;->a:Landroid/content/Context;

    return-void

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "context must not be null"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public build()Lcom/ss/android/agilelogger/b;
    .locals 2

    new-instance v0, Lcom/ss/android/agilelogger/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ss/android/agilelogger/b;-><init>(Lcom/ss/android/agilelogger/b$1;)V

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setContext(Landroid/content/Context;)V

    iget v1, p0, Lcom/ss/android/agilelogger/b$a;->b:I

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setLogFileExpDays(I)V

    iget v1, p0, Lcom/ss/android/agilelogger/b$a;->c:I

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setMaxDirSize(I)V

    iget v1, p0, Lcom/ss/android/agilelogger/b$a;->d:I

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setPerSize(I)V

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->e:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/agilelogger/utils/a;->getBufferDirPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->e:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setBufferDirPath(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/agilelogger/utils/a;->getDefaultLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->f:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setLogDirPath(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/ss/android/agilelogger/b$a;->g:Z

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setCompress(Z)V

    iget-boolean v1, p0, Lcom/ss/android/agilelogger/b$a;->h:Z

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setEncrypt(Z)V

    iget v1, p0, Lcom/ss/android/agilelogger/b$a;->i:I

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setLevel(I)V

    iget-object v1, p0, Lcom/ss/android/agilelogger/b$a;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setPubKey(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/ss/android/agilelogger/b$a;->k:Z

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setMainThreadSpeedUp(Z)V

    iget-boolean v1, p0, Lcom/ss/android/agilelogger/b$a;->l:Z

    invoke-virtual {v0, v1}, Lcom/ss/android/agilelogger/b;->setOffloadMainThreadWrite(Z)V

    return-object v0
.end method

.method public setBufferDirPath(Ljava/lang/String;)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b$a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public setCompress(Z)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b$a;->g:Z

    return-object p0
.end method

.method public setEncrypt(Z)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b$a;->h:Z

    return-object p0
.end method

.method public setLevel(I)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b$a;->i:I

    return-object p0
.end method

.method public setLogDirPath(Ljava/lang/String;)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b$a;->f:Ljava/lang/String;

    return-object p0
.end method

.method public setLogFileExpDays(I)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b$a;->b:I

    return-object p0
.end method

.method public setMainThreadSpeedUp(Z)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b$a;->k:Z

    return-object p0
.end method

.method public setMaxDirSize(I)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b$a;->c:I

    return-object p0
.end method

.method public setOffloadMainThreadWrite(Z)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b$a;->l:Z

    return-object p0
.end method

.method public setPerSize(I)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b$a;->d:I

    return-object p0
.end method

.method public setPubKey(Ljava/lang/String;)Lcom/ss/android/agilelogger/b$a;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b$a;->j:Ljava/lang/String;

    return-object p0
.end method

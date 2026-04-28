.class public Lcom/ss/android/agilelogger/b;
.super Ljava/lang/Object;
.source "ALogConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/agilelogger/b$a;
    }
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
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ss/android/agilelogger/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/agilelogger/b;-><init>()V

    return-void
.end method


# virtual methods
.method public getBufferDirPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/b;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/b;->a:Landroid/content/Context;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/ss/android/agilelogger/b;->i:I

    return v0
.end method

.method public getLogDirPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/b;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getLogFileExpDays()I
    .locals 1

    iget v0, p0, Lcom/ss/android/agilelogger/b;->b:I

    return v0
.end method

.method public getMaxDirSize()I
    .locals 1

    iget v0, p0, Lcom/ss/android/agilelogger/b;->c:I

    return v0
.end method

.method public getPerSize()I
    .locals 1

    iget v0, p0, Lcom/ss/android/agilelogger/b;->d:I

    return v0
.end method

.method public getPubKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/agilelogger/b;->j:Ljava/lang/String;

    return-object v0
.end method

.method public isCompress()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/agilelogger/b;->g:Z

    return v0
.end method

.method public isEncrypt()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/agilelogger/b;->h:Z

    return v0
.end method

.method public isMainThreadSpeedUp()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/agilelogger/b;->k:Z

    return v0
.end method

.method public isOffloadMainThreadWrite()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/agilelogger/b;->l:Z

    return v0
.end method

.method public setBufferDirPath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b;->e:Ljava/lang/String;

    return-void
.end method

.method public setCompress(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b;->g:Z

    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b;->a:Landroid/content/Context;

    return-void
.end method

.method public setEncrypt(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b;->h:Z

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b;->i:I

    return-void
.end method

.method public setLogDirPath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b;->f:Ljava/lang/String;

    return-void
.end method

.method public setLogFileExpDays(I)V
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b;->b:I

    return-void
.end method

.method public setMainThreadSpeedUp(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b;->k:Z

    return-void
.end method

.method public setMaxDirSize(I)V
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b;->c:I

    return-void
.end method

.method public setOffloadMainThreadWrite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/agilelogger/b;->l:Z

    return-void
.end method

.method public setPerSize(I)V
    .locals 0

    iput p1, p0, Lcom/ss/android/agilelogger/b;->d:I

    return-void
.end method

.method public setPubKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/agilelogger/b;->j:Ljava/lang/String;

    return-void
.end method

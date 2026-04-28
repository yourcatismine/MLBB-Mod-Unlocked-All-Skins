.class public Lcom/bytedance/ttgame/glog/api/GLogConfig;
.super Ljava/lang/Object;
.source "GLogConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private debug:Z

.field private enableI18n:Z

.field private encrypt:Z

.field private level:I

.field private logDirPath:Ljava/lang/String;

.field private pubKey:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/ttgame/glog/api/GLogConfig$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/ttgame/glog/api/GLogConfig;-><init>()V

    return-void
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->level:I

    return v0
.end method

.method public getLogDirPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->logDirPath:Ljava/lang/String;

    return-object v0
.end method

.method public getPubKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->pubKey:Ljava/lang/String;

    return-object v0
.end method

.method public isDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->debug:Z

    return v0
.end method

.method public isEnableI18n()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->enableI18n:Z

    return v0
.end method

.method public isEncrypt()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->encrypt:Z

    return v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->context:Landroid/content/Context;

    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->debug:Z

    return-void
.end method

.method public setEnableI18n(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->enableI18n:Z

    return-void
.end method

.method public setEncrypt(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->encrypt:Z

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->level:I

    return-void
.end method

.method public setLogDirPath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->logDirPath:Ljava/lang/String;

    return-void
.end method

.method public setPubKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig;->pubKey:Ljava/lang/String;

    return-void
.end method

.class public Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
.super Ljava/lang/Object;
.source "GLogConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/glog/api/GLogConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->encrypt:Z

    const/4 v1, 0x3

    iput v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->level:I

    const-string v1, "fecbb32b759120b672045f74edc41d159b6a426ffc863b9e0be9ad4be12824546f549959b838993a430344f15197221e87bd362298814c75f5068148b980306f"

    iput-object v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->pubKey:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->debug:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->enableI18n:Z

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->context:Landroid/content/Context;

    return-void

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "context must not be null"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public build()Lcom/bytedance/ttgame/glog/api/GLogConfig;
    .locals 2

    new-instance v0, Lcom/bytedance/ttgame/glog/api/GLogConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;-><init>(Lcom/bytedance/ttgame/glog/api/GLogConfig$1;)V

    iget-object v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setContext(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->logDirPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setLogDirPath(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->encrypt:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setEncrypt(Z)V

    iget v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->level:I

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setLevel(I)V

    iget-object v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->pubKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setPubKey(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->debug:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setDebug(Z)V

    iget-boolean v1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->enableI18n:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig;->setEnableI18n(Z)V

    return-object v0
.end method

.method public setDebug(Z)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->debug:Z

    return-object p0
.end method

.method public setEnableI18n(Z)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->enableI18n:Z

    return-object p0
.end method

.method public setEncrypt(Z)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->encrypt:Z

    return-object p0
.end method

.method public setLevel(I)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->level:I

    return-object p0
.end method

.method public setLogDirPath(Ljava/lang/String;)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->logDirPath:Ljava/lang/String;

    return-object p0
.end method

.method public setPubKey(Ljava/lang/String;)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->pubKey:Ljava/lang/String;

    return-object p0
.end method

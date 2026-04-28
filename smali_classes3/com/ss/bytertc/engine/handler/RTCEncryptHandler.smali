.class public Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;
.super Ljava/lang/Object;
.source "RTCEncryptHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcEngineEncryptHandler"


# instance fields
.field private mCustomizeEncryptHandler:Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;->mCustomizeEncryptHandler:Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;

    return-void
.end method


# virtual methods
.method public onDecryptData([B)[B
    .locals 4

    const-string v0, "onDecryptData..."

    const-string v1, "RtcEngineEncryptHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;->mCustomizeEncryptHandler:Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;

    if-eqz v2, :cond_0

    invoke-interface {v2, p1}, Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;->onDecryptData([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDecryptData callback catch exception.\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public onEncryptData([B)[B
    .locals 4

    const-string v0, "onEncryptData..."

    const-string v1, "RtcEngineEncryptHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;->mCustomizeEncryptHandler:Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;

    if-eqz v2, :cond_0

    invoke-interface {v2, p1}, Lcom/ss/bytertc/engine/handler/IRTCEncryptionHandler;->onEncryptData([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onEncryptData callback catch exception.\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

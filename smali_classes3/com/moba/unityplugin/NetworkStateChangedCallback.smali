.class public Lcom/moba/unityplugin/NetworkStateChangedCallback;
.super Ljava/lang/Object;
.source "NetworkStateChangedCallback.java"

# interfaces
.implements Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkStateChangedCallback"


# instance fields
.field private mGameObjectName:Ljava/lang/String;

.field private mMethodName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mGameObjectName:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mMethodName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public GetGameObjectName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method public GetMethodName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mMethodName:Ljava/lang/String;

    return-object v0
.end method

.method public OnNotify()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mMethodName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnNotify, gameObjectName: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", methodName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mMethodName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStateChangedCallback"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mGameObjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/unityplugin/NetworkStateChangedCallback;->mMethodName:Ljava/lang/String;

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

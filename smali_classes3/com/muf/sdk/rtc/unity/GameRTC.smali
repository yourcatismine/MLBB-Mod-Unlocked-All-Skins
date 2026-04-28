.class public Lcom/muf/sdk/rtc/unity/GameRTC;
.super Ljava/lang/Object;
.source "GameRTC.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GameRTC"


# instance fields
.field private callbackGameObject:Ljava/lang/String;

.field private callbackMethod:Ljava/lang/String;

.field private rtc:Lcom/muf/sdk/rtc/GameRTC;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->callbackGameObject:Ljava/lang/String;

    iput-object p4, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->callbackMethod:Ljava/lang/String;

    new-instance p3, Lcom/muf/sdk/rtc/GameRTC;

    new-instance p4, Lcom/muf/sdk/rtc/unity/GameRTC$1;

    invoke-direct {p4, p0}, Lcom/muf/sdk/rtc/unity/GameRTC$1;-><init>(Lcom/muf/sdk/rtc/unity/GameRTC;)V

    invoke-direct {p3, p1, p2, p4}, Lcom/muf/sdk/rtc/GameRTC;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/muf/sdk/rtc/GameRTCEventHandler;)V

    iput-object p3, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    return-void
.end method

.method static synthetic access$000(Lcom/muf/sdk/rtc/unity/GameRTC;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/muf/sdk/rtc/unity/GameRTC;->sendUnityMessage(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getJsonFromHashMap, JsonParse Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GameRTC"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    :goto_0
    if-nez p0, :cond_0

    const-string/jumbo p0, "{}"

    :cond_0
    return-object p0
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    if-nez p2, :cond_0

    const-string/jumbo p2, "{}"

    :cond_0
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "UnitySendMessage"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "sendMessage, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GameRTC"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/muf/sdk/rtc/unity/GameRTC;->getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/rtc/unity/GameRTC;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private sendUnityMessage(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "result"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "data"

    invoke-static {p2}, Lcom/muf/sdk/rtc/unity/GameRTC;->getJsonFromHashMap(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->callbackGameObject:Ljava/lang/String;

    iget-object p2, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->callbackMethod:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/muf/sdk/rtc/unity/GameRTC;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public destroyEngine()V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0}, Lcom/muf/sdk/rtc/GameRTC;->destroyEngine()V

    return-void
.end method

.method public enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTC;->enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableAudioSend(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTC;->enableAudioSend(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableMicrophone(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTC;->enableMicrophone(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public enableRequestAudioFocus(Z)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->enableRequestAudioFocus(Z)V

    return-void
.end method

.method public enableSpeakerphone(Ljava/lang/String;Z)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTC;->enableSpeakerphone(Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZII)I
    .locals 9

    move-object v0, p0

    iget-object v1, v0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lcom/muf/sdk/rtc/GameRTC;->joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZI)I

    move-result v1

    return v1
.end method

.method public leaveRoom(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->leaveRoom(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setAudioProfile(I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setAudioProfile(I)V

    return-void
.end method

.method public setAudioScenario(I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setAudioScenario(I)V

    return-void
.end method

.method public setPlaybackVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setPlaybackVolume(I)I

    move-result p1

    return p1
.end method

.method public setRecordingVolume(I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setRecordingVolume(I)I

    move-result p1

    return p1
.end method

.method public setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTC;->setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public setVoiceChangerType(I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setVoiceChangerType(I)V

    return-void
.end method

.method public setVoiceReverbType(I)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1}, Lcom/muf/sdk/rtc/GameRTC;->setVoiceReverbType(I)V

    return-void
.end method

.method public updateOrientation(Ljava/lang/String;FFFFFFFFF)I
    .locals 12

    move-object v0, p0

    iget-object v1, v0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, Lcom/muf/sdk/rtc/GameRTC;->updateOrientation(Ljava/lang/String;FFFFFFFFF)I

    move-result v1

    return v1
.end method

.method public updatePosition(Ljava/lang/String;III)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/muf/sdk/rtc/GameRTC;->updatePosition(Ljava/lang/String;III)I

    move-result p1

    return p1
.end method

.method public updateReceiveRange(Ljava/lang/String;II)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2, p3}, Lcom/muf/sdk/rtc/GameRTC;->updateReceiveRange(Ljava/lang/String;II)I

    move-result p1

    return p1
.end method

.method public updateToken(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/rtc/unity/GameRTC;->rtc:Lcom/muf/sdk/rtc/GameRTC;

    invoke-virtual {v0, p1, p2}, Lcom/muf/sdk/rtc/GameRTC;->updateToken(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.class public Lcom/ss/bytertc/engine/RTCRoom;
.super Lcom/ss/bytertc/engine/IRTCRoom;
.source "RTCRoom.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcRoom"


# instance fields
.field private mEnableTranscode:Z

.field private mLiveJniObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

.field private mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

.field private mLiveTranscodingObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

.field private mNativeRtcRoom:J

.field private mNativeRtcRoomEventHandler:J

.field private mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

.field private mRoom:Ljava/lang/String;

.field private mRtcEngine:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mRtcRoomEventHandler:Lcom/ss/bytertc/engine/handler/RTCRoomEventHandler;

.field private mRtcRoomHandler:Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;

.field private mUser:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JLcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/IRTCRoom;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mEnableTranscode:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoomEventHandler:J

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    iput-wide p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    iput-object p1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRoom:Ljava/lang/String;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRtcEngine:Ljava/lang/ref/WeakReference;

    new-instance p1, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    invoke-direct {p1}, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveJniObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 6

    const-string v0, "Destroy "

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string v0, "native rtcroom is invalid, Destroy failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeDestory(J)V

    iput-wide v4, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoomEventHandler:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeReleaseRTCRoomEventHandler(J)V

    iput-wide v4, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoomEventHandler:J

    return-void
.end method

.method public enableSubscribeLocalStream(Z)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableSubscribeLocalStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, EnableSubscribeLocalStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeEnableSubscribeLocalStream(JZ)V

    return-void
.end method

.method public getRtcRoomHandler()Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRtcRoomHandler:Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;

    return-object v0
.end method

.method public getmRoom()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRoom:Ljava/lang/String;

    return-object v0
.end method

.method public getmUser()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mUser:Ljava/lang/String;

    return-object v0
.end method

.method public joinRoom(Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/MultiRoomConfig;)I
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "joinRoom with token: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",room"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRoom:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and uid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-string p1, "native room is invalid, joinRoom failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x3

    return p1

    :cond_1
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mUser:Ljava/lang/String;

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeJoinRoomWithRoomConfig(JLjava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/MultiRoomConfig;)I

    move-result p1

    return p1
.end method

.method public joinRoom(Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "joinRoom with token: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",room"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRoom:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and uid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-string p1, "native room is invalid, joinRoom failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mUser:Ljava/lang/String;

    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x2

    const/4 v2, 0x1

    if-eq p3, v2, :cond_5

    const/4 v3, 0x3

    if-eq p3, v0, :cond_4

    const/4 v0, 0x0

    if-eq p3, v3, :cond_5

    const/4 v3, 0x4

    if-eq p3, v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const/4 v0, 0x3

    :cond_5
    :goto_1
    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v2, v3, p1, p2, v0}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeJoinRoom(JLjava/lang/String;Lcom/ss/bytertc/engine/UserInfo;I)I

    const-string p1, "joinroom is up"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6
    :goto_2
    const-string/jumbo p1, "userInfo is null"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public leaveRoom()V
    .locals 6

    const-string v0, "leaveChannel"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string v0, "native rtcroom is invalid, leaveChannel failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRoom:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mUser:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeLeaveRoom(J)V

    return-void
.end method

.method public muteAllRemoteAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 6

    const-string v0, "muteAllRemoteAudio..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, MuteAllRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeMuteAllRemoteAudio(JI)V

    return-void
.end method

.method public muteAllRemoteVideo(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 6

    sget-object v0, Lcom/ss/bytertc/engine/data/MuteState;->MUTE_STATE_ON:Lcom/ss/bytertc/engine/data/MuteState;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "muteAllRemoteVideoStreams ,is muted:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-string p1, "native rtcroom is invalid, MuteAllRemoteVideoStreams failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeMuteAllRemoteVideo(JI)V

    return-void
.end method

.method public muteRemoteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 6

    const-string v0, "MuteRemoteAudio..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, MuteRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p2

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeMuteRemoteAudio(JLjava/lang/String;I)V

    return-void
.end method

.method public muteRemoteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 6

    sget-object v0, Lcom/ss/bytertc/engine/data/MuteState;->MUTE_STATE_ON:Lcom/ss/bytertc/engine/data/MuteState;

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "muteRemoteVideoStream, uid: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,is muted:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-string p1, "native rtcroom is invalid, MuteRemoteVideoStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p2

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeMuteRemoteVideo(JLjava/lang/String;I)V

    return-void
.end method

.method public pauseAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
    .locals 6

    const-string v0, "pauseAllSubscribedStream..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, pauseAllSubscribedStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    :cond_3
    :goto_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativePauseAllSubscribedStream(JI)V

    return-void
.end method

.method public pauseForwardStreamToAllRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "RtcRoom"

    const-string v1, "native rtcroom is invalid, pauseForwardStreamToAllRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseForwardStreamToAllRooms(J)I

    return-void
.end method

.method public publish()V
    .locals 6

    const-string v0, "Publish"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string v0, "native rtcroom is invalid, Publish failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativePublish(J)V

    return-void
.end method

.method public publishScreen()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "RtcRoom"

    const-string v1, "native rtcroom is invalid, publishScreen failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativePublishScreen(J)V

    return-void
.end method

.method public publishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    const-string v0, "publishScreen"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, publishScreen failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativePublishScreenWithMediaStreamType(JI)V

    return-void
.end method

.method public publishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    const-string v0, "publishStream"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, publishStream failed.\""

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativePublishStream(JI)V

    return-void
.end method

.method public resumeAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
    .locals 6

    const-string/jumbo v0, "resumeAllSubscribedStream..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, resumeAllSubscribedStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    :cond_3
    :goto_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeResumeAllSubscribedStream(JI)V

    return-void
.end method

.method public resumeForwardStreamToAllRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "RtcRoom"

    const-string v1, "native rtcroom is invalid, resumeForwardStreamToAllRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeForwardStreamToAllRooms(J)I

    return-void
.end method

.method public sendRoomBinaryMessage([B)V
    .locals 6

    const-string v0, "SendRoomBinaryMessage "

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SendRoomBinaryMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSendRoomBinaryMessage(J[B)V

    return-void
.end method

.method public sendRoomMessage(Ljava/lang/String;)V
    .locals 6

    const-string v0, "SendRoomMessage "

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SendRoomMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSendRoomMessage(JLjava/lang/String;)V

    return-void
.end method

.method public sendUserBinaryMessage(Ljava/lang/String;[B)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SendUserBinaryMessage. uid : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", message length:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SendUserBinaryMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSendUserBinaryMessage(JLjava/lang/String;[B)V

    return-void
.end method

.method public sendUserMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SendUserMessage. uid : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", message"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SendUserMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSendUserMessage(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAudioVolumeIndicationInterval(I)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAudioVolumeIndicationInterval voiderval: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, setAudioVolumeIndicationInterval failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetAudioVolumeIndicationInterval(JI)V

    return-void
.end method

.method public setAutoSubscribe(Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;)V
    .locals 6

    const-string v0, "SetAutoSubscribe "

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SetAutoSubscribe failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;->value()I

    move-result p1

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;->value()I

    move-result p2

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetAutoSubscribe(JII)V

    return-void
.end method

.method public setCustomUserRole(Ljava/lang/String;)V
    .locals 6

    const-string v0, "SetCustomUserRole "

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SetCustomUserRole failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetCustomUserRole(JLjava/lang/String;)V

    return-void
.end method

.method public setRTCRoomEventHandler(Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;)V
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "RtcRoom"

    const-string v0, "native room is invalid, setRTCRoomEventHandler failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRtcRoomHandler:Lcom/ss/bytertc/engine/handler/IRTCRoomEventHandler;

    new-instance p1, Lcom/ss/bytertc/engine/handler/RTCRoomEventHandler;

    invoke-direct {p1, p0}, Lcom/ss/bytertc/engine/handler/RTCRoomEventHandler;-><init>(Lcom/ss/bytertc/engine/RTCRoom;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mRtcRoomEventHandler:Lcom/ss/bytertc/engine/handler/RTCRoomEventHandler;

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoomEventHandler:J

    iget-wide v4, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v4, v5, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetRTCRoomEventHandler(JLcom/ss/bytertc/engine/handler/RTCRoomEventHandler;)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoomEventHandler:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_1

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeReleaseRTCRoomEventHandler(J)V

    :cond_1
    return-void
.end method

.method public setRemoteAudioPlaybackVolume(Ljava/lang/String;I)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setRemoteAudioPlaybackVolume uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", volume: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, setRemoteAudioPlaybackVolume failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;I)V

    return-void
.end method

.method public setRemoteVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)V
    .locals 9

    const-string v0, "SetupRemoteVideo..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, SetupRemoteVideo failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v5

    iget-object v6, p3, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iget v7, p3, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iget v8, p3, Lcom/ss/bytertc/engine/VideoCanvas;->background_color:I

    move-object v4, p1

    invoke-static/range {v2 .. v8}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteVideoCanvas(JLjava/lang/String;ILandroid/view/View;II)I

    return-void
.end method

.method public setRemoteVideoConfig(Ljava/lang/String;Lcom/ss/bytertc/engine/data/RemoteVideoConfig;)V
    .locals 8

    const-string/jumbo v0, "setRemoteVideoConfig"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid,setRemoteVideoConfig failed.\""

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getWidth()I

    move-result v5

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getHeight()I

    move-result v6

    iget-object p2, p2, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->frameRateRation:Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->value()I

    move-result v7

    move-object v4, p1

    invoke-static/range {v2 .. v7}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetRemoteVideoConfig(JLjava/lang/String;III)V

    return-void
.end method

.method public setUserRole(Lcom/ss/bytertc/engine/RTCEngine$ClientRole;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setClientRole. role : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, setClientRole failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v0, :cond_1

    if-eq p1, v1, :cond_2

    :cond_1
    const/4 v0, 0x2

    :cond_2
    iget-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetUserRole(JI)V

    return-void
.end method

.method public setUserVisibility(Z)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setUserVisibility. enable : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native engine is invalid, setUserVisibility failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSetUserVisibility(JZ)V

    return-void
.end method

.method public startForwardStreamToRooms(Ljava/util/List;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/data/ForwardStreamInfo;",
            ">;)I"
        }
    .end annotation

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "RtcRoom"

    const-string v0, "native rtcroom is invalid, startForwardStreamToRooms failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    if-nez p1, :cond_1

    return v4

    :cond_1
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/bytertc/engine/data/ForwardStreamInfo;

    new-instance v2, Lcom/ss/bytertc/engine/InternalForwardStreamInfo;

    invoke-direct {v2, v1}, Lcom/ss/bytertc/engine/InternalForwardStreamInfo;-><init>(Lcom/ss/bytertc/engine/data/ForwardStreamInfo;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartForwardStreamToRooms(JLjava/util/List;)I

    move-result p1

    return p1
.end method

.method public startLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V
    .locals 6

    const-string v0, "enableLiveTranscoding..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveTranscodingObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    iget-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveJniObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->setUserObserver(Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V

    :cond_0
    if-nez p2, :cond_1

    const-string p1, "enableLiveTranscoding...liveTranscode is null, no effect, please check."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-nez p3, :cond_2

    const-string p1, "native rtcroom is invalid, enableLiveTranscoding failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mEnableTranscode:Z

    iput-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    const-string/jumbo p3, "started"

    invoke-virtual {p2, p3}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->getTranscodeMessage()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "enableLiveTranscoding...liveTranscodeJson: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    iget-object p3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mLiveJniObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeStartLiveTranscoding(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;)V

    return-void
.end method

.method public startPushPublicStream(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
    .locals 7

    const-string/jumbo v0, "startPushPublicStream..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-nez p2, :cond_0

    const-string/jumbo p1, "startPushPublicStream failed for publicStreaming is null."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    const-string p1, "native rtcroom is invalid, startPushPublicStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    iput-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    const-string/jumbo v0, "started"

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->getPublicStreamMessage()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startPushPublicStream...publicStreamJson: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeStartPushPublicStream(JLjava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public stopForwardStreamToRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "RtcRoom"

    const-string v1, "native rtcroom is invalid, stopForwardStreamToRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopForwardStreamToRooms(J)I

    return-void
.end method

.method public stopLiveTranscoding(Ljava/lang/String;)V
    .locals 6

    const-string v0, "disableLiveTranscoding..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mEnableTranscode:Z

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, disableLiveTranscoding failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeStopLiveTranscoding(JLjava/lang/String;)V

    return-void
.end method

.method public stopPushPublicStream(Ljava/lang/String;)I
    .locals 8

    const-string/jumbo v0, "stopPushPublicStream..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget-wide v3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    const-string p1, "native rtcroom is invalid, stopPushPublicStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1
    const-string/jumbo v1, "stopped"

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeStopPushPublicStream(JLjava/lang/String;)I

    return v2
.end method

.method public subscribe(Ljava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "RtcRoom"

    const-string p2, "native rtcroom is invalid, Subscribe failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v3, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iget-boolean v4, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iget-boolean v5, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iget v6, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    move-object v2, p1

    invoke-static/range {v0 .. v6}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSubscribe(JLjava/lang/String;ZZZI)V

    return-void
.end method

.method public subscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "subscribeScreen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native engine is invalid, subscribeScreen failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "subscribeStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public subscribeUserStream(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;Lcom/ss/bytertc/engine/SubscribeVideoConfig;)V
    .locals 10

    sget-object v0, Lcom/ss/bytertc/engine/data/StreamIndex;->STREAM_INDEX_SCREEN:Lcom/ss/bytertc/engine/data/StreamIndex;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-eqz p4, :cond_6

    iget-wide v3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v7, 0x0

    cmp-long p2, v3, v7

    if-nez p2, :cond_1

    const-string p1, "RtcRoom"

    const-string p2, "native engine is invalid, subscribeStream failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    sget-object p2, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result p3

    aget p2, p2, p3

    if-eq p2, v1, :cond_2

    const/4 p3, 0x2

    if-eq p2, p3, :cond_5

    const/4 v1, 0x3

    if-eq p2, v1, :cond_4

    const/4 p3, 0x4

    if-eq p2, p3, :cond_3

    :cond_2
    const/4 v7, 0x0

    goto :goto_1

    :cond_3
    const/4 v7, 0x3

    goto :goto_1

    :cond_4
    const/4 v7, 0x2

    goto :goto_1

    :cond_5
    const/4 v7, 0x1

    :goto_1
    iget-wide v3, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->getVideoIndex()I

    move-result v8

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->getPriority()I

    move-result v9

    move-object v5, p1

    invoke-static/range {v3 .. v9}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeSubscribeUserStream(JLjava/lang/String;ZIII)V

    :cond_6
    return-void
.end method

.method public unpublish()V
    .locals 6

    const-string v0, "Unpublish"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string v0, "native rtcroom is invalid, Unpublish failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnpublish(J)V

    return-void
.end method

.method public unpublishScreen()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "RtcRoom"

    const-string v1, "native rtcroom is invalid, unpublishScreen failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnpublishScreen(J)V

    return-void
.end method

.method public unpublishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "RtcRoom"

    const-string v0, "native rtcroom is invalid, unpublishScreen failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnpublishScreenWithMediaStreamType(JI)V

    return-void
.end method

.method public unpublishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    const-string/jumbo v0, "unpublishStream"

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native unpublishStream is invalid"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnpublishStream(JI)V

    return-void
.end method

.method public unsubscribe(Ljava/lang/String;Z)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "RtcRoom"

    const-string p2, "native rtcroom is invalid, Unsubscribe failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnsubscribe(JLjava/lang/String;Z)V

    return-void
.end method

.method public unsubscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unsubscribeScreen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnsubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public unsubscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unsubscribeStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUnsubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public updateForwardStreamToRooms(Ljava/util/List;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/data/ForwardStreamInfo;",
            ">;)I"
        }
    .end annotation

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "RtcRoom"

    const-string v0, "native rtcroom is invalid, updateForwardStreamToRooms failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    if-nez p1, :cond_1

    return v4

    :cond_1
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/bytertc/engine/data/ForwardStreamInfo;

    new-instance v2, Lcom/ss/bytertc/engine/InternalForwardStreamInfo;

    invoke-direct {v2, v1}, Lcom/ss/bytertc/engine/InternalForwardStreamInfo;-><init>(Lcom/ss/bytertc/engine/data/ForwardStreamInfo;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-wide v1, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateForwardStreamToRooms(JLjava/util/List;)I

    move-result p1

    return p1
.end method

.method public updateLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;)V
    .locals 6

    const-string/jumbo v0, "updateLiveTranscoding..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const-string/jumbo p1, "updateLiveTranscoding...mLiveTranscoding is null, no effect, please check."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-string p1, "native rtcroom is invalid, updateLiveTranscoding failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "layoutChanged"

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setAction(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->getTranscodeMessage()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updateLiveTranscoding...liveTranscodeJson: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUpdateLiveTranscoding(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public updatePublicStreamParam(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
    .locals 6

    const-string/jumbo v0, "updatePublicStreamParam..."

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-nez p2, :cond_0

    const-string/jumbo p1, "updatePublicStreamParam failed for publicStreaming is null."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long p2, v2, v4

    if-nez p2, :cond_1

    const-string p1, "native rtcroom is invalid, updatePublicStreamParam failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_1
    iget-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    const-string v0, "layoutChanged"

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->getPublicStreamMessage()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updatePublicStreamParam...publicStreamJson: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUpdatePublicStreamParam(JLjava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public updateToken(Ljava/lang/String;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updateToken. token : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcRoom"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/RTCRoom;->mNativeRtcRoom:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-string p1, "native rtcroom is invalid, updateToken failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeRTCRoomFunctions;->nativeUpdateToken(JLjava/lang/String;)V

    return-void
.end method

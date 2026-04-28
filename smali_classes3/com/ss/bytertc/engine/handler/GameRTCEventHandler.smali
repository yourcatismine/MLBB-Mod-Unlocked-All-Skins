.class public Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;
.super Ljava/lang/Object;
.source "GameRTCEventHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GameRTCEventHandler"


# instance fields
.field private mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

.field private mGameRTCEngineImpl:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/GameRTCEngineImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/ss/bytertc/engine/handler/AppExecutors;->getInstance()Lcom/ss/bytertc/engine/handler/AppExecutors;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mGameRTCEngineImpl:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private ConvertIntToConnectionState(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;
    .locals 1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->LOST:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->RECONNECTED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->RECONNECTING:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->CONNECTED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_4
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->CONNECTING:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1

    :cond_5
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;->DISCONNECTED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    return-object p1
.end method

.method private ConvertIntToEngineWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;
    .locals 0

    packed-switch p1, :pswitch_data_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    :pswitch_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_NO_MICROPHONE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    :pswitch_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_RECORDING_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    :pswitch_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_PLAYOUT_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    :pswitch_3
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_NO_RECORDING_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    :pswitch_4
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_NO_PLAYOUT_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch -0x138e
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private ConvertIntToJoinRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;
    .locals 1

    const/16 v0, -0x7d1

    if-eq p1, v0, :cond_2

    const/16 v0, -0x3e9

    if-eq p1, v0, :cond_1

    const/16 v0, -0x3e8

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_SUCCESS:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object p1

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_INVALID_TOKEN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object p1

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_ERROR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object p1

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object p1
.end method

.method private ConvertIntToNetworkQuality(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;
    .locals 1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_VBAD:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_BAD:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_POOR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_GOOD:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_4
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_EXCELLENT:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1

    :cond_5
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;->QUALITY_UNKNOWN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    return-object p1
.end method

.method private ConvertIntToRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;
    .locals 0

    packed-switch p1, :pswitch_data_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object p1

    :pswitch_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_NO_PUBLISH_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object p1

    :pswitch_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_NO_SUBSCRIBE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object p1

    :pswitch_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_DUPLICATE_LOGIN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch -0x3ec
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private ConvertIntToRoomWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;
    .locals 1

    const/16 v0, -0x7d7

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p1

    :pswitch_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_PUBLISH_STREAM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p1

    :pswitch_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_SUBSCRIBE_STREAM_FAILED_404:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p1

    :pswitch_2
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_SUBSCRIBE_STREAM_FAILED_5XX:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p1

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_INVALID_EXPECT_MS_ADDR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p1

    :pswitch_data_0
    .packed-switch -0x7d4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private ConvertIntToUserLeaveReasonType(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    return-object p1

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->DROPPED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    return-object p1

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->QUIT:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    return-object p1
.end method

.method private isMainThread()Z
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$onAudioDeviceWarning$14(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V

    return-void
.end method

.method static synthetic lambda$onAudioPlaybackDeviceChanged$8(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V
    .locals 0

    invoke-interface {p0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioPlaybackDeviceChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V

    return-void
.end method

.method static synthetic lambda$onAudioSendEnabled$4(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic lambda$onAudioVolumeIndication$2(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioVolumeIndication(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V

    return-void
.end method

.method static synthetic lambda$onLeaveRoom$1(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)V
    .locals 0

    invoke-interface {p0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onLeaveRoom(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$onMicrophoneEnabled$3(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic lambda$onSpeakerphoneEnabled$10(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-interface {p0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic lambda$onUserJoined$5(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-interface {p0, p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onUserJoined(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onConnectionStateChanged$7$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;I)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToConnectionState(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onConnectionStateChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;)V

    return-void
.end method

.method synthetic lambda$onEngineWarning$11$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;I)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToEngineWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onEngineWarning(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;)V

    return-void
.end method

.method synthetic lambda$onJoinRoomResult$0$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;IZI)V
    .locals 6

    invoke-direct {p0, p4}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToJoinRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    move-result-object v3

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v4, p5

    move v5, p6

    invoke-interface/range {v0 .. v5}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;ZI)V

    return-void
.end method

.method synthetic lambda$onNetworkQuality$9$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p4}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToNetworkQuality(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    move-result-object p4

    invoke-direct {p0, p5}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToNetworkQuality(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    move-result-object p5

    invoke-interface {p1, p2, p3, p4, p5}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onNetworkQuality(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;)V

    return-void
.end method

.method synthetic lambda$onRoomError$13$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onRoomError(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;)V

    return-void
.end method

.method synthetic lambda$onRoomWarning$12$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToRoomWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onRoomWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;)V

    return-void
.end method

.method synthetic lambda$onUserLeave$6$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p4}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToUserLeaveReasonType(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    move-result-object p4

    invoke-interface {p1, p2, p3, p4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onUserLeave(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;)V

    return-void
.end method

.method public onAudioDeviceWarning(Ljava/lang/String;II)V
    .locals 3

    const-string v0, "GameRTCEventHandler"

    const-string v1, "onAudioDeviceWarning"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->fromId(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    move-result-object p2

    invoke-static {p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;->fromId(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;

    move-result-object p3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioDeviceWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onAudioPlaybackDeviceChanged(I)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAudioPlaybackDeviceChange: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->fromInt(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    move-result-object p1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioPlaybackDeviceChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;

    invoke-direct {v2, v0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onAudioPlaybackDeviceChange GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "onAudioSendEnabled..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioSendEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onAudioSendEnabled GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onAudioSendEnabled callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onAudioVolumeIndication(Ljava/lang/String;[Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;I)V
    .locals 8

    const-string v0, "onAudioVolumeIndication..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    array-length v2, p2

    new-array v2, v2, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;

    array-length v3, p2

    new-array v3, v3, [Ljava/lang/String;

    array-length v4, p2

    new-array v4, v4, [I

    const/4 v5, 0x0

    :goto_0
    array-length v6, p2

    if-ge v5, v6, :cond_0

    new-instance v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;

    aget-object v7, p2, v5

    invoke-direct {v6, v7}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;-><init>(Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;)V

    aput-object v6, v2, v5

    aget-object v6, p2, v5

    iget-object v6, v6, Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;->userId:Ljava/lang/String;

    aput-object v6, v3, v5

    aget-object v6, p2, v5

    iget v6, v6, Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;->volume:I

    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_2

    new-instance p2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;

    invoke-direct {p2, v3, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;-><init>([Ljava/lang/String;[I)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onAudioVolumeIndication(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;

    invoke-direct {v3, v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    const-string p1, "onAudioVolumeIndication GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onAudioVolumeIndication callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public onConnectionStateChanged(I)V
    .locals 4

    const-string v0, "onConnectionStateChanged..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToConnectionState(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onConnectionStateChanged(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$ConnectionState;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, v0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda9;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onConnectionStateChanged GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onConnectionStateChanged callback catch exception.\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEngineWarning(I)V
    .locals 4

    const-string v0, "onEngineWarning..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToEngineWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onEngineWarning(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onEngineWarning GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onEngineWarning callback catch exception.\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;IZI)V
    .locals 13

    move-object v9, p0

    const-string v0, "onJoinRoomResult..."

    const-string v10, "GameRTCEventHandler"

    invoke-static {v10, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    move/from16 v6, p3

    invoke-direct {p0, v6}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToJoinRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    move-result-object v4

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onJoinRoomResult(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;ZI)V

    goto :goto_0

    :cond_0
    move/from16 v6, p3

    iget-object v1, v9, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v11

    new-instance v12, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;

    move-object v1, v12

    move-object v2, p0

    move-object v3, v0

    move-object v4, p1

    move-object v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;IZI)V

    invoke-interface {v11, v12}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string v0, "onJoinRoomResult GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onJoinRoomResult callback catch exception.\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onLeaveRoom(Ljava/lang/String;)V
    .locals 4

    const-string v0, "onLeaveRoom..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onLeaveRoom(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, p1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onLeaveRoom GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onLeaveRoom callback catch exception.\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onLogReport(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "onMicrophoneEnabled..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onMicrophoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onMicrophoneEnabled GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onMicrophoneEnabled callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onNetworkQuality(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 10

    const-string v0, "onNetworkQuality..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToNetworkQuality(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    move-result-object p3

    invoke-direct {p0, p4}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToNetworkQuality(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;

    move-result-object p4

    invoke-interface {v4, p1, p2, p3, p4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onNetworkQuality(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$NetworkQuality;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v9, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;

    move-object v2, v9

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    move v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-interface {v0, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onNetworkQuality GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onNetworkQuality callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onRoomError(Ljava/lang/String;I)V
    .locals 4

    const-string v0, "onRoomError..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToRoomErrorCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onRoomError(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v0, p1, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda8;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onRoomError GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onRoomError callback catch exception.\n"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onRoomWarning(Ljava/lang/String;I)V
    .locals 4

    const-string v0, "onRoomWarning..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToRoomWarnCode(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onRoomWarning(Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v0, p1, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda12;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onRoomWarning GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onRoomWarning callback catch exception.\n"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    const-string v0, "onSpeakerphoneEnabled..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onSpeakerphoneEnabled(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda7;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onSpeakerphoneEnabled GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onSpeakerphoneEnabled callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onUserJoined(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "onUserJoined..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onUserJoined(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0, p1, p2}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda5;-><init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onUserJoined GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onUserJoined callback catch exception.\n"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onUserLeave(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 9

    const-string v0, "onUserOffline..."

    const-string v1, "GameRTCEventHandler"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->ConvertIntToUserLeaveReasonType(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    move-result-object p3

    invoke-interface {v4, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onUserLeave(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->mExecutors:Lcom/ss/bytertc/engine/handler/AppExecutors;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/handler/AppExecutors;->mainThread()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v8, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda13;

    move-object v2, v8

    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda13;-><init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string p1, "onUserLeave GameRTCEngineImpl.getGameRTCEventHandler() == null"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onUserOffline callback catch exception.\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

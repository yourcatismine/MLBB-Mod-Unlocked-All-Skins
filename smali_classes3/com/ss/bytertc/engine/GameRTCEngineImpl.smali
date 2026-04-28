.class public final Lcom/ss/bytertc/engine/GameRTCEngineImpl;
.super Lcom/ss/bytertc/engine/GameRTCEngine;
.source "GameRTCEngineImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameRTCEngineImpl"

.field private static final mConfigName:Ljava/lang/String; = "config.json"

.field private static mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl; = null

.field private static mLibraryLoaded:Z = false

.field private static mRootEglBase:Lorg/webrtc/EglBase; = null

.field private static mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener; = null

.field private static rtcAid:Ljava/lang/String; = null

.field private static rtcAppId:Ljava/lang/String; = null

.field private static final sSoLibraryName:Ljava/lang/String; = "volcenginertc"


# instance fields
.field private SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

.field private appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

.field private isEnableAudioFocus:Z

.field private mAudioFocusCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

.field private mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mEglHandler:Landroid/os/Handler;

.field private mEglThread:Landroid/os/HandlerThread;

.field private mEngineEventHandler:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

.field private mIsUseCustomEglEnv:Z

.field private mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

.field private mMicrophoneMute:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mNativeGameRtcEngine:J

.field private mPlaybackVolume:I

.field private mRtcEngineHandler:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

.field private mSpeakerphoneMute:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryListenerImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryListenerImpl;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    invoke-static {v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->loadSoFile(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p4

    const-string v4, "did is empty!! parseDid is: "

    const-string v5, "Aid is empty!! parseAid is: "

    invoke-direct/range {p0 .. p0}, Lcom/ss/bytertc/engine/GameRTCEngine;-><init>()V

    const-wide/16 v6, -0x1

    iput-wide v6, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    const/4 v8, 0x0

    iput-boolean v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mIsUseCustomEglEnv:Z

    const/4 v9, 0x0

    iput-object v9, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iput-object v9, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    iput-boolean v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isEnableAudioFocus:Z

    const/16 v8, 0x64

    iput v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mPlaybackVolume:I

    new-instance v8, Lcom/ss/bytertc/engine/GameRTCEngineImpl$1;

    invoke-direct {v8, v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl$1;-><init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    new-instance v8, Lcom/ss/bytertc/engine/GameRTCEngineImpl$$ExternalSyntheticLambda0;

    invoke-direct {v8, v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    new-instance v8, Lcom/ss/bytertc/engine/GameRTCEngineImpl$$ExternalSyntheticLambda1;

    invoke-direct {v8, v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    new-instance v8, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;

    invoke-direct {v8, v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;-><init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "create GameRTCEngineImpl with appId: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v3, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;->appId:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "GameRTCEngineImpl"

    invoke-static {v9, v8}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v8, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    if-eqz v8, :cond_5

    sput-object v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-static {v8}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->loadSoFile(Landroid/content/Context;)V

    iget-object v8, v3, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;->appId:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->parseOrGetAppId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;->appId:Ljava/lang/String;

    :cond_0
    iget-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-static {v8}, Lcom/ss/bytertc/base/utils/RtcContextUtils;->initialize(Landroid/content/Context;)V

    move-object/from16 v8, p3

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcEngineHandler:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    new-instance v8, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    invoke-direct {v8, v1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;-><init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V

    iput-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mEngineEventHandler:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    iget-object v8, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    invoke-static {v8}, Lcom/ss/bytertc/engine/utils/LogUtil;->setLoggerSink(Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;)V

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v8, v10

    :cond_1
    invoke-direct {v1, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isAidEmpty(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-string/jumbo v10, "rtc.aid"

    invoke-direct/range {p0 .. p1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->parseOrGetAid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAid:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-direct {v1, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isDidEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v5, "rtc.device_id"

    invoke-virtual {v8, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    iget-object v0, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v3, Lcom/ss/bytertc/engine/game/GameRTCEngineConfig;->appId:Ljava/lang/String;

    iget-object v12, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mEngineEventHandler:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static/range {v10 .. v16}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeCreateEngine(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Ljava/lang/String;Lorg/webrtc/EglBase$Context;J)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    cmp-long v0, v3, v6

    if-nez v0, :cond_4

    const-string v0, "create native engine error, native engine is invalid."

    invoke-static {v9, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    new-instance v0, Lcom/ss/bytertc/engine/AudioFocusManager;

    iget-object v3, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    iget-object v4, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusCallback:Lcom/ss/bytertc/engine/AudioFocusManager$Callback;

    invoke-direct {v0, v3, v4}, Lcom/ss/bytertc/engine/AudioFocusManager;-><init>(Landroid/content/Context;Lcom/ss/bytertc/engine/AudioFocusManager$Callback;)V

    iput-object v0, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    new-instance v0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;

    iget-object v3, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    invoke-direct {v0, v3}, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;-><init>(Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;)V

    iput-object v0, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {v2, v0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    invoke-static/range {p1 .. p1}, Lcom/ss/bytertc/engine/utils/AppMonitor;->get(Landroid/content/Context;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object v0

    iget-object v3, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    invoke-virtual {v0, v2, v3}, Lcom/ss/bytertc/engine/utils/AppMonitor;->register(Landroid/content/Context;Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    :cond_5
    return-void
.end method

.method private AddParameters(Lorg/json/JSONObject;Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 2

    if-nez p1, :cond_0

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    invoke-virtual {p2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/data/data/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/files"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :try_start_0
    const-string/jumbo p2, "rtc.log_location"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/rtc_log"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object p1
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)I
    .locals 0

    iget p0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mPlaybackVolume:I

    return p0
.end method

.method private checkEngineValid(Ljava/lang/String;)Z
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "native engine is invalid, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GameRTCEngineImpl"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private getDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    :try_start_0
    invoke-direct {p0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isI18nFlavor()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "com.bytedance.ttgame.rocketapi.Rocket"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "com.bytedance.ttgame.rocketapi.RocketCn"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    :goto_0
    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v3, "getDeviceID"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v2

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getDeviceId catch exception , e : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GameRTCEngineImpl"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    :goto_1
    return-object p1
.end method

.method public static getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
    .locals 4

    const-class v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v3, "mInstance == null"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    return-object v2

    :cond_0
    iget-object v1, v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcEngineHandler:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    if-nez v1, :cond_1

    const-string v1, "GameRTCEngineImpl"

    const-string v3, "mInstance.mRtcEngineHandler == null"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    return-object v2

    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getSDKVersion()Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    invoke-static {}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeGetSDKVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initEglContext(Ljava/lang/Object;)V
    .locals 1

    if-nez p1, :cond_0

    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mIsUseCustomEglEnv:Z

    return-void

    :cond_0
    instance-of v0, p1, Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_1

    check-cast p1, Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p1, v0}, Lorg/webrtc/EglBase$-CC;->createEgl10(Ljavax/microedition/khronos/egl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_1
    instance-of v0, p1, Landroid/opengl/EGLContext;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/opengl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p1, v0}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lorg/webrtc/EglBase;

    if-eqz v0, :cond_3

    check-cast p1, Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p1

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p1, v0}, Lorg/webrtc/EglBase$-CC;->create(Lorg/webrtc/EglBase$Context;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_3
    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mIsUseCustomEglEnv:Z

    return-void
.end method

.method private isAidEmpty(Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "rtc.aid"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 p1, 0x1

    :goto_2
    return p1
.end method

.method private isDidEmpty(Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "rtc.device_id"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 p1, 0x1

    :goto_2
    return p1
.end method

.method private isI18nFlavor()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.bytedance.ttgame.framework.module.util.FlavorUtilKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isI18nFlavor"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "get FlavorUtilKtClass catch exception , e : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GameRTCEngineImpl"

    invoke-static {v2, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private static synthetic lambda$doDestroy$2()V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$1()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->initEglContext(Ljava/lang/Object;)V

    return-void
.end method

.method private static loadSoFile(Landroid/content/Context;)V
    .locals 3

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderImpl;-><init>()V

    :cond_0
    if-eqz p0, :cond_1

    new-instance v1, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;

    invoke-direct {v1, p0, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;-><init>(Landroid/content/Context;Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;)V

    move-object v0, v1

    :cond_1
    sget-boolean p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    const-string/jumbo v1, "volcenginertc"

    if-eqz p0, :cond_2

    sget-object p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {p0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadAlready(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    sput-boolean p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    const-string v2, "byteaudio"

    invoke-interface {v0, v2}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result v2

    and-int/2addr p0, v2

    sput-boolean p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result v0

    and-int/2addr p0, v0

    sput-boolean p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mLibraryLoaded:Z

    if-eqz p0, :cond_3

    sget-object p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {p0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadSuccess(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    sget-object p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {p0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private parseAidAndAppId(Landroid/content/Context;)V
    .locals 4

    const-string v0, "get rtcAppId And rtcAid: "

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v2, "config.json"

    invoke-virtual {p1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "app"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string/jumbo v2, "rtc"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string/jumbo v3, "rtcAppId"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAppId:Ljava/lang/String;

    const-string v2, "app_id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAid:Ljava/lang/String;

    const-string p1, "GameRTCEngineImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAppId:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAid:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void

    :goto_1
    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    throw p1
.end method

.method private parseOrGetAid(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAid:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->parseAidAndAppId(Landroid/content/Context;)V

    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAid:Ljava/lang/String;

    return-object p1
.end method

.method private parseOrGetAppId(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAppId:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->parseAidAndAppId(Landroid/content/Context;)V

    sget-object p1, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->rtcAppId:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public declared-synchronized DisableExternalAudioDevice()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "GameRTCEngineImpl"

    const-string v1, "native engine is invalid, DisableExternalAudioDevice failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeDisableExternalAudioDevice(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized EnableExternalAudioDevice(Lcom/ss/bytertc/engine/data/AudioFormat;Lcom/ss/bytertc/engine/data/AudioFormat;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, EnableExternalAudioDevice failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    if-eqz v0, :cond_2

    iget-object v0, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    if-eqz v0, :cond_2

    iget-object v0, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-wide v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    iget-object v0, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v3

    iget-object p1, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v4

    iget-object p1, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v5

    iget-object p1, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableExternalAudioDevice(JIIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_2
    :goto_0
    :try_start_2
    const-string p1, "GameRTCEngineImpl"

    const-string p2, "parameter is invalid, EnableExternalAudioDevice failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized doDestroy()V
    .locals 6

    monitor-enter p0

    :try_start_0
    const-string v0, "GameRTCEngineImpl"

    const-string v1, "destroy GameRTCEngineImpl."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string v0, "GameRTCEngineImpl"

    const-string v1, "native engine is invalid, no need to destroy now."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/utils/NetworkUtils;->unregisterReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/AudioFocusManager;->release()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/bytertc/engine/utils/AppMonitor;->get(Landroid/content/Context;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object v1

    iget-object v4, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    invoke-virtual {v1, v4}, Lcom/ss/bytertc/engine/utils/AppMonitor;->unRegister(Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object v1

    iget-object v4, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/ss/bytertc/engine/utils/AppMonitor;->release(Landroid/content/Context;)Z

    iget-wide v4, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    invoke-static {v4, v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeDestroyEngine(J)V

    iput-wide v2, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    sput-object v0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mInstance:Lcom/ss/bytertc/engine/GameRTCEngineImpl;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized enableAudioReceive(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, enableAudioReceive failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableAudioReceive(JLjava/lang/String;Ljava/lang/String;Z)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized enableAudioSend(Ljava/lang/String;Z)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, enableAudioSend failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableAudioSend(JLjava/lang/String;Z)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized enableMicrophone(Ljava/lang/String;Z)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, enableMicrophone failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableMicrophone(JLjava/lang/String;Z)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized enableRequestAudioFocus(Z)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/AudioFocusManager;->requestAudioFocus()V

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isEnableAudioFocus:Z

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isEnableAudioFocus:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mAudioFocusManager:Lcom/ss/bytertc/engine/AudioFocusManager;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/AudioFocusManager;->releaseAudioFocus()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->isEnableAudioFocus:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized enableSpeakerphone(Ljava/lang/String;Z)I
    .locals 6

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, enableSpeakerphone failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v4

    :cond_0
    if-nez p1, :cond_1

    :try_start_1
    const-string p1, "GameRTCEngineImpl"

    const-string/jumbo p2, "roomid is invalid, enableSpeakerphone failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v4

    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableSpeakerphone(JLjava/lang/String;Z)I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized joinRoom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;)I
    .locals 10

    const-string v0, "joinRoom with token: "

    monitor-enter p0

    :try_start_0
    const-string v1, "GameRTCEngineImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " , roomId: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " and userId: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, joinRoom failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x3

    return p1

    :cond_0
    if-eqz p2, :cond_7

    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    iget-boolean v6, p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->enableRangeAudio:Z

    iget-boolean v7, p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->enableSpatialAudio:Z

    iget v8, p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->audioVolumeIndicationInterval:I

    iget-object p4, p4, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;->roomType:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->value()I

    move-result v9

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v1 .. v9}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeJoinRoom(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZII)I

    move-result p2

    iget-object p3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_3

    iget-object p3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object p3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    iget-object p3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    if-gez p2, :cond_5

    monitor-exit p0

    return p2

    :cond_5
    monitor-exit p0

    return p4

    :cond_6
    :goto_0
    :try_start_2
    const-string p1, "GameRTCEngineImpl"

    const-string/jumbo p2, "roomId is invalid, joinRoom failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_7
    :goto_1
    :try_start_3
    const-string p1, "GameRTCEngineImpl"

    const-string/jumbo p2, "userId is invalid, joinRoom failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    const/4 p1, -0x2

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-GameRTCEngineImpl(I)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, SetNetworkType failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :cond_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    const-string p1, "active"

    goto :goto_0

    :cond_1
    const-string p1, "background"

    :goto_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetAppState(JLjava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$new$3$com-ss-bytertc-engine-GameRTCEngineImpl(ILjava/lang/String;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, SetNetworkType failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :cond_0
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetNetworkType(JILjava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public declared-synchronized leaveRoom(Ljava/lang/String;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    const-string v0, "GameRTCEngineImpl"

    const-string v1, "leaveRoom"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, leaveRoom failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeLeaveRoom(JLjava/lang/String;)I

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mSpeakerphoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mMicrophoneMute:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized pullExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, pullExternalAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget-object v2, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget p1, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    invoke-static {v0, v1, v2, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativePullExternalAudioFrame(J[BI)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, -0x2

    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized pushExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, pushExternalAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget-object v2, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget p1, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    invoke-static {v0, v1, v2, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativePushExternalAudioFrame(J[BI)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, -0x2

    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setAudioProfile(Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string/jumbo v0, "setAudioProfile"

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->checkEngineValid(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioProfileType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetAudioProfile(JI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setAudioScenario(Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, SetAudioScenario failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/GameRTCEngine$AudioScenarioType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetAudioScenario(JI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setPlaybackVolume(I)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, setPlaybackVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iput p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mPlaybackVolume:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetPlaybackVolume(JI)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setRecordingVolume(I)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, setRecordingVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetRecordingVolume(JI)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setRemoteAudioPlaybackVolume(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, setRemoteAudioPlaybackVolume failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;Ljava/lang/String;I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setVoiceChangerType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, SetVoiceChangerType failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceChangerType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetVoiceChangerType(JI)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setVoiceReverbType(Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string v0, "native engine is invalid, SetVoiceReverbType failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/GameRTCEngine$VoiceReverbType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetVoiceReverbType(JI)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateOrientation(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;)I
    .locals 12

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, updateOrientation failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget v3, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->x_axis_0:F

    iget v4, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->x_axis_1:F

    iget v5, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->x_axis_2:F

    iget v6, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->y_axis_0:F

    iget v7, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->y_axis_1:F

    iget v8, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->y_axis_2:F

    iget v9, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->z_axis_0:F

    iget v10, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->z_axis_1:F

    iget v11, p2, Lcom/ss/bytertc/engine/game/GameRTCOrientationInfo;->z_axis_2:F

    move-object v2, p1

    invoke-static/range {v0 .. v11}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeUpdateOrientation(JLjava/lang/String;FFFFFFFFF)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updatePosition(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;)I
    .locals 6

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, updatePosition failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget v3, p2, Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;->x:I

    iget v4, p2, Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;->y:I

    iget v5, p2, Lcom/ss/bytertc/engine/game/GameRTCPositionInfo;->z:I

    move-object v2, p1

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeUpdatePosition(JLjava/lang/String;III)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateReceiveRange(Ljava/lang/String;Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, updateReceiveRange failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    iget v2, p2, Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;->min:I

    iget p2, p2, Lcom/ss/bytertc/engine/game/GameRTCReceiveRange;->max:I

    invoke-static {v0, v1, p1, v2, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeUpdateReceiveRange(JLjava/lang/String;II)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateToken(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    const-string v0, "GameRTCEngineImpl"

    const-string/jumbo v1, "updateToken"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->mNativeGameRtcEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "GameRTCEngineImpl"

    const-string p2, "native engine is invalid, leaveRoom failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    :try_start_1
    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeUpdateToken(JLjava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

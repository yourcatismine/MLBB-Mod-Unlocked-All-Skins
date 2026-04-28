.class public Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;
.super Lcom/ss/bytertc/engine/RTCEngineEx;
.source "RTCEngineImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;,
        Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RtcEngineImpl"

.field private static mAudioDeviceManager:Lcom/ss/bytertc/engine/RTCAudioDeviceManager; = null

.field private static mAudioDeviceManagerEventHandler:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;",
            ">;"
        }
    .end annotation
.end field

.field private static mDeviceId:Ljava/lang/String; = null

.field private static mLibraryLoaded:Z = false

.field private static mPackageName:Ljava/lang/String; = null

.field private static mRTCAudioDeviceManagerEventHandler:Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler; = null

.field private static mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener; = null

.field private static nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient; = null

.field private static final sAppID:Ljava/lang/String; = "1303"

.field private static sRtcEngineInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl; = null

.field private static sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo; = null

.field private static final sSoLibraryName:Ljava/lang/String; = "volcenginertc"


# instance fields
.field private SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

.field private appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

.field private isMultiRoom:Z

.field private mAppId:Ljava/lang/String;

.field private mAudioEnabled:Z

.field private mAudioFrameObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/IAudioFrameObserver;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioMixingManager:Lcom/ss/bytertc/engine/AudioMixingManager;

.field private mAudioProcessor:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/IAudioProcessor;",
            ">;"
        }
    .end annotation
.end field

.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mChannelProfile:I

.field private mClientRole:I

.field private mContext:Landroid/content/Context;

.field private mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/video/IVideoProcessor;",
            ">;"
        }
    .end annotation
.end field

.field private mEglHandler:Landroid/os/Handler;

.field private mEglThread:Landroid/os/HandlerThread;

.field private mEnableTranscode:Z

.field private mEngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;

.field private mEngineInternalEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;

.field private mExternalVideoEncoderHandler:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;",
            ">;"
        }
    .end annotation
.end field

.field private mFaceDetectionObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;",
            ">;"
        }
    .end annotation
.end field

.field private mIsFront:Z

.field private mIsUseCustomEglEnv:Z

.field private mIsVideoMirror:Z

.field private mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

.field private mLiveTranscodingObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

.field private mLocalEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;",
            ">;"
        }
    .end annotation
.end field

.field private mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

.field private mMetadataObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/IMetadataObserver;",
            ">;"
        }
    .end annotation
.end field

.field private mNativeAudioProcessor:Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;

.field private mNativeEngine:J

.field private mOnDestroyCompletedCallback:Ljava/lang/Runnable;

.field private mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

.field private mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

.field private mPushMode:Z

.field private mRTCASREngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;

.field private mRTCFaceDetectionObserver:Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;

.field private mRemoteEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestSoftwareEncoder:Z

.field private mRoom:Ljava/lang/String;

.field private mRootEglBase:Lorg/webrtc/EglBase;

.field private mRtcAudioFrameObserver:Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;

.field private mRtcEngineHandler:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;",
            ">;"
        }
    .end annotation
.end field

.field private mRtcExVideoEncoderHandler:Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;

.field private mRtcLocalEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;

.field private mRtcMetadataObserver:Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;

.field private mRtcRemoteEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;

.field private mRtcVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;

.field private mRtcVideoPreprocessor:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

.field private mScreenFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

.field private mSessionId:Ljava/lang/String;

.field private mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

.field private mToken:Ljava/lang/String;

.field private mTranscodingObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

.field private mUseExtTexture:Z

.field private mUseExtVideoSource:Z

.field private mUser:Ljava/lang/String;

.field private mVideoEnabled:Z

.field private mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

.field private mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryListenerImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryListenerImpl;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    new-instance v0, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCAudioDeviceManagerEventHandler:Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioDeviceManager:Lcom/ss/bytertc/engine/RTCAudioDeviceManager;

    const-string v0, ""

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mDeviceId:Ljava/lang/String;

    invoke-static {}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->loadSoFile()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;Ljava/lang/Object;Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ss/bytertc/engine/RTCEngineEx;-><init>()V

    const/4 p4, 0x0

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsUseCustomEglEnv:Z

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->isMultiRoom:Z

    iput p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mChannelProfile:I

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPushMode:Z

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtTexture:Z

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRequestSoftwareEncoder:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoEnabled:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioEnabled:Z

    const/4 v1, 0x2

    iput v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mClientRole:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    iput-boolean p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEnableTranscode:Z

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mOnDestroyCompletedCallback:Ljava/lang/Runnable;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcVideoPreprocessor:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcAudioFrameObserver:Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeAudioProcessor:Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcExVideoEncoderHandler:Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcLocalEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcRemoteEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsVideoMirror:Z

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcMetadataObserver:Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mTranscodingObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsFront:Z

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioMixingManager:Lcom/ss/bytertc/engine/AudioMixingManager;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCFaceDetectionObserver:Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;

    iput-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    new-instance p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda1;

    invoke-direct {p4, p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    new-instance p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda2;

    invoke-direct {p4, p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    new-instance p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda3;

    invoke-direct {p4, p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "create RtcEngineImpl with appId: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "RtcEngineImpl"

    invoke-static {v0, p4}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-eqz p4, :cond_2

    if-eqz p2, :cond_2

    sput-object p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcEngineInstance:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p4

    sput-object p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPackageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAppId:Ljava/lang/String;

    sget-object p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->IDLE:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    new-instance p4, Ljava/lang/ref/WeakReference;

    invoke-direct {p4, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcEngineHandler:Ljava/lang/ref/WeakReference;

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLoggerSink:Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    invoke-static {p3}, Lcom/ss/bytertc/engine/utils/LogUtil;->setLoggerSink(Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;)V

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEngineInternalEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;

    new-instance p3, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-direct {p3}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;-><init>()V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    new-instance p3, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-direct {p3}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;-><init>()V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mScreenFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;

    invoke-direct {p3}, Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;-><init>()V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCVideoFrameObserver;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcAudioFrameObserver:Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;

    new-instance p3, Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeAudioProcessor:Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcLocalEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcRemoteEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcMetadataObserver:Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;

    new-instance p3, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    invoke-direct {p3}, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;-><init>()V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mTranscodingObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;

    invoke-direct {p3}, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;-><init>()V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCASREngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcExVideoEncoderHandler:Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;

    new-instance p3, Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;

    invoke-direct {p3, p0}, Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCFaceDetectionObserver:Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;

    :try_start_0
    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    iget-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;

    if-nez p5, :cond_0

    const-string p5, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p5

    :goto_0
    invoke-static {p3, p2, p4, p5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeCreateEngine(Landroid/content/Context;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;Ljava/lang/String;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "create native engine error, native engine is invalid."

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-wide p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEngineInternalEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;

    invoke-static {p2, p3, p4}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterInternalEventObserver(JLcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;)V

    :goto_1
    new-instance p2, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->SetNetworkTypeCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    invoke-direct {p2, p3}, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;-><init>(Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;)V

    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {p1, p2}, Lcom/ss/bytertc/base/utils/NetworkUtils;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    invoke-static {p1}, Lcom/ss/bytertc/engine/utils/AppMonitor;->get(Landroid/content/Context;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object p2

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    invoke-virtual {p2, p1, p3}, Lcom/ss/bytertc/engine/utils/AppMonitor;->register(Landroid/content/Context;Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    new-instance p2, Ljava/lang/UnsatisfiedLinkError;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "rtc loader info:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " exception info:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/UnsatisfiedLinkError;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_2
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    sget-boolean p4, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-nez p4, :cond_3

    const-string/jumbo p4, "rtc sdk load so failed"

    const/16 p5, -0x430

    goto :goto_2

    :cond_3
    const-string p4, "app id is null"

    const/16 p5, -0x3ed

    :goto_2
    :try_start_1
    const-string v1, "event_key"

    const-string/jumbo v2, "rtc_error"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "rtc_app_id"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "device_id"

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mDeviceId:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "error_code"

    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "message"

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo p2, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo p2, "rtc_timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "os"

    const-string v1, "android"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "product_line"

    const-string/jumbo v1, "rtc"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "report_version"

    const/4 v1, 0x5

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p2

    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    if-eqz p3, :cond_4

    const-string p2, "live_webrtc_monitor_log"

    invoke-virtual {p3, p2, p1}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;->onLogReport(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p3, p5}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;->onError(I)V

    :cond_4
    invoke-static {v0, p4}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Create engine failed "

    invoke-virtual {p2, p4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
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

.method public static createAudioDeviceManager(Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;)Lcom/ss/bytertc/engine/IRTCAudioDeviceManager;
    .locals 1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioDeviceManagerEventHandler:Ljava/lang/ref/WeakReference;

    sget-object p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioDeviceManager:Lcom/ss/bytertc/engine/RTCAudioDeviceManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;-><init>()V

    sput-object p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCAudioDeviceManagerEventHandler:Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;

    new-instance v0, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;

    invoke-direct {v0, p0}, Lcom/ss/bytertc/engine/RTCAudioDeviceManager;-><init>(Lcom/ss/bytertc/engine/handler/RTCAudioDeviceEventHandler;)V

    sput-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioDeviceManager:Lcom/ss/bytertc/engine/RTCAudioDeviceManager;

    return-object v0
.end method

.method private engineInvalid()Z
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/base/utils/RtcContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static getAudioDeviceManagerEvent()Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioDeviceManagerEventHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/IRTCAudioDeviceManager$IRTCAudioDeviceEventHandler;

    return-object v0
.end method

.method public static getCloudRenderingInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "action"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "externalService"

    const-string v1, "render"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "renderMeta"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getCloudRenderingInfo catch exception , e : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "RtcEngineImpl"

    invoke-static {p1, p0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getErrorDescription(I)Ljava/lang/String;
    .locals 1

    const/16 v0, -0x430

    if-eq p0, v0, :cond_0

    invoke-static {p0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetErrorDescription(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "Failed to load library."

    :goto_0
    return-object p0
.end method

.method public static getRtcPackageName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPackageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .locals 4

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetSDKVersion()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetSDKVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    new-instance v1, Ljava/lang/UnsatisfiedLinkError;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "rtc loader info:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " exception info:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static httpGetAsync(Ljava/lang/String;III)V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    if-nez v0, :cond_0

    const-string p0, "bytertc"

    const-string p1, "native http client has not been init!"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;-><init>()V

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setCallbackId(I)V

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setClientId(I)V

    sget-object p2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    invoke-interface {p2, p0, v0, p1}, Lcom/ss/bytertc/engine/RTCHttpClient;->GetAsync(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCHttpClient$RtcHttpCallback;I)V

    return-void
.end method

.method public static httpPostAsync(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 3

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    const-string v1, "bytertc"

    if-nez v0, :cond_0

    const-string p0, "native http client has not been init!"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "http in java called, callback Id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;

    invoke-direct {v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;-><init>()V

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setCallbackId(I)V

    invoke-virtual {v0, p4}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$RtcHttpCallbackImpl;->setClientId(I)V

    sget-object p3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    invoke-interface {p3, p0, p1, v0, p2}, Lcom/ss/bytertc/engine/RTCHttpClient;->PostAsync(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/RTCHttpClient$RtcHttpCallback;I)V

    return-void
.end method

.method private initEglContext(Ljava/lang/Object;)V
    .locals 1

    if-nez p1, :cond_0

    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsUseCustomEglEnv:Z

    return-void

    :cond_0
    instance-of v0, p1, Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_1

    check-cast p1, Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p1, v0}, Lorg/webrtc/EglBase$-CC;->createEgl10(Ljavax/microedition/khronos/egl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_1
    instance-of v0, p1, Landroid/opengl/EGLContext;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/opengl/EGLContext;

    sget-object v0, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    invoke-static {p1, v0}, Lorg/webrtc/EglBase$-CC;->createEgl14(Landroid/opengl/EGLContext;[I)Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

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

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    goto :goto_0

    :cond_3
    invoke-static {}, Lorg/webrtc/EglBase$-CC;->create()Lorg/webrtc/EglBase;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsUseCustomEglEnv:Z

    return-void
.end method

.method private synthetic lambda$doDestroy$4()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/webrtc/EglBase;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    :cond_0
    return-void
.end method

.method private synthetic lambda$new$2(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->initEglContext(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->createDummyPbufferSurface()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->makeCurrent()V

    invoke-static {}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetHardWareEncodeContext()Z

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    invoke-interface {p1}, Lorg/webrtc/EglBase;->detachCurrent()V

    return-void
.end method

.method private static loadSoFile()V
    .locals 4

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    const-string/jumbo v1, "volcenginertc"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadAlready(Ljava/lang/String;)V

    goto :goto_3

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    const/4 v2, 0x1

    const-string v3, "byteaudio"

    if-eqz v0, :cond_2

    sput-boolean v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    invoke-interface {v0, v3}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result v0

    and-int/2addr v0, v2

    sput-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    sget-object v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    invoke-interface {v2, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result v2

    and-int/2addr v0, v2

    sput-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadSuccess(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadError(Ljava/lang/String;)V

    :goto_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->setLoaderClassName(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :try_start_0
    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    sput-boolean v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadSuccess(Ljava/lang/String;)V

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    const-string v2, "System.loader"

    invoke-virtual {v0, v2}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->setLoaderClassName(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v2, "RtcEngineImpl"

    const-string v3, "Failed to load native library: volcenginertc"

    invoke-static {v2, v3, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcNativeLibraryListener:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;

    invoke-interface {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderListener;->onLoadError(Ljava/lang/String;)V

    :goto_2
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    sget-boolean v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->setLoadResult(Z)V

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->setLoadTimeStamp(J)V

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine;->getSdkVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->setSdkVersion(Ljava/lang/String;)V

    :goto_3
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->sRtcLoaderInfo:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoaderInfo;->loadLibrary()V

    return-void
.end method

.method public static setDeviceId(Ljava/lang/String;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    sput-object p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mDeviceId:Ljava/lang/String;

    sget-boolean v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-static {p0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetDeviceId(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static setEnv(Lcom/ss/bytertc/engine/RTCEngine$Env;)I
    .locals 3

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$Env:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/RTCEngine$Env;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p0, v0, :cond_1

    const/4 v2, 0x2

    if-eq p0, v2, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    :cond_3
    :goto_0
    invoke-static {v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEnv(I)I

    move-result p0

    return p0
.end method

.method private setLocalRenderInternal(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;ZZ)I
    .locals 2

    const-string p3, "RtcEngineImpl"

    if-nez p2, :cond_0

    const-string/jumbo p1, "setLocalRenderInternal, uid is null set failed."

    invoke-static {p3, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "EventType: setLocalRenderInternal videoSink is null, ThreadPool  workthreadID"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "EventType: setLocalRenderInternal videoSink:"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", ThreadPool  workthreadID"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    invoke-direct {p2, p1, p3}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Lcom/ss/bytertc/engine/adapter/VideoSinkTask;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public static setParameters(Ljava/lang/String;)I
    .locals 2

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetParameters(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public static setRtcHttpClient(Lcom/ss/bytertc/engine/RTCHttpClient;)V
    .locals 1

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-eqz v0, :cond_0

    sput-object p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->nativeHttpClient:Lcom/ss/bytertc/engine/RTCHttpClient;

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetUpperHttpClient(Z)V

    :cond_0
    return-void
.end method

.method private setupRemoteVideoRenderInternal(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;Ljava/lang/String;ZZ)I
    .locals 0

    const-string p2, "RtcEngineImpl"

    if-nez p3, :cond_0

    const-string p1, "EventType: setupRemoteRenderInternal, uid is null"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "EventType: setupRemoteRenderInternal videoSink is null"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "EventType: setupRemoteRenderInternal canvas:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    invoke-direct {p2, p1, p3}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Lcom/ss/bytertc/engine/adapter/VideoSinkTask;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public EnableRangeAudio(Z)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, EnableRangeAudio failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableRangeAudio(JZ)I

    move-result p1

    return p1
.end method

.method public SetAudioRecvMode(Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, SetAudioRecvMode failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioRecvMode(JI)I

    move-result p1

    return p1
.end method

.method public SetAudioSendMode(Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, SetAudioSendMode failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$RangeAudioMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioSendMode(JI)I

    move-result p1

    return p1
.end method

.method public SetRtcMode(Lcom/ss/bytertc/engine/RTCEngine$RtcMode;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, SetRtcMode failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRtcMode(JI)I

    move-result p1

    return p1
.end method

.method public SetTeamId(Ljava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, SetTeamId failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetTeamId(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public UpdateAudioRecvRange(II)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, UpdateAudioRecvRange failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateAudioRecvRange(JII)I

    move-result p1

    return p1
.end method

.method public UpdateSelfPosition(III)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, UpdateSelfPosition failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateSelfPosition(JIII)I

    move-result p1

    return p1
.end method

.method public adjustAudioMixingPlayoutVolume(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, adjustAudioMixingPlayoutVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeAdjustAudioMixingPlayoutVolume(JI)I

    move-result p1

    return p1
.end method

.method public adjustAudioMixingPublishVolume(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, adjustAudioMixingPublishVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeAdjustAudioMixingPublishVolume(JI)I

    move-result p1

    return p1
.end method

.method public adjustAudioMixingVolume(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, adjustAudioMixingVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeAdjustAudioMixingVolume(JI)I

    move-result p1

    return p1
.end method

.method public appendVideoEffectNodes(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, appendVideoEffectNodes failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeAppendVideoEffectNodes(J[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public checkVideoEffectLicense(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, checkVideoEffectLicense failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {p1, v0, v1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeCheckVideoEffectLicense(Landroid/content/Context;JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public createRoom(Ljava/lang/String;)Lcom/ss/bytertc/engine/IRTCRoom;
    .locals 7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, createRoom failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v3, v4, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeCreateRtcRoom(JLjava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    const-string p1, "createRoom faildd, native room is invalid"

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_2
    new-instance v0, Lcom/ss/bytertc/engine/RTCRoom;

    invoke-direct {v0, p1, v3, v4, p0}, Lcom/ss/bytertc/engine/RTCRoom;-><init>(Ljava/lang/String;JLcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->isMultiRoom:Z

    return-object v0
.end method

.method public disableAudioFrameCallback(Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, disableAudioFrameCallback failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeDisableAudioFrameCallback(JI)V

    return-void
.end method

.method public disableExternalAudioDevice()V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, disableExternalAudioDevice failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeDisableExternalAudioDevice(J)V

    return-void
.end method

.method public disableVirtualBackground()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, disableVirtualBackground failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeDisableVirtualBackground(J)I

    move-result v0

    return v0
.end method

.method public doDestroy()V
    .locals 3

    const-string v0, "destroy RtcEngineImpl."

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, no need to destroy now."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {v0, v1}, Lcom/ss/bytertc/base/utils/NetworkUtils;->unregisterReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/NativePositionAudioRender;->release()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

    :cond_1
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeDestroyEngine(J)V

    invoke-static {}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeClearHardWareEncodeContext()V

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsFront:Z

    iput-boolean v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsVideoMirror:Z

    iget-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->dispose()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    iget-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mScreenFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->dispose()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mScreenFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/bytertc/engine/utils/AppMonitor;->get(Landroid/content/Context;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->appStateCallback:Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/utils/AppMonitor;->unRegister(Lcom/ss/bytertc/engine/utils/AppMonitor$Callback;)Lcom/ss/bytertc/engine/utils/AppMonitor;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/utils/AppMonitor;->release(Landroid/content/Context;)Z

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->setLoggerSink(Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;)V

    return-void
.end method

.method public enableAudioFrameCallback(Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;Lcom/ss/bytertc/engine/data/AudioFormat;)V
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, enableAudioFrameCallback failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioFrameCallbackMethod;->value()I

    move-result p1

    iget-object v2, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v2

    iget-object p2, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result p2

    invoke-static {v0, v1, p1, v2, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableAudioFrameCallback(JIII)V

    return-void
.end method

.method public enableAudioPropertiesReport(Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;)V
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget v2, p1, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->interval:I

    iget-boolean v3, p1, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_spectrum:Z

    iget-boolean p1, p1, Lcom/ss/bytertc/engine/data/AudioPropertiesConfig;->enable_vad:Z

    invoke-static {v0, v1, v2, v3, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableAudioPropertiesReport(JIZZ)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, EnableAudioPropertiesReport failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public enableAutoSubscribe(Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableAutoSubscribe: audio:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", video: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, enableAutoSubscribe failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;->value()I

    move-result p1

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMode;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableAutoSubscribe(JII)I

    return-void
.end method

.method public enableExternalAudioDevice(Lcom/ss/bytertc/engine/data/AudioFormat;Lcom/ss/bytertc/engine/data/AudioFormat;)V
    .locals 8

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, enableExternalAudioDevice failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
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
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v0, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v4

    iget-object p1, p1, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v5

    iget-object p1, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v6

    iget-object p1, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v7

    invoke-static/range {v2 .. v7}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableExternalAudioDevice(JIIII)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "parameter is invalid, EnableExternalAudioDevice failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public enablePlaybackDucking(Z)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, EnablePlaybackDucking failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnablePlaybackDucking(JZ)V

    return-void
.end method

.method public enableSimulcastMode(Z)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoResolutions failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableSimulcastMode(JZ)V

    const/4 p1, 0x0

    return p1
.end method

.method public enableSubscribeLocalStream(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableSubscribeLocalStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, enableSubscribeLocalStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableSubscribeLocalStream(JZ)I

    return-void
.end method

.method public enableVideoEffect(Z)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, enableVideoEffect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableVideoEffect(JZ)I

    move-result p1

    return p1
.end method

.method public enableVirtualBackground(Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;)I
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, -0x1

    const-string v2, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, enableVirtualBackground failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "virtualBackgroundSource is invalid."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;->sourcePath:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, ""

    iput-object v0, p1, Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;->sourcePath:Ljava/lang/String;

    :cond_2
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v2, p1, Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;->sourceType:Lcom/ss/bytertc/engine/data/VirtualBackgroundSourceType;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/VirtualBackgroundSourceType;->ordinal()I

    move-result v2

    iget v3, p1, Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;->sourceColor:I

    iget-object p1, p1, Lcom/ss/bytertc/engine/data/VirtualBackgroundSource;->sourcePath:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableVirtualBackground(JIILjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public enableVocalInstrumentBalance(Z)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, EnableVocalInstrumentBalance failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableVocalInstrumentBalance(JZ)V

    return-void
.end method

.method public feedback(Ljava/util/List;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    sget-boolean v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLibraryLoaded:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->loadSoFile()V

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    iget v2, v2, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->value:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string/jumbo v1, "type"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "problem_desc"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "os_version"

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "network_type"

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeReportFeedback(JLjava/lang/String;)I

    move-result p1

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method public getAudioFrameObserver()Lcom/ss/bytertc/engine/IAudioFrameObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/IAudioFrameObserver;

    return-object v0
.end method

.method public getAudioMixingCurrentPosition()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, getAudioMixingCurrentPosition failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetAudioMixingCurrentPosition(J)I

    move-result v0

    return v0
.end method

.method public getAudioMixingDuration()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, getAudioMixingDuration failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetAudioMixingDuration(J)I

    move-result v0

    return v0
.end method

.method public getAudioMixingManager()Lcom/ss/bytertc/engine/audio/IAudioMixingManager;
    .locals 7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, getAudioMixingManager"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioMixingManager:Lcom/ss/bytertc/engine/AudioMixingManager;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v3, v4}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetAudioMixingManager(J)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    const-string v0, "getAudioMixingManager failed"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_2
    new-instance v0, Lcom/ss/bytertc/engine/AudioMixingManager;

    invoke-direct {v0, v3, v4}, Lcom/ss/bytertc/engine/AudioMixingManager;-><init>(J)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioMixingManager:Lcom/ss/bytertc/engine/AudioMixingManager;

    return-object v0
.end method

.method public getAudioMixingStreamCachedFrameNum()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, getAudioMixingStreamCachedFrameNum failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetAudioMixingStreamCachedFrameNum(J)I

    move-result v0

    return v0
.end method

.method public getAudioProcessor()Lcom/ss/bytertc/engine/IAudioProcessor;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioProcessor:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/IAudioProcessor;

    return-object v0
.end method

.method public getCameraZoomMaxRatio()F
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetCameraZoomMaxRatio(J)F

    move-result v0

    return v0

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method public getCustomVideoPreprocessor()Lcom/ss/bytertc/engine/video/IVideoProcessor;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/video/IVideoProcessor;

    return-object v0
.end method

.method public getEGLContext()Lorg/webrtc/EglBase;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRootEglBase:Lorg/webrtc/EglBase;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getEffectVolume(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, getEffectVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetEffectVolume(JI)I

    move-result p1

    return p1
.end method

.method public getEncodedVideoFrameObserver()Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLocalEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;

    return-object v0
.end method

.method public getExternalVideoEncoderEventHandler()Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mExternalVideoEncoderHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;

    return-object v0
.end method

.method public getFaceDetectionObserver()Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mFaceDetectionObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;

    return-object v0
.end method

.method public getLiveTranscodingObserver()Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLiveTranscodingObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    return-object v0
.end method

.method public getLocalUser()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    return-object v0
.end method

.method public getMetadataObserver()Lcom/ss/bytertc/engine/IMetadataObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mMetadataObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/IMetadataObserver;

    return-object v0
.end method

.method public getPeerOnlineStatus(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetPeerOnlineStatus(JLjava/lang/String;)V

    return-void
.end method

.method public getPositionAudioRender()Lcom/ss/bytertc/engine/audio/IPositionAudioRender;
    .locals 7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, getPositionAudioRender"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v3, v4}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeGetPositionAudioRender(J)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    const-string v0, "getPositionAudioRender failed"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_2
    new-instance v0, Lcom/ss/bytertc/engine/NativePositionAudioRender;

    invoke-direct {v0, v3, v4}, Lcom/ss/bytertc/engine/NativePositionAudioRender;-><init>(J)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPositionAudioRender:Lcom/ss/bytertc/engine/NativePositionAudioRender;

    return-object v0
.end method

.method public getRemoteEncodedVideoFrameObserver()Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRemoteEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;

    return-object v0
.end method

.method public getRoomName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    return-object v0
.end method

.method public getRtcEngineHandler()Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcEngineHandler:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    return-object v0
.end method

.method public getVideoSinkTask()Lcom/ss/bytertc/engine/adapter/VideoSinkTask;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    return-object v0
.end method

.method public initVirtualBackground(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, initVirtualBackground failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {p1, v0, v1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeInitVirtualBackground(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public isCameraTorchSupported()Z
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeIsSupportFlashLight(J)Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public isCameraZoomSupported()Z
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeIsCameraZoomSupported(J)Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public isSpeakerphoneEnabled()Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    return v0
.end method

.method public joinRoom(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;)I
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "joinChannel with token: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , roomId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and uid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->IDLE:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-eq v0, v2, :cond_1

    const/4 p1, -0x4

    return p1

    :cond_1
    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "native engine is invalid, joinChannel failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x3

    return p1

    :cond_2
    const/4 v0, -0x2

    if-nez p3, :cond_3

    const-string/jumbo p1, "userInfo is null, joinChannel failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_3
    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    if-eqz p2, :cond_b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->IN_ROOM:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result p4

    aget p4, v0, p4

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p4, v1, :cond_a

    const/4 v3, 0x3

    if-eq p4, v0, :cond_9

    if-eq p4, v3, :cond_6

    const/4 v0, 0x4

    if-eq p4, v0, :cond_8

    const/4 v1, 0x5

    if-eq p4, v1, :cond_7

    :cond_6
    const/4 v8, 0x0

    goto :goto_1

    :cond_7
    const/4 v8, 0x4

    goto :goto_1

    :cond_8
    const/4 v8, 0x1

    goto :goto_1

    :cond_9
    const/4 v8, 0x3

    goto :goto_1

    :cond_a
    const/4 v8, 0x2

    :goto_1
    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-static/range {v3 .. v8}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeJoinRoom(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;I)I

    move-result p1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    :cond_b
    :goto_2
    const-string p1, "channel is invalid, joinChannel failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_c
    :goto_3
    const-string/jumbo p1, "uid is invalid, joinChannel failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public joinRoom(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCRoomConfig;)I
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "joinChannel with token: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , roomId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and uid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, joinChannel failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x3

    return p1

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->IN_ROOM:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/UserInfo;->getUid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-static/range {v1 .. v6}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeJoinRoomWithRoomConfig(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/UserInfo;Lcom/ss/bytertc/engine/RTCRoomConfig;)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method synthetic lambda$doDestroy$3$com-ss-bytertc-engine-engineimpl-RTCEngineImpl()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mOnDestroyCompletedCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-engineimpl-RTCEngineImpl(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getRtcEngineHandler()Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;->onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Exception in App thread when handler onLoggerMessage , e : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RtcEngineImpl"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method synthetic lambda$new$1$com-ss-bytertc-engine-engineimpl-RTCEngineImpl(I)V
    .locals 3

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    const-string p1, "active"

    goto :goto_0

    :cond_0
    const-string p1, "background"

    :goto_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAppState(JLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$5$com-ss-bytertc-engine-engineimpl-RTCEngineImpl(ILjava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, SetNetworkType failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetNetworkType(JILjava/lang/String;)V

    return-void
.end method

.method public leaveRoom()I
    .locals 2

    const-string v0, "leaveChannel"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, leaveChannel failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->IDLE:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    const-string v0, ""

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mSessionId:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mToken:Ljava/lang/String;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcEngineHandler:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;->onLeaveRoom(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RTCRoomStats;)V

    :cond_2
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeLeaveRoom(J)I

    const/4 v0, 0x0

    return v0
.end method

.method public login(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeLogin(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public logout()V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeLogout(J)V

    return-void
.end method

.method public muteAllRemoteAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "muteAllRemoteAudio: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, muteAllRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteAllRemoteAudio(JI)V

    return-void
.end method

.method public muteAllRemoteVideo(Lcom/ss/bytertc/engine/data/MuteState;)I
    .locals 4

    sget-object v0, Lcom/ss/bytertc/engine/data/MuteState;->MUTE_STATE_ON:Lcom/ss/bytertc/engine/data/MuteState;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "muteAllRemoteVideoStreams: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RtcEngineImpl"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, muteAllRemoteVideoStreams failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteAllRemoteVideo(JI)I

    return v1
.end method

.method public muteAudioPlayback(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteAudioPlayback(JI)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, muteAudioPlayback failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public muteLocalAudio(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "muteLocalAudio "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, muteLocalAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteLocalAudio(JI)V

    return-void
.end method

.method public muteLocalVideo(Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "muteLocalVideo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, muteLocalVideoStream failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteLocalVideo(JI)V

    return-void
.end method

.method public muteRemoteAudio(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "muteRemoteAudio, uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , muted: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, muteRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "muteRemoteAudio, uid is null mute failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteRemoteAudio(JLjava/lang/String;I)V

    return-void
.end method

.method public muteRemoteVideo(Ljava/lang/String;Lcom/ss/bytertc/engine/data/MuteState;)I
    .locals 4

    sget-object v0, Lcom/ss/bytertc/engine/data/MuteState;->MUTE_STATE_ON:Lcom/ss/bytertc/engine/data/MuteState;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "muteRemoteVideoStream, uid: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " , muted: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RtcEngineImpl"

    invoke-static {v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, muteRemoteVideo failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1
    if-nez p1, :cond_2

    const-string p1, "muteRemoteVideoStream, uid is null mute failed"

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_2
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/MuteState;->value()I

    move-result p2

    invoke-static {v2, v3, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeMuteRemoteVideo(JLjava/lang/String;I)I

    return v1
.end method

.method public pauseAllEffects()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, pauseAllEffects failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseAllEffects(J)I

    move-result v0

    return v0
.end method

.method public pauseAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pauseAllSubscribedStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, muteAllRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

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
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseAllSubscribedStream(JI)V

    return-void
.end method

.method public pauseAudioMixing()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, pauseAudioMixing failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseAudioMixing(J)I

    move-result v0

    return v0
.end method

.method public pauseEffect(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, pauseEffect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseEffect(JI)I

    move-result p1

    return p1
.end method

.method public pauseForwardStreamToAllRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePauseForwardStreamToAllRooms(J)I

    return-void

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, pauseForwardStreamToAllRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public playEffect(ILjava/lang/String;ZII)I
    .locals 7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, playEffect failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePlayEffect(JILjava/lang/String;ZII)I

    move-result p1

    return p1
.end method

.method public preloadEffect(ILjava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, preloadEffect failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePreloadEffect(JILjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public publish()I
    .locals 2

    const-string v0, "publish"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, publish failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePublish(J)I

    const/4 v0, 0x0

    return v0
.end method

.method public publishScreen()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, publishScreen failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePublishScreen(J)I

    move-result v0

    return v0
.end method

.method public publishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, publishScreen failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePublishScreenWithMediaStreamType(JI)I

    move-result p1

    return p1
.end method

.method public publishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
    .locals 2

    const-string v0, "publish"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, publish failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePublishStream(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public pullExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v2, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget p1, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    invoke-static {v0, v1, v2, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePullExternalAudioFrame(J[BI)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, -0x2

    :goto_0
    return p1

    :cond_2
    :goto_1
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, pullExternalAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public pushAudioMixingStreamData([BI)Z
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, pushAudioMixingStreamData failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushAudioMixingStreamData(J[BI)Z

    move-result p1

    return p1
.end method

.method public pushExternalAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v2, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget p1, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    invoke-static {v0, v1, v2, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushExternalAudioFrame(J[BI)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, -0x2

    :goto_0
    return p1

    :cond_2
    :goto_1
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, pushExternalAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public pushExternalEncodedVideoFrame(Lcom/ss/bytertc/engine/data/StreamIndex;ILcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;)Z
    .locals 16

    move-object/from16 v0, p3

    invoke-direct/range {p0 .. p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, PushExternalEncodedVideoFrame failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual/range {p1 .. p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v4

    iget-object v6, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->buffer:Ljava/nio/ByteBuffer;

    iget-wide v7, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->timestampUs:J

    iget-wide v9, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->timestampDtsUs:J

    iget v11, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->width:I

    iget v12, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->height:I

    iget-object v5, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->videoCodecType:Lcom/ss/bytertc/engine/data/VideoCodecType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/data/VideoCodecType;->value()I

    move-result v13

    iget-object v5, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->videoPictureType:Lcom/ss/bytertc/engine/data/VideoPictureType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/data/VideoPictureType;->value()I

    move-result v14

    iget-object v0, v0, Lcom/ss/bytertc/engine/mediaio/RTCEncodedVideoFrame;->videoRotation:Lcom/ss/bytertc/engine/data/VideoRotation;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/VideoRotation;->value()I

    move-result v15

    move/from16 v5, p2

    invoke-static/range {v2 .. v15}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushExternalEncodedVideoFrame(JIILjava/nio/ByteBuffer;JJIIIII)Z

    move-result v0

    return v0
.end method

.method public pushExternalVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsUseCustomEglEnv:Z

    invoke-virtual {p0, p1, v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->pushExternalVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Z)Z

    move-result p1

    return p1
.end method

.method public pushExternalVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Z)Z
    .locals 10

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "RtcEngineImpl"

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v3, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "pushExternalVideoFrame: videoFrame is null, drop frame."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    iget-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    if-nez v0, :cond_2

    const-string p2, "pushExternalVideoFrame: not enable external video source, drop frame."

    invoke-static {v2, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v1

    :cond_2
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->retain()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "pushExternalVideoFrame directEncode:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v3, :cond_3

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushExternalByteRtcVideoFrame(JLcom/ss/bytertc/engine/video/VideoFrame;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v3, :cond_7

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    if-nez v0, :cond_4

    const-string p2, "pushExternalVideoFrame failed because no videoFrameConverter"

    invoke-static {v2, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v1

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-virtual {p2, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->convert2WebrtcTextureFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object p2

    goto :goto_0

    :cond_5
    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    invoke-virtual {p2, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->convert2WebrtcI420Frame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_6

    const-string p2, "pushExternalVideoFrame failed because no converted webrtcVideoFrame is null"

    invoke-static {v2, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v1

    :cond_6
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getExternalDataInfo()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getSupplementaryInfo()Ljava/nio/ByteBuffer;

    move-result-object v7

    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move-object v5, p2

    invoke-static/range {v3 .. v9}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushExternalWebrtcVideoFrame(JLorg/webrtc/VideoFrame;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;J)Z

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->release()V

    :cond_7
    :goto_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    const/4 p1, 0x1

    return p1

    :cond_8
    :goto_2
    const-string p2, "pushExternalVideoFrame: native engine is invalid, pushExternalVideoFrame failed."

    invoke-static {v2, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v1
.end method

.method public pushScreenAudioFrame(Lcom/ss/bytertc/engine/utils/AudioFrame;)I
    .locals 8

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v4, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->buffer:[B

    iget v5, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->samples:I

    iget-object v0, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v6

    iget-object p1, p1, Lcom/ss/bytertc/engine/utils/AudioFrame;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result v7

    invoke-static/range {v2 .. v7}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushScreenAudioFrame(J[BIII)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public pushScreenFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)Z
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    const/4 v2, 0x0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v3, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v3, :cond_0

    goto :goto_1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "videoFrame is null, drop frame."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->retain()V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeRawMemory:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v3, :cond_2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushScreenByteRtcFrame(JLcom/ss/bytertc/engine/video/VideoFrame;)Z

    move-result v2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v3, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mScreenFrameConverter:Lcom/ss/bytertc/engine/utils/VideoFrameConverter;

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v2

    :cond_3
    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/utils/VideoFrameConverter;->convert2WebrtcI420Frame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object v0

    if-nez v0, :cond_4

    const-string v0, "pushExternalVideoFrame failed because no converted webrtcVideoFrame is null"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v2

    :cond_4
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativePushScreenFrame(JLorg/webrtc/VideoFrame;)Z

    move-result v2

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame;->release()V

    :cond_5
    :goto_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->release()V

    return v2

    :cond_6
    :goto_1
    const-string p1, "native engine is invalid, pushExternalVideoFrame failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public registerAudioFrameObserver(Lcom/ss/bytertc/engine/IAudioFrameObserver;)I
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, registerAudioFrameObserver failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    if-nez p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioFrameObserver(JLcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcAudioFrameObserver:Lcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioFrameObserver(JLcom/ss/bytertc/engine/handler/RTCAudioFrameObserver;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerFaceDetectionObserver(Lcom/ss/bytertc/engine/video/IFaceDetectionObserver;I)I
    .locals 5

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mFaceDetectionObserver:Ljava/lang/ref/WeakReference;

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, registerFaceDetectionObserver failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterFaceDetectionObserver(JLcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;I)I

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCFaceDetectionObserver:Lcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterFaceDetectionObserver(JLcom/ss/bytertc/engine/handler/RTCFaceDetectionObserver;I)I

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerLocalAudioProcessor(Lcom/ss/bytertc/engine/IAudioProcessor;Lcom/ss/bytertc/engine/data/AudioFormat;)I
    .locals 3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mAudioProcessor:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, registerAudioFrameObserver failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    if-nez p1, :cond_1

    iget-wide p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 v0, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioProcessor(JLcom/ss/bytertc/engine/handler/NativeAudioProcessor;II)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeAudioProcessor:Lcom/ss/bytertc/engine/handler/NativeAudioProcessor;

    iget-object v2, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->sampleRate:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

    move-result v2

    iget-object p2, p2, Lcom/ss/bytertc/engine/data/AudioFormat;->channel:Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

    move-result p2

    invoke-static {v0, v1, p1, v2, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioProcessor(JLcom/ss/bytertc/engine/handler/NativeAudioProcessor;II)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerLocalEncodedVideoFrameObserver(Lcom/ss/bytertc/engine/mediaio/ILocalEncodedVideoFrameObserver;)V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLocalEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, registerAudioFrameObserver failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterLocalEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcLocalEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterLocalEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCLocalEncodedVideoFrameObserver;)V

    :goto_0
    return-void
.end method

.method public registerLocalVideoProcessor(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, registerLocalVideoProcessor failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    if-nez p2, :cond_1

    new-instance p2, Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;

    invoke-direct {p2}, Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;-><init>()V

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcVideoPreprocessor:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    if-eqz v0, :cond_5

    iget-object v2, p2, Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;->required_pixel_format:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {v0, p1, v2}, Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;->registerLocalVideoProcessor(Lcom/ss/bytertc/engine/video/IVideoProcessor;Lcom/ss/bytertc/engine/data/VideoPixelFormat;)I

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mCustomVideoPreprocessor:Ljava/lang/ref/WeakReference;

    iget-object p2, p2, Lcom/ss/bytertc/engine/video/VideoPreprocessorConfig;->required_pixel_format:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p2, v0, :cond_3

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-eq p2, v0, :cond_3

    sget-object p2, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatUnknown:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    :cond_3
    if-nez p1, :cond_4

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterLocalVideoProcessor(JLcom/ss/bytertc/engine/handler/RTCVideoProcessor;I)I

    move-result p1

    return p1

    :cond_4
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcVideoPreprocessor:Lcom/ss/bytertc/engine/handler/RTCVideoProcessor;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterLocalVideoProcessor(JLcom/ss/bytertc/engine/handler/RTCVideoProcessor;I)I

    move-result p1

    return p1

    :cond_5
    :goto_0
    return v1
.end method

.method public registerMetadataObserver(Lcom/ss/bytertc/engine/IMetadataObserver;)V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mMetadataObserver:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, registerMetadataObserver failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetMetadataObserver(JLcom/ss/bytertc/engine/handler/RTCMetadataObserver;)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcMetadataObserver:Lcom/ss/bytertc/engine/handler/RTCMetadataObserver;

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetMetadataObserver(JLcom/ss/bytertc/engine/handler/RTCMetadataObserver;)V

    :goto_0
    return-void
.end method

.method public registerRemoteEncodedVideoFrameObserver(Lcom/ss/bytertc/engine/mediaio/IRemoteEncodedVideoFrameObserver;)V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRemoteEncodedVideoFrameObserver:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, RegisterRemoteEncodedVideoFrameObserver failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterRemoteEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcRemoteEncodedVideoFrameObserver:Lcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRegisterRemoteEncodedVideoFrameObserver(JLcom/ss/bytertc/engine/handler/RTCRemoteEncodedVideoFrameObserver;)V

    :goto_0
    return-void
.end method

.method public removeVideoEffectNodes(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, removeVideoEffectNodes failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRemoveVideoEffectNodes(J[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public replaceBackground(Lcom/ss/bytertc/engine/RTCEngine$BackgroundMode;Lcom/ss/bytertc/engine/RTCEngine$DivideModel;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public requestRemoteVideoKeyFrame(Lcom/ss/bytertc/engine/data/RemoteStreamKey;)V
    .locals 4

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, RequestRemoteVideoKeyFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getRoomId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getStreamIndex()Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, v2, v3, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeRequestRemoteVideoKeyFrame(JLjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public resumeAllEffects()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, resumeAllEffects failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeAllEffects(J)I

    move-result v0

    return v0
.end method

.method public resumeAllSubscribedStream(Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "resumeAllSubscribedStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, muteAllRemoteAudio failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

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
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeAllSubscribedStream(JI)V

    return-void
.end method

.method public resumeAudioMixing()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, resumeAudioMixing failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeAudioMixing(J)I

    move-result v0

    return v0
.end method

.method public resumeEffect(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, resumeEffect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeEffect(JI)I

    move-result p1

    return p1
.end method

.method public resumeForwardStreamToAllRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeResumeForwardStreamToAllRooms(J)I

    return-void

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, resumeForwardStreamToAllRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendRoomBinaryMessage([B)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendCustomMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendRoomBinaryMessage(J[B)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public sendRoomMessage(Ljava/lang/String;)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendCustomMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendRoomMessage(JLjava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public sendSEIMessage(Lcom/ss/bytertc/engine/data/StreamIndex;[BI)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, registerMetadataObserver failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendSEIMessage(JI[BI)I

    move-result p1

    return p1
.end method

.method public sendServerBinaryMessage([B)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendServerBinaryMessage(J[B)J

    move-result-wide v0

    return-wide v0
.end method

.method public sendServerMessage(Ljava/lang/String;)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendServerMessage(JLjava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public sendStreamSyncInfo([BLcom/ss/bytertc/engine/data/StreamSycnInfoConfig;)I
    .locals 8

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v0, p2, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v5

    iget v6, p2, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->repeatCount:I

    const/4 v7, 0x0

    move-object v4, p1

    invoke-static/range {v2 .. v7}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendStreamSyncInfo(J[BIII)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, SendStreamSyncInfo failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public sendUserBinaryMessage(Ljava/lang/String;[B)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "sendBinaryMessage: uid is null send failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x2

    return-wide p1

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendUserBinaryMessage(JLjava/lang/String;[B)J

    move-result-wide p1

    return-wide p1
.end method

.method public sendUserBinaryMessageOutsideRoom(Ljava/lang/String;[B)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "sendUserBinaryMessageOutsideRoom: uid is null send failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x2

    return-wide p1

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendUserBinaryMessageOutsideRoom(JLjava/lang/String;[B)J

    move-result-wide p1

    return-wide p1
.end method

.method public sendUserMessage(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, sendMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "sendMessage: uid is null send failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x2

    return-wide p1

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendUserMessage(JLjava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public sendUserMessageOutsideRoom(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "sendUserMessageOutsideRoom: uid is null send failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, -0x2

    return-wide p1

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSendUserMessageOutsideRoom(JLjava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public setAudioMixingPosition(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setAudioMixingPosition failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioMixingPosition(JI)I

    move-result p1

    return p1
.end method

.method public setAudioMode(I)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    if-eq v1, p1, :cond_1

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setMode(I)V

    :cond_1
    return-void
.end method

.method public setAudioPlaybackDevice(Lcom/ss/bytertc/engine/data/AudioPlaybackDevice;)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAudioPlaybackDevice: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioPlaybackDevice;->value()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setAudioPlaybackDevice failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioPlaybackDevice;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioPlaybackDevice(JI)I

    move-result p1

    return p1
.end method

.method public setAudioPlayoutMixStream(ZII)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setAudioPlayoutMixStream failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioPlayoutMixStream(JZII)V

    return-void
.end method

.method public setAudioProfile(Lcom/ss/bytertc/engine/RTCEngine$AudioProfileType;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAudioProfile:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setAudioProfile failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$AudioProfileType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioProfile(JI)V

    :cond_1
    return-void
.end method

.method public setAudioScenario(Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAudioScenario...audioScenario: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setAudioScenario failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$AudioScenarioType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$AudioScenarioType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v2, 0x4

    if-eq p1, v2, :cond_4

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    :cond_4
    :goto_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioScenario(JI)V

    return-void
.end method

.method public setAudioVolumeIndicationInterval(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAudioVolumeIndicationInterval interval: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setAudioVolumeIndicationInterval failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetAudioVolumeIndicationInterval(JI)V

    return-void
.end method

.method public setBusinessId(Ljava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setBusinessId failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetBusinessId(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setCameraTorch(Lcom/ss/bytertc/engine/RTCEngine$TorchState;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$TorchState;->TORCH_STATE_ON:Lcom/ss/bytertc/engine/RTCEngine$TorchState;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeEnableCameraTorch(JZ)I

    move-result p1

    return p1

    :cond_2
    :goto_1
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setCameraZoomRatio(F)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetCameraZoomRatio(JF)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, PushScreenAudioFrame failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setCaptureVolume(Lcom/ss/bytertc/engine/data/StreamIndex;I)V
    .locals 2

    const-string/jumbo v0, "setCaptureVolume"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setCaptureVolume failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, p2, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetCaptureVolume(JII)V

    return-void
.end method

.method public setCustomizeEncryptHandler(Lcom/ss/bytertc/engine/handler/RTCEncryptHandler;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setCustomizeEncryptHandler failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetCustomizeEncryptHandler(JLcom/ss/bytertc/engine/handler/RTCEncryptHandler;)V

    return-void
.end method

.method public setEarMonitorMode(Lcom/ss/bytertc/engine/data/EarMonitorMode;)V
    .locals 2

    const-string/jumbo v0, "setEarMonitorMode"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setEarMonitorMode failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/EarMonitorMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEarMonitorMode(JI)V

    return-void
.end method

.method public setEarMonitorVolume(I)V
    .locals 2

    const-string/jumbo v0, "setEarMonitorVolume"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setEarMonitorVolume failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEarMonitorVolume(JI)V

    return-void
.end method

.method public setEffectsVolume(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setEffectsVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEffectsVolume(JI)I

    move-result p1

    return p1
.end method

.method public setEncryptInfo(ILjava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setEncryptInfo failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetEncryptInfo(JILjava/lang/String;)V

    return-void
.end method

.method public setExternalVideoEncoderEventHandler(Lcom/ss/bytertc/engine/handler/IExternalVideoEncoderEventHandler;)V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mExternalVideoEncoderHandler:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setExternalVideoEncoderEventHandler failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetExternalVideoEncoderEventHandler(JLcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;)V

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcExVideoEncoderHandler:Lcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetExternalVideoEncoderEventHandler(JLcom/ss/bytertc/engine/handler/RTCExternalVideoEncoderEventHandler;)V

    :goto_0
    return-void
.end method

.method public setInternalEventHandler(Lcom/ss/bytertc/engine/handler/IRTCEngineInternalEventHandler;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEngineInternalEventHandler:Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;

    invoke-virtual {v0, p1}, Lcom/ss/bytertc/engine/handler/RTCEngineInternalEventHandler;->setInternalEventHandler(Lcom/ss/bytertc/engine/handler/IRTCEngineInternalEventHandler;)V

    return-void
.end method

.method public setLocalVideoCanvas(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)I
    .locals 6

    if-nez p2, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "EventType: setLocalVideoCanvas canvas is null"

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v2

    iget-object v3, p2, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iget v4, p2, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iget v5, p2, Lcom/ss/bytertc/engine/VideoCanvas;->background_color:I

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoCanvas(JILandroid/view/View;II)I

    const/4 p1, 0x0

    return p1
.end method

.method public setLocalVideoMirrorMode(Lcom/ss/bytertc/engine/data/MirrorMode;)I
    .locals 4

    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorMode;->MIRROR_MODE_OFF:Lcom/ss/bytertc/engine/data/MirrorMode;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsVideoMirror:Z

    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MirrorMode;->value()I

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoMirrorMode(JI)I

    return v1
.end method

.method public setLocalVideoMirrorType(Lcom/ss/bytertc/engine/data/MirrorType;)I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MirrorType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoMirrorType(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public setLocalVideoSink(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
    .locals 3

    if-nez p1, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "EventType: setupRemoteRenderInternal, streamIndex is null"

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    new-instance v0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-direct {v0, p2}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/video/IVideoSink;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v1, v2, p1, v0, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoSink(JILcom/ss/bytertc/engine/video/IVideoSink;I)I

    return-void
.end method

.method public setLocalVoicePitch(I)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setLocalVoicePitch failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVoicePitch(JI)V

    return-void
.end method

.method public setOnDestroyCompletedCallback(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mOnDestroyCompletedCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public setPlaybackVolume(I)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setPlaybackVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetPlaybackVolume(JI)V

    return-void
.end method

.method public setPublicStreamVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/VideoCanvas;)I
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const-string v4, "RtcEngineImpl"

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "native engine is invalid, setPublicStreamVideoCanvas failed."

    invoke-static {v4, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPlayPublicStream...public stream id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v2, p2, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iget p2, p2, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    invoke-static {v0, v1, p1, v2, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetPublicStreamVideoCanvas(JLjava/lang/String;Landroid/view/View;I)I

    move-result p1

    return p1
.end method

.method public setPublicStreamVideoSink(Ljava/lang/String;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const-string v4, "RtcEngineImpl"

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "native engine is invalid, setPublicStreamVideoSink failed."

    invoke-static {v4, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setPublicStreamVideoSink...public stream id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    new-instance v0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-direct {v0, p2}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/video/IVideoSink;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, p1, v0, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetPublicStreamVideoSink(JLjava/lang/String;Lcom/ss/bytertc/engine/video/IVideoSink;I)V

    return-void
.end method

.method public setPublishFallbackOption(Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setPublishFallbackOption: option: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setPublishFallbackOption failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$PublishFallbackOption;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetPublishFallbackOption(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public setRecordingVolume(I)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setRecordingVolume failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRecordingVolume(JI)V

    return-void
.end method

.method public setRemoteAudioPlaybackVolume(Ljava/lang/String;I)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setRemoteAudioPlaybackVolume failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "setRemoteAudioPlaybackVolume: uid is null adjust failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteAudioPlaybackVolume(JLjava/lang/String;I)V

    return-void
.end method

.method public setRemoteUserPriority(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setRemoteUserPriority: uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", priority: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setRemoteUserPriority failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    if-nez p1, :cond_1

    const-string/jumbo p1, "setRemoteUserPriority: uid is null set failed"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/RTCEngine$RemoteUserPriority;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteUserPriority(JLjava/lang/String;I)I

    const/4 p1, 0x0

    return p1
.end method

.method public setRemoteVideoCanvas(Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/VideoCanvas;)I
    .locals 7

    if-eqz p3, :cond_1

    iget-object p1, p3, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v2, p3, Lcom/ss/bytertc/engine/VideoCanvas;->uid:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v3

    iget-object v4, p3, Lcom/ss/bytertc/engine/VideoCanvas;->renderView:Landroid/view/View;

    iget v5, p3, Lcom/ss/bytertc/engine/VideoCanvas;->renderMode:I

    iget v6, p3, Lcom/ss/bytertc/engine/VideoCanvas;->background_color:I

    invoke-static/range {v0 .. v6}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteVideoCanvas(JLjava/lang/String;ILandroid/view/View;II)I

    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const-string p1, "RtcEngineImpl"

    const-string p2, "EventType: setupRemoteVideo canvas or uid is null"

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setRemoteVideoConfig(Ljava/lang/String;Lcom/ss/bytertc/engine/data/RemoteVideoConfig;)I
    .locals 6

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setVideoResolutions failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getWidth()I

    move-result v3

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getHeight()I

    move-result v4

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig;->getFrameRateRation()Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/RemoteVideoConfig$FrameRateRation;->value()I

    move-result v5

    move-object v2, p1

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteVideoConfig(JLjava/lang/String;III)V

    const/4 p1, 0x0

    return p1
.end method

.method public setRemoteVideoSink(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/video/IVideoSink;I)V
    .locals 8

    const-string v0, "RtcEngineImpl"

    if-nez p1, :cond_0

    const-string p1, "EventType: setupRemoteRenderInternal, streamKey is null"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getStreamIndex()Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "EventType: setupRemoteRenderInternal, streamIndex is null"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getRoomId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getRoomId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getRoomId()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const-string v0, ""

    :goto_1
    move-object v3, v0

    if-eqz p2, :cond_5

    new-instance v0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-direct {v0, p2}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/video/IVideoSink;)V

    move-object v6, v0

    goto :goto_2

    :cond_5
    const/4 p2, 0x0

    move-object v6, p2

    :goto_2
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getStreamIndex()Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v5

    move v7, p3

    invoke-static/range {v1 .. v7}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteVideoSink(JLjava/lang/String;Ljava/lang/String;ILcom/ss/bytertc/engine/video/IVideoSink;I)I

    return-void
.end method

.method public setRtcEngineEventHandler(Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;)V
    .locals 2

    const-string v0, "RtcEngineImpl"

    const-string/jumbo v1, "setRtcEngineEventHandler"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRtcEngineHandler:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public setRuntimeParameters(Lorg/json/JSONObject;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, SetRuntimeParameters failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    if-nez p1, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRuntimeParameters(JLjava/lang/String;)V

    return-void
.end method

.method public setScreenAudioSourceType(Lcom/ss/bytertc/engine/data/AudioSourceType;)V
    .locals 2

    const-string v0, "SetScreenAudioSourceType"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, SetScreenAudioSourceType failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/AudioSourceType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetScreenAudioSourceType(JI)V

    return-void
.end method

.method public setScreenAudioStreamIndex(Lcom/ss/bytertc/engine/data/StreamIndex;)V
    .locals 2

    const-string v0, "SetScreenAudioStreamIndex"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, SetScreenAudioStreamIndex failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetScreenAudioStreamIndex(JI)V

    return-void
.end method

.method public setScreenVideoEncoderConfig(Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEncoderConfig failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;

    invoke-direct {v0, p1}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;-><init>(Lcom/ss/bytertc/engine/VideoEncoderConfig;)V

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetScreenVideoEncoderConfig(JLcom/ss/bytertc/engine/InternalVideoEncoderConfig;)I

    move-result p1

    return p1
.end method

.method public setServerParams(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetServerParams(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSubscribeFallbackOption(Lcom/ss/bytertc/engine/RTCEngine$SubscribeFallbackOptions;)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setRemoteSubscribeFallbackOption: option: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setRemoteSubscribeFallbackOption failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeFallbackOptions;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetRemoteSubscribeFallbackOption(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public setUserRole(Lcom/ss/bytertc/engine/RTCEngine$ClientRole;)I
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setUserRole. role : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setUserRole failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    :cond_1
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetUserRole(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public setUserVisibility(Z)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setUserVisibility. enable : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setUserVisibility failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetUserVisibility(JZ)I

    const/4 p1, 0x0

    return p1
.end method

.method public setVideoCaptureConfig(Lcom/ss/bytertc/engine/video/VideoCaptureConfig;)I
    .locals 4

    const-string v0, "RtcEngineImpl"

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoCaptureConfig: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoCaptureConfig;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/ss/bytertc/engine/InternalVideoCaptureConfig;

    iget-object v1, p1, Lcom/ss/bytertc/engine/video/VideoCaptureConfig;->capturePreference:Lcom/ss/bytertc/engine/video/VideoCaptureConfig$CapturePreference;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/video/VideoCaptureConfig$CapturePreference;->getValue()I

    move-result v1

    iget v2, p1, Lcom/ss/bytertc/engine/video/VideoCaptureConfig;->width:I

    iget v3, p1, Lcom/ss/bytertc/engine/video/VideoCaptureConfig;->height:I

    iget p1, p1, Lcom/ss/bytertc/engine/video/VideoCaptureConfig;->frameRate:I

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/ss/bytertc/engine/InternalVideoCaptureConfig;-><init>(IIII)V

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoCaptureConfig(JLcom/ss/bytertc/engine/InternalVideoCaptureConfig;)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const-string p1, "native engine is invalid or videoCaptureConfig is null, setVideoCaptureConfig failed."

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setVideoDecoderConfig(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/video/VideoDecoderConfig;)V
    .locals 6

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, SetVideoDecoderConfig failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getRoomId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->getStreamIndex()Lcom/ss/bytertc/engine/data/StreamIndex;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v4

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/video/VideoDecoderConfig;->value()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoDecoderConfig(JLjava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public setVideoEffectAlgoModelPath(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEffectAlgoModelPath failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectAlgoModelPath(JLjava/lang/String;)V

    return-void
.end method

.method public setVideoEffectAlgoModelResourceFinder(JJ)I
    .locals 6

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setVideoEffectAlgoModelResourceFinder failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectAlgoModelResourceFinder(JJJ)I

    move-result p1

    return p1
.end method

.method public setVideoEffectColorFilter(Ljava/lang/String;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEffectColorFilter failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectColorFilter(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setVideoEffectColorFilterIntensity(F)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEffectColorFilterIntensity failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectColorFilterIntensity(JF)I

    move-result p1

    return p1
.end method

.method public setVideoEffectExpressionDetect(Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEffectExpressionDetect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/InternalExpressDetectConfig;

    invoke-direct {v0, p1}, Lcom/ss/bytertc/engine/InternalExpressDetectConfig;-><init>(Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;)V

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectExpressionDetect(JLcom/ss/bytertc/engine/InternalExpressDetectConfig;)I

    move-result p1

    return p1
.end method

.method public setVideoEffectNodes(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoEffectPath failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEffectNodes(J[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setVideoEncoderConfig(Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoResolutions failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/ss/bytertc/engine/VideoEncoderConfig;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setVideoEncoderConfig([Lcom/ss/bytertc/engine/VideoEncoderConfig;)I

    move-result p1

    return p1
.end method

.method public setVideoEncoderConfig(Lcom/ss/bytertc/engine/data/StreamIndex;Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ss/bytertc/engine/data/StreamIndex;",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;)I"
        }
    .end annotation

    if-nez p2, :cond_0

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const-string v1, "RtcEngineImpl"

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, setVideoResolutions failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/bytertc/engine/VideoStreamDescription;

    sget-object v3, Lcom/ss/bytertc/engine/data/StreamIndex;->STREAM_INDEX_MAIN:Lcom/ss/bytertc/engine/data/StreamIndex;

    if-ne p1, v3, :cond_2

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/VideoStreamDescription;->isValid()Z

    move-result v3

    if-nez v3, :cond_2

    const-string/jumbo p1, "setVideoResolutions with illegal params"

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_2
    new-instance v3, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;

    invoke-direct {v3, v2}, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;-><init>(Lcom/ss/bytertc/engine/VideoStreamDescription;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v1, v2, p1, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEncoderConfig(JILjava/util/List;)V

    const/4 p1, 0x0

    return p1
.end method

.method public setVideoEncoderConfig(Ljava/util/List;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->ORIENTATION_MODE_ADAPTIVE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    invoke-virtual {p0, p1, v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setVideoEncoderConfig(Ljava/util/List;Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)I

    move-result p1

    return p1
.end method

.method public setVideoEncoderConfig(Ljava/util/List;Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/bytertc/engine/VideoStreamDescription;",
            ">;",
            "Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;",
            ")I"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setVideoResolutions failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-static {}, Lcom/ss/bytertc/engine/data/RTCData;->instance()Lcom/ss/bytertc/engine/data/RTCData;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/data/RTCData;->setOrientationMode(Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;)V

    sget-object p2, Lcom/ss/bytertc/engine/data/StreamIndex;->STREAM_INDEX_MAIN:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-virtual {p0, p2, p1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setVideoEncoderConfig(Lcom/ss/bytertc/engine/data/StreamIndex;Ljava/util/List;)I

    const/4 p1, 0x0

    return p1
.end method

.method public setVideoEncoderConfig([Lcom/ss/bytertc/engine/VideoEncoderConfig;)I
    .locals 6

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    const/4 v1, -0x1

    const-string v2, "RtcEngineImpl"

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, setVideoEncoderConfig failed."

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    if-nez p1, :cond_1

    return v1

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p1, v3

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/VideoEncoderConfig;->isValid()Z

    move-result v5

    if-nez v5, :cond_2

    const-string/jumbo p1, "setVideoEncoderConfig with illegal params"

    invoke-static {v2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_2
    new-instance v5, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;

    invoke-direct {v5, v4}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;-><init>(Lcom/ss/bytertc/engine/VideoEncoderConfig;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoEncoderConfigV2(JLjava/util/List;)I

    move-result p1

    return p1
.end method

.method public setVideoInputType(Lcom/ss/bytertc/engine/data/MediaInputType;)V
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/MediaInputType;->MEDIA_INPUT_TYPE_EXTERNAL:Lcom/ss/bytertc/engine/data/MediaInputType;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoInputType failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MediaInputType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoInputType(JI)V

    return-void
.end method

.method public setVideoRotationMode(Lcom/ss/bytertc/engine/data/VideoRotationMode;)I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/VideoRotationMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoRotationMode(JI)I

    move-result p1

    return p1
.end method

.method public setVideoSourceType(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/VideoSourceType;)V
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_EXTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setVideoInputType failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/VideoSourceType;->value()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoSourceTypeWithStreamId(JII)V

    iget-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    if-eqz p1, :cond_2

    iget-wide p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    sget-object v0, Lcom/ss/bytertc/engine/data/MirrorMode;->MIRROR_MODE_OFF:Lcom/ss/bytertc/engine/data/MirrorMode;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/MirrorMode;->value()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoMirrorMode(JI)I

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/data/MirrorMode;->MIRROR_MODE_OFF:Lcom/ss/bytertc/engine/data/MirrorMode;

    iget-boolean p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsVideoMirror:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsFront:Z

    if-eqz p2, :cond_3

    sget-object p1, Lcom/ss/bytertc/engine/data/MirrorMode;->MIRROR_MODE_ON:Lcom/ss/bytertc/engine/data/MirrorMode;

    :cond_3
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/MirrorMode;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetLocalVideoMirrorMode(JI)I

    :goto_1
    return-void
.end method

.method public setVideoSourceType(Lcom/ss/bytertc/engine/data/VideoSourceType;)V
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoSourceType;->VIDEO_SOURCE_TYPE_EXTERNAL:Lcom/ss/bytertc/engine/data/VideoSourceType;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUseExtVideoSource:Z

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, setVideoInputType failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/VideoSourceType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVideoSourceType(JI)V

    return-void
.end method

.method public setVoiceChangerType(Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setVoiceChangerType...voiceChanger: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, setVoiceChangerType failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceChangerType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$VoiceChangerType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x5

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x3

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x1

    :goto_0
    :pswitch_5
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVoiceChangerType(JI)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setVoiceReverbType(Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setVoiceReverbType...voiceReverb: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, setVoiceReverbType failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$VoiceReverbType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x5

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x3

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x1

    :goto_0
    :pswitch_5
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVoiceReverbType(JI)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setVolumeOfEffect(II)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, setVolumeOfEffect failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSetVolumeOfEffect(JII)I

    move-result p1

    return p1
.end method

.method public setupLocalVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "RtcEngineImpl"

    if-nez p2, :cond_0

    const-string p1, "EventType: setupLocalVideoRender, uid is null"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "EventType: setupLocalVideoRender deprecatedVideoSink is null"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "EventType: setupLocalVideoRender canvas:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    invoke-direct {p2, p1, v0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Lcom/ss/bytertc/engine/adapter/VideoSinkTask;)V

    invoke-interface {p1}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onInitialize()Z

    invoke-interface {p1}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onStart()Z

    move-object p1, p2

    :goto_0
    sget-object p2, Lcom/ss/bytertc/engine/data/StreamIndex;->STREAM_INDEX_MAIN:Lcom/ss/bytertc/engine/data/StreamIndex;

    const/4 v0, 0x1

    invoke-virtual {p0, p2, p1, v0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setLocalVideoSink(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/video/IVideoSink;I)V

    const/4 p1, 0x0

    return p1
.end method

.method public setupRemoteVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    invoke-virtual {p0, p1, v0, p2}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setupRemoteVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public setupRemoteVideoRender(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string p2, "RtcEngineImpl"

    if-nez p3, :cond_0

    const-string p1, "EventType: setupRemoteVideoRender, uid is null"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "EventType: setupRemoteVideoRender deprecatedVideoSink is null"

    invoke-static {p2, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EventType: setupLocalVideoRender canvas:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    invoke-direct {p2, p1, v0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;-><init>(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Lcom/ss/bytertc/engine/adapter/VideoSinkTask;)V

    invoke-interface {p1}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onInitialize()Z

    invoke-interface {p1}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onStart()Z

    move-object p1, p2

    :goto_0
    new-instance p2, Lcom/ss/bytertc/engine/data/RemoteStreamKey;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    sget-object v1, Lcom/ss/bytertc/engine/data/StreamIndex;->STREAM_INDEX_MAIN:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-direct {p2, v0, p3, v1}, Lcom/ss/bytertc/engine/data/RemoteStreamKey;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p2, p1, p3}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->setRemoteVideoSink(Lcom/ss/bytertc/engine/data/RemoteStreamKey;Lcom/ss/bytertc/engine/video/IVideoSink;I)V

    const/4 p1, 0x0

    return p1
.end method

.method public startASR(Lcom/ss/bytertc/engine/data/RTCASRConfig;Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;)V
    .locals 11

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, startASR"

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_7

    if-nez p1, :cond_1

    goto :goto_5

    :cond_1
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->userId:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_2

    move-object v5, v1

    goto :goto_0

    :cond_2
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->userId:Ljava/lang/String;

    move-object v5, v0

    :goto_0
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->appId:Ljava/lang/String;

    if-nez v0, :cond_3

    move-object v6, v1

    goto :goto_1

    :cond_3
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->appId:Ljava/lang/String;

    move-object v6, v0

    :goto_1
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->accessToken:Ljava/lang/String;

    if-nez v0, :cond_4

    move-object v7, v1

    goto :goto_2

    :cond_4
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->accessToken:Ljava/lang/String;

    move-object v7, v0

    :goto_2
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->secretKey:Ljava/lang/String;

    if-nez v0, :cond_5

    move-object v8, v1

    goto :goto_3

    :cond_5
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->secretKey:Ljava/lang/String;

    move-object v8, v0

    :goto_3
    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->authorizationType:Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/RTCASRConfig$ASRAuthorizationType;->value()I

    move-result v9

    iget-object v0, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->cluster:Ljava/lang/String;

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    iget-object v1, p1, Lcom/ss/bytertc/engine/data/RTCASRConfig;->cluster:Ljava/lang/String;

    :goto_4
    move-object v10, v1

    iget-object p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCASREngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;

    invoke-virtual {p1, p2}, Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;->setAsrEventHandler(Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;)V

    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object v4, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRTCASREngineEventHandler:Lcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;

    invoke-static/range {v2 .. v10}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartASR(JLcom/ss/bytertc/engine/handler/RTCASREngineEventHandler;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    :cond_7
    :goto_5
    return-void
.end method

.method public startAudioCapture()V
    .locals 2

    const-string/jumbo v0, "startAudioCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, startAudioCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartAudioCapture(J)V

    return-void
.end method

.method public startAudioMixing(Ljava/lang/String;ZZI)I
    .locals 6

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, startAudioMixing failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartAudioMixing(JLjava/lang/String;ZZI)I

    move-result p1

    return p1
.end method

.method public startCloudRendering(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, startCloudRendering failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string/jumbo v0, "started"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getCloudRenderingInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateCloudRending(JLjava/lang/String;)V

    return-void
.end method

.method public startFileRecording(Lcom/ss/bytertc/engine/data/StreamIndex;Lcom/ss/bytertc/engine/data/RecordingConfig;Lcom/ss/bytertc/engine/RTCEngine$RecordingType;)I
    .locals 6

    const-string/jumbo v0, "startFileRecording"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, startFileRecording failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v2

    iget-object v3, p2, Lcom/ss/bytertc/engine/data/RecordingConfig;->dirPath:Ljava/lang/String;

    iget-object p1, p2, Lcom/ss/bytertc/engine/data/RecordingConfig;->recordingFileType:Lcom/ss/bytertc/engine/type/RecordingFileType;

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/type/RecordingFileType;->value()I

    move-result v4

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/RTCEngine$RecordingType;->value()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartFileRecording(JILjava/lang/String;II)I

    move-result p1

    return p1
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

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-eqz v5, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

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
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartForwardStreamToRooms(JLjava/util/List;)I

    move-result p1

    return p1

    :cond_3
    :goto_1
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, startForwardStreamToRooms failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4
.end method

.method public startLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V
    .locals 2

    iput-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLiveTranscodingObserver:Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mTranscodingObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p3}, Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;->setUserObserver(Lcom/ss/bytertc/engine/live/ILiveTranscodingObserver;)V

    :cond_0
    const-string p3, "enableLiveTranscoding..."

    const-string v0, "RtcEngineImpl"

    invoke-static {v0, p3}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_1

    const-string p1, "enableLiveTranscoding...liveTranscode is null, no effect, please check."

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p1, "native engine is invalid, enableLiveTranscoding failed."

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEnableTranscode:Z

    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    const-string/jumbo p3, "started"

    invoke-virtual {p2, p3}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mLiveTranscoding:Lcom/ss/bytertc/engine/live/LiveTranscoding;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/live/LiveTranscoding;->getTranscodeMessage()Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_3

    return-void

    :cond_3
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "enableLiveTranscoding...liveTranscodeJson: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-object p3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mTranscodingObserver:Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartLiveTranscoding(JLjava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscodingObserver;)V

    return-void
.end method

.method public startNetworkDetection(ZIZI)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;
    .locals 7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, sendCustomMessage failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    move-result-object p1

    const/4 p2, -0x1

    aget-object p1, p1, p2

    return-object p1

    :cond_0
    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    move-result-object v0

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v1 .. v6}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartNetworkProbe(JZIZI)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public startPlayPublicStream(Ljava/lang/String;)I
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const-string v4, "RtcEngineImpl"

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "native engine is invalid, startPlayPublicStream failed."

    invoke-static {v4, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPlayPublicStream...public stream id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartPlayPublicStream(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public startPushPublicStream(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    const-string v5, "RtcEngineImpl"

    cmp-long v6, v0, v2

    if-nez v6, :cond_0

    const-string p1, "native engine is invalid, startPushPublicStream failed."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    if-nez p2, :cond_1

    const-string/jumbo p1, "startPushPublicStream failed for publicStreaming is null."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_1
    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setRoomId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setUserId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2, p1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setPublicStreamId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    const-string/jumbo v0, "started"

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->getPublicStreamMessage()Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_2

    const-string p1, "public stream parameter is invalid, startPushPublicStream failed."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_2
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPushPublicStream...public stream parameter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartPushPublicStream(JLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public startScreenAudioCapture()V
    .locals 2

    const-string v0, "StartScreenAudioCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, StartScreenAudioCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartScreenAudioCapture(J)V

    return-void
.end method

.method public startScreenCapture(Lcom/ss/bytertc/engine/data/ScreenMediaType;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "StartScreenAudioCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, StopScreenAudioCapture failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/ScreenMediaType;->value()I

    move-result p1

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartScreenCapture(JILandroid/content/Intent;)V

    return-void
.end method

.method public startScreenSharing(Landroid/content/Intent;Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, startScreenSharing failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/InternalScreenSharingParams;

    invoke-direct {v0, p2}, Lcom/ss/bytertc/engine/InternalScreenSharingParams;-><init>(Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)V

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, p1, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartScreenSharing(JLandroid/content/Intent;Lcom/ss/bytertc/engine/InternalScreenSharingParams;)I

    move-result p1

    return p1
.end method

.method public startScreenVideoCapture(Landroid/content/Intent;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, startScreenVideoCapture failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartScreenVideoCapture(JLandroid/content/Intent;)I

    move-result p1

    return p1
.end method

.method public startVideoCapture()V
    .locals 2

    const-string/jumbo v0, "startVideoCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, startVideoCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStartVideoCapture(J)V

    return-void
.end method

.method public stopASR()V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopASR"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopASR(J)V

    return-void
.end method

.method public stopAllEffects()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopAllEffects failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopAllEffects(J)I

    move-result v0

    return v0
.end method

.method public stopAudioCapture()V
    .locals 2

    const-string/jumbo v0, "stopAudioCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, stopAudioCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopAudioCapture(J)V

    return-void
.end method

.method public stopAudioMixing()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopAudioMixing failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopAudioMixing(J)V

    const/4 v0, 0x0

    return v0
.end method

.method public stopCloudRendering()V
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopCloudRendering failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string/jumbo v0, "stopped"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getCloudRenderingInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateCloudRending(JLjava/lang/String;)V

    return-void
.end method

.method public stopEffect(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, stopEffect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopEffect(JI)I

    move-result p1

    return p1
.end method

.method public stopFileRecording(Lcom/ss/bytertc/engine/data/StreamIndex;)V
    .locals 2

    const-string/jumbo v0, "stopFileRecording"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, stopFileRecording failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopFileRecording(JI)V

    return-void
.end method

.method public stopForwardStreamToRooms()V
    .locals 5

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopForwardStreamToRooms(J)I

    return-void

    :cond_1
    :goto_0
    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopForwardStreamToRooms failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stopLiveTranscoding(Ljava/lang/String;)V
    .locals 2

    const-string v0, "disableLiveTranscoding..."

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mEnableTranscode:Z

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, disableLiveTranscoding failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopLiveTranscoding(JLjava/lang/String;)V

    return-void
.end method

.method public stopNetworkDetection()V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, sendCustomMessage failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopNetworkProbe(J)V

    return-void
.end method

.method public stopPlayPublicStream(Ljava/lang/String;)I
    .locals 6

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const-string v4, "RtcEngineImpl"

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    const-string p1, "native engine is invalid, stopPlayPublicStream failed."

    invoke-static {v4, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPlayPublicStream...public stream id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopPlayPublicStream(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public stopPushPublicStream(Ljava/lang/String;)I
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    const-string v5, "RtcEngineImpl"

    cmp-long v6, v0, v2

    if-nez v6, :cond_0

    const-string p1, "native engine is invalid, stopPushPublicStream failed."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    if-nez v0, :cond_1

    const-string/jumbo p1, "stopPushPublicStream failed for publicStreaming is null."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_1
    const-string/jumbo v1, "stopped"

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopPushPublicStream(JLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public stopScreenAudioCapture()V
    .locals 2

    const-string v0, "StopScreenAudioCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, StopScreenAudioCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopScreenAudioCapture(J)V

    return-void
.end method

.method public stopScreenCapture()V
    .locals 2

    const-string v0, "StopScreenCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, StopScreenAudioCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopScreenCapture(J)V

    return-void
.end method

.method public stopScreenSharing()I
    .locals 1

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->stopScreenVideoCapture()I

    move-result v0

    return v0
.end method

.method public stopScreenVideoCapture()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, stopScreenCapture failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopScreenVideoCapture(J)I

    move-result v0

    return v0
.end method

.method public stopVideoCapture()V
    .locals 2

    const-string/jumbo v0, "stopVideoCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, stopVideoCapture failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeStopVideoCapture(J)V

    return-void
.end method

.method public subscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "subscribeScreen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, subscribeScreen failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "subscribeStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public subscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/SubscribeConfig;)V
    .locals 13

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "subscribeStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", info:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    const-string v1, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/ss/bytertc/engine/SubscribeConfig;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-wide v2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget-boolean v5, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->isScreen:Z

    iget-boolean v6, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->subVideo:Z

    iget-boolean v7, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->subAudio:Z

    iget v8, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->videoIndex:I

    iget-object v0, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->svcLayer:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->getValue()I

    move-result v9

    iget v10, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_width:I

    iget v11, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_height:I

    iget v12, p2, Lcom/ss/bytertc/engine/SubscribeConfig;->sub_video_index:I

    move-object v4, p1

    invoke-static/range {v2 .. v12}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSubscribeStream(JLjava/lang/String;ZZZIIIII)V

    :cond_2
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
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "subscribeUserStream: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isScreen: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mediaType: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", info: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p4, :cond_1

    const-string v0, "null"

    goto :goto_1

    :cond_1
    invoke-virtual {p4}, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "RtcEngineImpl"

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p4, :cond_7

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    sget-object p2, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result p3

    aget p2, p2, p3

    if-eq p2, v1, :cond_3

    const/4 p3, 0x2

    if-eq p2, p3, :cond_6

    const/4 v1, 0x3

    if-eq p2, v1, :cond_5

    const/4 p3, 0x4

    if-eq p2, p3, :cond_4

    :cond_3
    const/4 v7, 0x0

    goto :goto_2

    :cond_4
    const/4 v7, 0x3

    goto :goto_2

    :cond_5
    const/4 v7, 0x2

    goto :goto_2

    :cond_6
    const/4 v7, 0x1

    :goto_2
    iget-wide v3, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->getVideoIndex()I

    move-result v8

    invoke-virtual {p4}, Lcom/ss/bytertc/engine/SubscribeVideoConfig;->getPriority()I

    move-result v9

    move-object v5, p1

    invoke-static/range {v3 .. v9}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSubscribeUserStream(JLjava/lang/String;ZIII)V

    :cond_7
    return-void
.end method

.method public switchCamera(Lcom/ss/bytertc/engine/data/CameraId;)I
    .locals 2

    const-string/jumbo v0, "switchCamera"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, switchCamera failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/CameraId;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeSwitchCamera(JI)I

    iget-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsFront:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mIsFront:Z

    const/4 p1, 0x0

    return p1
.end method

.method public unSubscribe(Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unSubscribe: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, unSubscribe failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnSubscribe(JLjava/lang/String;Z)I

    return-void
.end method

.method public unloadAllEffects()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, unloadAllEffects failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnloadAllEffects(J)I

    move-result v0

    return v0
.end method

.method public unloadEffect(I)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, unloadEffect failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnloadEffect(JI)I

    move-result p1

    return p1
.end method

.method public unpublish()I
    .locals 2

    const-string/jumbo v0, "unpublish"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "native engine is invalid, unpublish failed."

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnPublish(J)I

    const/4 v0, 0x0

    return v0
.end method

.method public unpublishScreen()I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RtcEngineImpl"

    const-string v1, "native engine is invalid, unpublishScreen failed."

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnpublishScreen(J)I

    move-result v0

    return v0
.end method

.method public unpublishScreen(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, publishScreen failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnpublishScreenWithMediaStreamType(JI)I

    move-result p1

    return p1
.end method

.method public unpublishStream(Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)I
    .locals 2

    const-string/jumbo v0, "unpublishStream"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, unpublishStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p1, p1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnpublishStream(JI)I

    const/4 p1, 0x0

    return p1
.end method

.method public unsubscribeScreen(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unsubscribeScreen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnsubscribeScreenWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public unsubscribeStream(Ljava/lang/String;Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "unsubscribeStream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", MediaStreamType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, subscribeStream failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    iget p2, p2, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUnsubscribeStreamWithMediaStreamType(JLjava/lang/String;I)V

    return-void
.end method

.method public updateCloudRendering(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, updateCloudRendering failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "changed"

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->getCloudRenderingInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateCloudRending(JLjava/lang/String;)V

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

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-eqz v5, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mState:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    sget-object v1, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;->DESTORY:Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl$State;

    if-ne v0, v1, :cond_0

    goto :goto_1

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
    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateForwardStreamToRooms(JLjava/util/List;)I

    move-result p1

    return p1

    :cond_3
    :goto_1
    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, updateForwardStreamToRooms failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4
.end method

.method public updateLiveTranscoding(Ljava/lang/String;Lcom/ss/bytertc/engine/live/LiveTranscoding;)V
    .locals 3

    const-string/jumbo v0, "updateLiveTranscoding..."

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const-string/jumbo p1, "updateLiveTranscoding...mLiveTranscoding is null, no effect, please check."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "native engine is invalid, updateLiveTranscoding failed."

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

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateLiveTranscoding(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public updateLocalVideoCanvas(Lcom/ss/bytertc/engine/data/StreamIndex;II)I
    .locals 2

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result p1

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateLocalVideoCanvas(JIII)I

    const/4 p1, 0x0

    return p1
.end method

.method public updateLoginToken(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, sendBinaryMessage failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateLoginToken(JLjava/lang/String;)V

    return-void
.end method

.method public updatePublicStreamParam(Ljava/lang/String;Lcom/ss/bytertc/engine/publicstream/PublicStreaming;)I
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    const-wide/16 v2, -0x1

    const/4 v4, -0x1

    const-string v5, "RtcEngineImpl"

    cmp-long v6, v0, v2

    if-nez v6, :cond_0

    const-string p1, "native engine is invalid, updatePublicStreamParam failed."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    if-nez p2, :cond_1

    const-string/jumbo p1, "updatePublicStreamParam failed for publicStreaming is null."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_1
    iput-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mRoom:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setRoomId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    iget-object v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mUser:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setUserId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2, p1}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setPublicStreamId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    const-string v0, "layoutChanged"

    invoke-virtual {p2, v0}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->setAction(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mPublicStreaming:Lcom/ss/bytertc/engine/publicstream/PublicStreaming;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/publicstream/PublicStreaming;->getPublicStreamMessage()Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_2

    const-string p1, "public stream parameter is invalid, updatePublicStreamParam failed."

    invoke-static {v5, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_2
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updatePublicStreamParam...public stream parameter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdatePublicStreamParam(JLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updateRemoteVideoCanvas(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;II)V
    .locals 7

    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p3}, Lcom/ss/bytertc/engine/data/StreamIndex;->value()I

    move-result v4

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateRemoteVideoCanvas(JLjava/lang/String;Ljava/lang/String;III)I

    return-void
.end method

.method public updateScreenCapture(Lcom/ss/bytertc/engine/data/ScreenMediaType;)V
    .locals 2

    const-string v0, "UpdateScreenCapture"

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, StopScreenAudioCapture failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/data/ScreenMediaType;->value()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateScreenCapture(JI)V

    return-void
.end method

.method public updateScreenSharingParameters(Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)I
    .locals 3

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string v0, "native engine is invalid, updateScreenSharingParameters failed."

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v0, Lcom/ss/bytertc/engine/InternalScreenSharingParams;

    invoke-direct {v0, p1}, Lcom/ss/bytertc/engine/InternalScreenSharingParams;-><init>(Lcom/ss/bytertc/engine/video/ScreenSharingParameters;)V

    iget-wide v1, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateScreenSharingParameters(JLcom/ss/bytertc/engine/InternalScreenSharingParams;)I

    move-result p1

    return p1
.end method

.method public updateToken(Ljava/lang/String;)I
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updateToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RtcEngineImpl"

    invoke-static {v1, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "native engine is invalid, updateToken failed."

    invoke-static {v1, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateToken(JLjava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public updateVideoEffectNode(Ljava/lang/String;Ljava/lang/String;F)I
    .locals 2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->engineInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "RtcEngineImpl"

    const-string p2, "native engine is invalid, updateVideoEffect failed."

    invoke-static {p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    return p1

    :cond_0
    iget-wide v0, p0, Lcom/ss/bytertc/engine/engineimpl/RTCEngineImpl;->mNativeEngine:J

    invoke-static {v0, v1, p1, p2, p3}, Lcom/ss/bytertc/engine/NativeFunctions;->nativeUpdateVideoEffectNode(JLjava/lang/String;Ljava/lang/String;F)I

    move-result p1

    return p1
.end method

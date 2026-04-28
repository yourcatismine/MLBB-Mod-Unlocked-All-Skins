.class public final Lcom/moba/unityplugin/MobaGameUnityActivity;
.super Lcom/unity3d/player/UnityPlayerActivity;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;
.implements Lcom/moba/sevenzip/ISevenZipTaskCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MobaGameUnityActivity"

.field public static final UNITY_ENGINE_REPORT_NOTICE_START_GAME:Ljava/lang/String; = "unity_engine_report_notice_start_game"

.field private static mActivityEventListener:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/GameActivityEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private static mDeepLinkUri:Ljava/lang/String; = ""

.field private static mDeepLinkUrl:Ljava/lang/String; = ""

.field private static mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field private static trac:Lcom/moba/unityplugin/TracRoute;


# instance fields
.field private final CHECK_ALLOCATOR_BLOCKCOUNT:Ljava/lang/String;

.field private final CHECK_ALLOCATOR_BLOCKSIZE:Ljava/lang/String;

.field private final CHECK_ALLOCATOR_TYPE:Ljava/lang/String;

.field private final CHECK_COLOR_SPACE_LINEAR:Ljava/lang/String;

.field private final CHECK_EMULATOR:Ljava/lang/String;

.field private final CHECK_GCALLINTERIORPOINTERS:Ljava/lang/String;

.field private final CHECK_GCMAXTIMESLICE:Ljava/lang/String;

.field private final CHECK_UNDERANDROID19:Ljava/lang/String;

.field private final CHECK_UNITY_MEMORY_CONFIG:Ljava/lang/String;

.field private final COLOR_SPACE_LINEAR_KEY:Ljava/lang/String;

.field private final ENABLE_SWAPPY_KEY:Ljava/lang/String;

.field private final MULTITHREAD_RENDING_KEY:Ljava/lang/String;

.field private cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

.field private mBackgroundTotalCount:I

.field private mBackgroundTotalTime:J

.field private mBeginExtractPSS:I

.field private mBeginExtractTime:J

.field private mCheckLibUnity:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

.field private mCheckStartGameReportedStep:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mCopyLibUnity:Z

.field private mCreateBeginTime:J

.field private mDevUnityEngineCommonArgs:Ljava/lang/String;

.field private mEndExtractPSS:I

.field private mEndExtractTime:J

.field private mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mExtractFakePercent:I

.field private mExtractHandler:Landroid/os/Handler;

.field private mExtractProgressBar:Landroid/graphics/drawable/ClipDrawable;

.field private mExtractProgressBarLabel:Landroid/widget/TextView;

.field private mExtractProgressFileCount:I

.field private mExtractRealPercent:I

.field private mExtractRunnable:Ljava/lang/Runnable;

.field private mExtractScreenView:Landroid/view/View;

.field private mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mExtractTaskCount:I

.field private mExtractTaskMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/moba/sevenzip/SevenZipTask;",
            ">;"
        }
    .end annotation
.end field

.field private mExtractTaskMapLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mExtractTotalFileCount:I

.field private mExtractorPath:Ljava/lang/String;

.field private mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsEngineNeedLoadLibLogic:Z

.field private mIsEngineSupportLibUnity:Z

.field private mIsEngineSupportLoadLibLogic:Z

.field private mIsExtracting:Z

.field private mIsGameStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsKilled:Z

.field private mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsNativeLoginIfCClassServerReturned:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsNoSpaceErrorShown:Z

.field private mIsPreSetupFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsRestart:Z

.field private mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsSplashVideoCompleted:Z

.field private mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsSplashVideoLastFrameSet:Z

.field private mIsSplashVideoPlayed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsUnityPlayerPreEngine:Z

.field private mIsUnityPlayerRemoved:Z

.field private mIsUnityPlayerSupportLazyLogic:Z

.field private mIsUseFakeIL2CPP:Z

.field private mLastBackgroundTime:J

.field private mLastPauseTime:J

.field private mLoadLibUnity:Z

.field private mLogicCopyHandler:Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

.field private mLogicLoadedTimeMS:J

.field private mNativeLoginIfCClassBAOutputStream:Ljava/io/ByteArrayOutputStream;

.field private mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

.field private mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

.field private mPersistentAssetsDataPath:Ljava/lang/String;

.field private mPersistentFilesPath:Ljava/lang/String;

.field private mPreDownloadCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

.field private mPreDownloadLogicCheckCount:I

.field private mResourceFailedCount:I

.field private mResourceSucceededCount:I

.field private mResourceTotalCount:I

.field private mShouldReportCheckStartGame:Z

.field private mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

.field private mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

.field private mSplashLogoView:Landroid/view/View;

.field private mSplashVideoDuration:I

.field private mSplashVideoHandler:Landroid/os/Handler;

.field private mSplashVideoImageView:Landroid/widget/ImageView;

.field private mSplashVideoLastPosition:I

.field private mSplashVideoRunnable:Ljava/lang/Runnable;

.field private mSplashVideoView:Landroid/widget/VideoView;

.field private mTaptestPlaySplashVideo:I

.field private mUnityMemoryAllocatorType:Ljava/lang/String;

.field private mUnityPlayerTranslationX:F

.field private mUseNativeLoginCopyLoadSO:Z

.field private mUseNativeLoginMainCtrl:Z

.field private mUsePreDownloadLogic:Ljava/lang/String;

.field private mViewContainer:Landroid/view/ViewGroup;

.field private mZ7Version:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBeginExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBeginExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmEndExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractPSS:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEndExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFakePercent:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractProgressBar(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/graphics/drawable/ClipDrawable;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBar:Landroid/graphics/drawable/ClipDrawable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractProgressBarLabel(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBarLabel:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExtractorPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsGameStarted(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsGameStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNativeLoginCopyLogicFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNativeLoginCopyLogicSucceeded(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNativeLoginFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSplashLogoPlaying(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSplashVideoPlaying(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicCopyHandler:Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/io/ByteArrayOutputStream;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNativeLoginIfCClassBAOutputStream:Ljava/io/ByteArrayOutputStream;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentAssetsDataPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentFilesPath(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashLogoAnimationFadeIn(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/animation/Animation;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashLogoAnimationFadeOut(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/animation/Animation;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoDuration(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoLastPosition(Lcom/moba/unityplugin/MobaGameUnityActivity;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUseNativeLoginMainCtrl(Lcom/moba/unityplugin/MobaGameUnityActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsePreDownloadLogic(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUsePreDownloadLogic:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmZ7Version(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcpSo2AppLib(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/CopySOResult;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEndExtractPSS(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractPSS:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEndExtractTime(Lcom/moba/unityplugin/MobaGameUnityActivity;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFakePercent:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsExtracting(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsSplashVideoCompleted(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoCompleted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNativeLoginIfCClassBAOutputStream(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/io/ByteArrayOutputStream;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNativeLoginIfCClassBAOutputStream:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNoSpaceErrorPromptDialog(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/ui/PromptDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashLogoAnimationFadeIn(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/animation/Animation;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashVideoDuration(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashVideoHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoImageView:Landroid/widget/ImageView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashVideoRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/widget/VideoView;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    return-void
.end method

.method static bridge synthetic -$$Nest$mCopyOrMoveSOToAppLibImpl(Lcom/moba/unityplugin/MobaGameUnityActivity;ZI)Lcom/moba/unityplugin/CopySOResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CopyOrMoveSOToAppLibImpl(ZI)Lcom/moba/unityplugin/CopySOResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mUnityPlayerDispatchNextFrame(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->UnityPlayerDispatchNextFrame()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mUnityPlayerSetLibLogicLoaded(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->UnityPlayerSetLibLogicLoaded(Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckExtract(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkExtract(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckStartGame(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkStartGame(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanNativeLoginSwitch(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->cleanNativeLoginSwitch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoPreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->doPreSetup()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetVideoPath(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getVideoPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhideExtractScreen(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->hideExtractScreen()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mkillMe(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->killMe(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogicCopyAsync(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->logicCopyAsync(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monLogicCopyFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onLogicCopyFinished(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monNativeLoginIfCClassServerReturn(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onNativeLoginIfCClassServerReturn(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSplashLogoFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onSplashLogoFinished(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSplashVideoFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onSplashVideoFinished(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->preSetup(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->removeSplashLogoView(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestart(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->restart(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowErrorDialogAndReExtract(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showErrorDialogAndReExtract(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowNoSpaceError(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSplashLogo(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showSplashLogo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSplashLogo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashLogo(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSplashVideo(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashVideo(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetmActivityEventListener()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;-><init>()V

    const-string v0, "_MULTITHREAD_RENDING_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->MULTITHREAD_RENDING_KEY:Ljava/lang/String;

    const-string v0, "_COLOR_SPACE_LINEAR_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->COLOR_SPACE_LINEAR_KEY:Ljava/lang/String;

    const-string v0, "_CHECK_COLOR_SPACE_LINEAR_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_COLOR_SPACE_LINEAR:Ljava/lang/String;

    const-string v0, "_CHECK_UNDERANDROID19_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_UNDERANDROID19:Ljava/lang/String;

    const-string v0, "_CHECK_ISEMULATOR_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_EMULATOR:Ljava/lang/String;

    const-string v0, "_ENABLE_SWAPPY_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->ENABLE_SWAPPY_KEY:Ljava/lang/String;

    const-string v0, "_CHECK_GCMAXTIMESLICE_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_GCMAXTIMESLICE:Ljava/lang/String;

    const-string v0, "_UNITY_MEMORY_CONFIG_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_UNITY_MEMORY_CONFIG:Ljava/lang/String;

    const-string v0, "_CHECK_GCALLINTERIORPOINTERS_"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_GCALLINTERIORPOINTERS:Ljava/lang/String;

    const-string v0, "__allocator_blocksize__"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_ALLOCATOR_BLOCKSIZE:Ljava/lang/String;

    const-string v0, "__allocator_blockcount__"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_ALLOCATOR_BLOCKCOUNT:Ljava/lang/String;

    const-string v0, "__allocator_type__"

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->CHECK_ALLOCATOR_TYPE:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCreateBeginTime:J

    const-string v2, "Dynamic"

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityMemoryAllocatorType:Ljava/lang/String;

    const-string v2, ""

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    const/4 v5, 0x0

    iput v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayerTranslationX:F

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsRestart:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsKilled:Z

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastBackgroundTime:J

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBar:Landroid/graphics/drawable/ClipDrawable;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBarLabel:Landroid/widget/TextView;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFakePercent:I

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractTime:J

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractTime:J

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractPSS:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceSucceededCount:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceFailedCount:I

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUsePreDownloadLogic:Ljava/lang/String;

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadLogicCheckCount:I

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsPreSetupFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNativeLoginIfCClassBAOutputStream:Ljava/io/ByteArrayOutputStream;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassServerReturned:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicCopyHandler:Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlayed:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoImageView:Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoHandler:Landroid/os/Handler;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoRunnable:Ljava/lang/Runnable;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLibUnity:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCopyLibUnity:Z

    sget-object v3, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kInvalid:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckLibUnity:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLoadLibUnity:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerPreEngine:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    iput-boolean v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUseFakeIL2CPP:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLoadLibLogic:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    iput v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v3, Lcom/moba/unityplugin/MobaGameUnityActivity$14;

    invoke-direct {v3, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$14;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    new-instance v3, Lcom/moba/unityplugin/CopySOResult;

    sget-object v5, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-direct {v3, v5, v2}, Lcom/moba/unityplugin/CopySOResult;-><init>(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mShouldReportCheckStartGame:Z

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsGameStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-wide v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicLoadedTimeMS:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoCompleted:Z

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoLastFrameSet:Z

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mTaptestPlaySplashVideo:I

    return-void
.end method

.method public static AddGameActivityEventListener(Lcom/moba/unityplugin/GameActivityEventListener;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private CheckBlitType()V
    .locals 12

    const-string v0, "0"

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "_CHECK_COLOR_SPACE_LINEAR_"

    const-string v3, ""

    const-string v4, "Engine, CheckBlitType(never1, auto2): "

    const-string v5, "CheckBlitType, enableColorspaceLinear Throwable: "

    :try_start_0
    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v6, :cond_0

    return-void

    :cond_0
    const/4 v6, 0x0

    :try_start_1
    const-class v7, Lcom/unity3d/player/UnityPlayer;

    const-string v8, "enableColorspaceLinear"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    iget-object v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "1"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v7

    :try_start_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x0

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v7

    const/16 v8, 0x13

    const/4 v9, 0x1

    if-ge v7, v8, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/Utils;->CheckEmulator()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->IsEmulatorX86()Z

    move-result v8

    if-eqz v8, :cond_3

    :cond_2
    const/4 v6, 0x1

    :cond_3
    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v10, "_CHECK_ISEMULATOR_"

    const-string v11, "_CHECK_UNDERANDROID19_"

    if-nez v8, :cond_4

    if-nez v5, :cond_6

    :cond_4
    :try_start_3
    invoke-static {p0, v11, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    if-nez v7, :cond_6

    :cond_5
    invoke-static {p0, v10, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    const/4 v0, 0x2

    goto :goto_3

    :cond_7
    :goto_2
    const/4 v0, 0x1

    :goto_3
    invoke-static {p0, v2, v3, v9}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {p0, v11, v3, v9}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {p0, v10, v3, v9}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const-string v3, "blitType"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckBlitType, blitType Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    return-void
.end method

.method private CheckColorSpaceLinear()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "_COLOR_SPACE_LINEAR_"

    const-string v2, "Engine, CheckColorSpaceLinear: "

    :try_start_0
    invoke-static {p0, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "0"

    const/4 v4, 0x1

    invoke-static {p0, v1, v3, v4}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v2, "enableColorspaceLinear"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckColorSpaceLinear, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private CheckCommonArgs()V
    .locals 14

    const-string v0, ";"

    const-string v1, "_COMMON_STARTPARM_"

    const-string v2, "MobaGameUnityActivity"

    const-string v3, "Engine, CheckCommonArgs, nativeArgs for libunity: "

    const-string v4, ";clientVersion="

    const-string v5, ";appuuid="

    const-string v6, ";channel="

    const-string v7, ";appClickId="

    const-string v8, ";accountid="

    const-string v9, ";zoneid="

    :try_start_0
    const-string v10, ""

    invoke-static {p0, v1, v10}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const-string v10, "SDKReportEnable=1;SDKReportDebug=1;engineInitOptimize=1"

    :cond_0
    const/4 v11, 0x1

    invoke-static {p0, v1, v11}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;Z)V

    iput-object v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDevUnityEngineCommonArgs:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v12, "Engine, CheckCommonArgs: "

    if-nez v1, :cond_1

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_2

    invoke-virtual {v10, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v0, "adjust="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v11, 0x0

    :goto_0
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCSharpZoneId()J

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCSharpAccountId()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppClickId()J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getAppUUID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getClientGameVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v4, "nativeArgs"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "CheckCommonArgs, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void
.end method

.method private CheckEnableSwappy()V
    .locals 6

    const-string v0, "2"

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "_ENABLE_SWAPPY_"

    const-string v3, "Engine, CheckEnableSwappy(default0, enable1, disable2): "

    :try_start_0
    const-string v4, "1"

    invoke-static {p0, v2, v0}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    const/4 v5, 0x0

    invoke-static {p0, v2, v0, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v0, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v2, "swappyMode"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckEnableSwappy, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private CheckEngineMemoryConfig()V
    .locals 14

    const-string v0, "1"

    const-string v1, "__allocator_blockcount__"

    const-string v2, "1024"

    const-string v3, "__allocator_blocksize__"

    const-string v4, "MobaGameUnityActivity"

    const-string v5, "Engine, CheckEngineMemoryConfig, blockSize: "

    const-string v6, "CheckEngineMemoryConfig, blockCount Error, Throwable: "

    const-string v7, "CheckEngineMemoryConfig, blockSize Error, Throwable: "

    :try_start_0
    const-class v8, Lcom/unity3d/player/UnityPlayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x400

    :try_start_1
    invoke-static {p0, v3, v2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_0

    const-string v12, "blockSize"

    invoke-virtual {v8, v12}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v12

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v10, v13}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v3, v2, v9}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    :goto_0
    const/4 v2, 0x1

    :try_start_3
    invoke-static {p0, v1, v0}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_1

    const-string v3, "blockCount"

    invoke-virtual {v8, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v10, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1, v0, v9}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", blockCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CheckEngineMemoryConfig, Throwable 2: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private CheckEngineSupportLoadLibLogic()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "Engine, CheckEngineSupportLoadLibLogic, libLogicPath: "

    :try_start_0
    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v3, "s_libLogicPath"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const-string/jumbo v4, "s_il2cppDataPath"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLoadLibLogic:Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", il2cppDataPath: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckEngineSupportLoadLibLogic, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private CheckGCAllInteriorPointers()V
    .locals 4

    const-string v0, "_CHECK_GCALLINTERIORPOINTERS_"

    const-string v1, "1"

    invoke-static {p0, v0, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {p0, v0, v1, v3}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Engine, CheckGCAllInteriorPointers(default1, enable1, disable0): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MobaGameUnityActivity"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v3, "GCAllInteriorPointers"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "CheckGCAllInteriorPointers, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private CheckGCMaxTimeSlice()V
    .locals 6

    const-string v0, "MobaGameUnityActivity"

    const-string v1, ""

    const-string v2, "_CHECK_GCMAXTIMESLICE_"

    const-string v3, "Engine, CheckGCMaxTimeSlice: "

    :try_start_0
    invoke-static {p0, v2, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v4, 0x3

    :goto_0
    const/4 v5, 0x1

    invoke-static {p0, v2, v1, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v2, "gcMaxTimeSlice"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckGCMaxTimeSlice, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private CheckLoadInternalLibUnity()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "Engine, CheckLoadInternalLibUnity: "

    :try_start_0
    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v3, "s_loadInternalLibUnity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLibUnity:Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckLoadInternalLibUnity, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private CheckOpenMultiThreadRending()V
    .locals 7

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "_MULTITHREAD_RENDING_"

    const-string v2, "Engine, CheckOpenMultiThreadRending: "

    :try_start_0
    invoke-static {p0, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "0"

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    :try_start_1
    invoke-static {p0, v1, v4, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "2"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {p0, v1, v4, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v5, 0x2

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v2, "enableMTRendering"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CheckOpenMultiThreadRending, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private CopyOrMoveSOToAppLibImpl(ZI)Lcom/moba/unityplugin/CopySOResult;
    .locals 5

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const-string v1, "NativeLoginJ"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isSOSplit()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v1, "SOSplit-"

    :cond_1
    if-eqz p1, :cond_2

    const-string v2, "Copy"

    goto :goto_1

    :cond_2
    const-string v2, "Move"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    const-string v3, "MobaGameUnityActivity"

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "CopyOrMoveSOToAppLibImpl: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", from: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "..."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    new-instance p2, Lcom/moba/unityplugin/CopySOResult;

    invoke-direct {p2}, Lcom/moba/unityplugin/CopySOResult;-><init>()V

    :try_start_0
    const-string v1, "__Current_Logic_Dir__"

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    const-string v4, "liblogic"

    invoke-virtual {v2, v4}, Lcom/moba/unityplugin/DynamicSOLoader;->getDynamicFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/moba/unityplugin/AppInfo;->getExternalRealVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->copyOrMove(ZLjava/lang/String;)Lcom/moba/unityplugin/CopySOResult;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CopyOrMoveSOToAppLibImpl, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-object p2
.end method

.method public static CopySOToAppLib()Z
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.9.44"
    .end annotation

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    :goto_0
    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-ne v0, v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private static GetColdStartStep(Ljava/lang/String;)I
    .locals 11

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x10

    const/16 v2, 0xf

    const/16 v3, 0xe

    const/16 v4, 0xd

    const/16 v5, 0xc

    const/16 v6, 0xb

    const/16 v7, 0xa

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v10, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "C#-GameInitInit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v10, 0x10

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "C#-LStep_GameInitStart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v10, 0xf

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "C#-GameStartStartUp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v10, 0xe

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "UnityPlayer-surfaceCreated"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v10, 0xd

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "C#-SplashScreenStart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v10, 0xc

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "C#-GameMainStart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v10, 0xb

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "UnityPlayer-surfaceChanged"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v10, 0xa

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "UnityPlayer-NativeRenderFirstFrameEnd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v10, 0x9

    goto/16 :goto_0

    :sswitch_8
    const-string v0, "Engine-il2cpp_set_config"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v10, 0x8

    goto/16 :goto_0

    :sswitch_9
    const-string v0, "Engine-il2cpp_set_data_dir_v2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v10, 0x7

    goto :goto_0

    :sswitch_a
    const-string v0, "Engine-il2cpp_init"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v10, 0x6

    goto :goto_0

    :sswitch_b
    const-string v0, "UnityPlayer-NativeRenderFirstFrameStart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_0

    :cond_b
    const/4 v10, 0x5

    goto :goto_0

    :sswitch_c
    const-string v0, "Engine-1st_scene_loaded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_0

    :cond_c
    const/4 v10, 0x4

    goto :goto_0

    :sswitch_d
    const-string v0, "Engine-il2cpp_set_data_dir"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v10, 0x3

    goto :goto_0

    :sswitch_e
    const-string v0, "C#-GameEntryStart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_0

    :cond_e
    const/4 v10, 0x2

    goto :goto_0

    :sswitch_f
    const-string v0, "UnityPlayer-surfaceAcquired"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_0

    :cond_f
    const/4 v10, 0x1

    goto :goto_0

    :sswitch_10
    const-string v0, "Engine-il2cpp_set_config_dir"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    const/4 v10, 0x0

    :goto_0
    packed-switch v10, :pswitch_data_0

    const/4 v1, 0x0

    goto :goto_1

    :pswitch_0
    const/16 v1, 0x13

    goto :goto_1

    :pswitch_1
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SaveElapsedTime()V

    const/16 v1, 0x14

    goto :goto_1

    :pswitch_2
    const/16 v1, 0x11

    goto :goto_1

    :pswitch_3
    const/16 v1, 0x17

    goto :goto_1

    :pswitch_4
    const/16 v1, 0xf

    goto :goto_1

    :pswitch_5
    const/16 v1, 0x12

    goto :goto_1

    :pswitch_6
    const/16 v1, 0x19

    goto :goto_1

    :pswitch_7
    const/16 v1, 0xe

    goto :goto_1

    :pswitch_8
    const/16 v1, 0xd

    goto :goto_1

    :pswitch_9
    const/16 v1, 0x8

    goto :goto_1

    :pswitch_a
    const/16 v1, 0xc

    goto :goto_1

    :pswitch_b
    const/16 v1, 0xa

    goto :goto_1

    :pswitch_c
    const/16 v1, 0x15

    goto :goto_1

    :pswitch_d
    const/16 v1, 0xb

    goto :goto_1

    :pswitch_e
    const/16 v1, 0x18

    goto :goto_1

    :pswitch_f
    const/16 v1, 0x16

    :goto_1
    :pswitch_10
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x684ca753 -> :sswitch_10
        -0x60f2831c -> :sswitch_f
        -0x36fd7211 -> :sswitch_e
        -0x266babab -> :sswitch_d
        -0x2488f810 -> :sswitch_c
        -0x2193595f -> :sswitch_b
        -0x1249a850 -> :sswitch_a
        -0xbbcbd5a -> :sswitch_9
        0xd21ec5f -> :sswitch_8
        0x1324eeda -> :sswitch_7
        0x3480f55e -> :sswitch_6
        0x44fbd76a -> :sswitch_5
        0x44ffb602 -> :sswitch_4
        0x45c41192 -> :sswitch_3
        0x52d0cefa -> :sswitch_2
        0x5a7c496c -> :sswitch_1
        0x75ceacdf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_10
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static GetDeepLinkUrl()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public static GetGCMaxTimeSlice()I
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const/4 v1, 0x3

    :try_start_0
    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const-string v3, "gcMaxTimeSlice"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "GetGCMaxTimeSlice, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Engine, GetGCMaxTimeSlice: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static GetIsSplashVideoFinished()Z
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, CSharp, GetSplashVideoFinished: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public static GetSOPath()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.9.44"
    .end annotation

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    const-string v1, "liblogic"

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetSplashVideoFinished(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, CSharp, GetSplashVideoFinished: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", callbackObjectName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "null"

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v1

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", callbackFunction: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MobaGameUnityActivity"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public static HideSplashVideoFromNativeLogin()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_0

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "HideSplashVideoFromNativeLogin, Static Activity is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v1, "HideSplashVideoFromNativeLogin"

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->removeAllSplashVideoViews(Ljava/lang/String;)V

    return-void
.end method

.method public static InitMultiNetwork()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MultiNetworkUtility;->init(Landroid/app/Activity;)V

    return-void
.end method

.method public static IsSplashVedioPlaying()Z
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private static native NativeSetupIL2CPP()I
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.9.44"
    .end annotation
.end method

.method public static NotifyStartGameByUnityEngine()V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "NotifyStartGameByUnityEngine, start.."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDevUnityEngineCommonArgs:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v2, "_COMMON_STARTPARM_"

    const-string v3, ""

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "engineInitOptimize=1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    :goto_0
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDevUnityEngineCommonArgs:Ljava/lang/String;

    if-eqz v1, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$29;

    invoke-direct {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity$29;-><init>()V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_6

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_6
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private ParseDeeplink()V
    .locals 7

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "ParseDeeplink, getStringExtra: "

    const-string v2, "MobaGameUnityActivity, ParseDeeplink, hasExtra, name: "

    const-string v3, "ParseDeeplink, getData: "

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetDeepLinkUrl(Ljava/lang/String;)V

    :cond_1
    const-string v3, "NotificationClickReceiver-bundle"

    invoke-virtual {v4, v3}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_3

    const-string v5, "name"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "NotificationClickReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/moba/unityplugin/PushNotification;->setLaunchNotification(Ljava/lang/String;)V

    :cond_3
    const-string v2, "__DEEP_LINK_TAG_"

    invoke-virtual {v4, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    sput-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetDeepLinkUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ParseDeeplink, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static PlayNativeVideo(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v1, "screenOrientation"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "callbackObjectName"

    invoke-virtual {v0, p0, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "completeCallbackFunc"

    invoke-virtual {v0, p0, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "closeCallbackFunc"

    invoke-virtual {v0, p0, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p0, "videoPath"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo p1, "skipTime"

    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p0, "skipText"

    invoke-virtual {v0, p0, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/content/Intent;

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-class p2, Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-direct {p0, p1, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p1, 0x30000000

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance p2, Lcom/moba/unityplugin/MobaGameUnityActivity$28;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$28;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p1, p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static PlayNativeVideoLandscape(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x6

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->PlayNativeVideo(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static PlayNativeVideoPortrait(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x7

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->PlayNativeVideo(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static PlaySplashVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "MobaGameUnityActivity"

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string v1, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, callbackObjectName is null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    const-string v1, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, callbackFunction is null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v1, :cond_6

    const-string p0, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, unityActivity is null"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, UnitySendMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    const-string v1, ""

    invoke-static {p2, p3, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, UnitySendMessage, Throwable: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string p2, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_8

    sget-object p2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {p2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->isTaptestPlaySplashVideo()Z

    move-result p2

    goto :goto_1

    :cond_8
    const/4 p2, 0x1

    :goto_1
    if-eqz p2, :cond_9

    sget-object p2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string p3, "__PlaySplashVideoJava__"

    const-string v0, "0"

    invoke-static {p2, p3, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string p3, "CSharp"

    invoke-direct {p2, p3, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->playSplashVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string/jumbo p1, "taptest"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashVideo(Ljava/lang/String;)V

    :goto_2
    return-void

    :cond_a
    :goto_3
    const-string p0, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, videoName is null or empty"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_b
    :goto_4
    const-string p0, "UnityPlayer, SplashScreen, CSharp, PlaySplashVideo, videoFolder is null or empty"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static ReCopyLogicAndStartGameFromNativeLogin(I)V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "MobaGameUnityActivity"

    if-nez v0, :cond_0

    const-string p0, "ReCopyLogicAndStartGameFromNativeLogin, Static Activity is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "ReCopyLogicAndStartGameFromNativeLogin..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/DynamicSOLoader;->clear()V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->logicCopyAsync(I)V

    return-void
.end method

.method public static ReportColdStartForUnity(Ljava/lang/String;)V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "ReportColdStartForUnity: "

    :try_start_0
    const-string v2, "C#-SplashScreenLoadNextLevel"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-eqz v2, :cond_8

    invoke-static {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->GetColdStartStep(Ljava/lang/String;)I

    move-result v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, "null"

    :goto_0
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/16 p0, 0xf

    if-ne v2, p0, :cond_3

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {p0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpSplashScreen:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_3
    const/16 p0, 0x10

    if-ne v2, p0, :cond_4

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpGameEntry:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_4
    const/16 p0, 0x11

    if-ne v2, p0, :cond_5

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpGameStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_5
    const/16 p0, 0x12

    if-ne v2, p0, :cond_6

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpGameMain:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_6
    const/16 p0, 0x13

    if-ne v2, p0, :cond_7

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpGameInit:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_7
    const/16 p0, 0x14

    if-ne v2, p0, :cond_8

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCSharpStart:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCSharpLStep_GameInitStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ReportColdStartForUnity, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_1
    return-void
.end method

.method public static ReportColdStartForUnityEngine(Ljava/lang/String;)V
    .locals 14

    const-string v0, "MobaGameUnityActivity"

    const-string v1, ","

    :try_start_0
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-eqz v2, :cond_1c

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, ""

    if-eqz v2, :cond_1

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v6, v2

    if-lt v6, v4, :cond_0

    aget-object v6, v2, v3

    goto :goto_0

    :cond_0
    move-object v6, v5

    :goto_0
    array-length v7, v2

    const/4 v8, 0x2

    if-lt v7, v8, :cond_2

    aget-object v2, v2, v4

    goto :goto_1

    :cond_1
    move-object v6, p0

    :cond_2
    :goto_1
    invoke-static {v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->GetColdStartStep(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, "null"

    const/16 v7, 0xe

    const/16 v8, 0xa

    const-string v9, "ReportColdStartForUnityEngine: "

    if-eq v2, v8, :cond_12

    if-ne v2, v7, :cond_3

    goto/16 :goto_2

    :cond_3
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_4

    move-object v6, p0

    :cond_4
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    const/16 v1, 0x8

    if-ne v2, v1, :cond_6

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineIL2CPPSetDataDirV2:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_6
    const/16 v1, 0xb

    if-ne v2, v1, :cond_7

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineIL2CPPSetDataDir:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_7
    const/16 v1, 0xc

    if-ne v2, v1, :cond_8

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineIL2CPPInit:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_8
    const/16 v1, 0xd

    if-ne v2, v1, :cond_9

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineIL2CPPSetConfig:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_9
    const/16 v1, 0x17

    if-ne v2, v1, :cond_a

    invoke-static {}, Lcom/moba/unityplugin/report/client_loginv2_data;->needReportSurfaceEvent()Z

    move-result p0

    if-eqz p0, :cond_1c

    sget-object p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceCreated:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->setLastSurfaceReportedStep(I)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceCreated:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_a
    const/16 v1, 0x18

    if-ne v2, v1, :cond_c

    invoke-static {}, Lcom/moba/unityplugin/report/client_loginv2_data;->needReportSurfaceEvent()Z

    move-result p0

    if-eqz p0, :cond_1c

    invoke-static {}, Lcom/moba/unityplugin/report/client_loginv2_data;->getLastSurfaceReportedStep()I

    move-result p0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired0:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {v1}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result v1

    if-ge p0, v1, :cond_b

    sget-object p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired0:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->setLastSurfaceReportedStep(I)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired0:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_b
    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired1:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {v1}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result v1

    if-ge p0, v1, :cond_1c

    sget-object p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired1:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->setLastSurfaceReportedStep(I)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceAcquired1:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_c
    const/16 v1, 0x19

    if-ne v2, v1, :cond_d

    invoke-static {}, Lcom/moba/unityplugin/report/client_loginv2_data;->needReportSurfaceEvent()Z

    move-result p0

    if-eqz p0, :cond_1c

    sget-object p0, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceChanged:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-virtual {p0}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->setLastSurfaceReportedStep(I)V

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineSurfaceChanged:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_d
    const/16 v1, 0x15

    if-ne v2, v1, :cond_e

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngine1stSceneLoaded:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_e
    const/16 v1, 0x16

    if-ne v2, v1, :cond_f

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineIl2cppSetConfigDir:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_f
    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->getMiniStepOrdinal(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x7d0

    if-lt v1, v2, :cond_10

    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2, p0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    const/16 p0, 0x7d6

    if-ne v1, p0, :cond_1c

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-eqz p0, :cond_1c

    iput-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mShouldReportCheckStartGame:Z

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->reportCheckStartGame()V

    goto/16 :goto_9

    :cond_10
    const/16 p0, 0x57

    if-lt v1, p0, :cond_1c

    const/16 p0, 0x64

    if-ne v1, p0, :cond_11

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {p0}, Lcom/moba/unityplugin/report/client_loginv2_start;->ReportUnityEngineStart(Landroid/app/Activity;)V

    :cond_11
    invoke-static {v1}, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->fromInt(I)Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    move-result-object p0

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kInvalid:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    if-eq p0, v1, :cond_1c

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v1, v2, p0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto/16 :goto_9

    :cond_12
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sget-object v12, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-wide v12, v12, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicLoadedTimeMS:J

    sub-long/2addr v10, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean v5, v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerPreEngine:Z

    if-eqz v5, :cond_13

    const/4 v5, 0x1

    goto :goto_3

    :cond_13
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean v5, v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    if-eqz v5, :cond_14

    const/4 v5, 0x1

    goto :goto_4

    :cond_14
    const/4 v5, 0x0

    :goto_4
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v5}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean v11, v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    if-nez v11, :cond_15

    const/4 v11, 0x1

    goto :goto_5

    :cond_15
    const/4 v11, 0x0

    :goto_5
    invoke-static {v5, v11}, Lcom/moba/unityplugin/UnityConfig;->getRepackIL2CPPVersion(Landroid/app/Activity;Z)I

    move-result v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v5, v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityMemoryAllocatorType:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isSOSplit()Z

    move-result v5

    if-eqz v5, :cond_16

    const/4 v5, 0x1

    goto :goto_6

    :cond_16
    const/4 v5, 0x0

    :goto_6
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean v5, v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v5, :cond_17

    const/4 v5, 0x1

    goto :goto_7

    :cond_17
    const/4 v5, 0x0

    :goto_7
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean v1, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    if-eqz v1, :cond_18

    const/4 v3, 0x1

    :cond_18
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_19

    goto :goto_8

    :cond_19
    move-object p0, v6

    :goto_8
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", newcoldstart_pre_engine: "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-boolean p0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", elapsedTimeMS: "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    invoke-static {p0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    if-ne v2, v8, :cond_1b

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineNativeRenderFirstFrameStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_9

    :cond_1b
    if-ne v2, v7, :cond_1c

    sget-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kEngineNativeRenderFirstFrameEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ReportColdStartForUnityEngine, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1c
    :goto_9
    return-void
.end method

.method static SaveElapsedTime()V
    .locals 8

    const-string v0, "[ColdStart], SaveElapsedTime: "

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v2, "MobaGameUnityActivity"

    if-nez v1, :cond_0

    const-string v0, "[ColdStart], SaveElapsedTime, activity is null"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppBeginTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/AppInfo;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v7, "__ColdStartAppElapsedTime__"

    invoke-interface {v1, v7, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " MS, backgroundTotalCount: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", lastBackgroundTime: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-wide v3, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastBackgroundTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " MS, backgroundTotalTime: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-wide v3, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " MS, appBeginTime: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "SaveElapsedTime, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :catchall_1
    :cond_1
    :goto_0
    return-void
.end method

.method public static SetCPUArchitecture(I)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.9.44"
    .end annotation

    invoke-static {p0}, Lcom/moba/unityplugin/CPUArch;->set(I)Z

    move-result p0

    return p0
.end method

.method public static SetDebug(Z)V
    .locals 0

    return-void
.end method

.method public static SetDeepLinkUrl(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MobaGameUnityActivity, SetDeepLinkUrl: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdjustHelper"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sput-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUrl:Ljava/lang/String;

    return-void
.end method

.method private SetEngineLoadLibLogicPath(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "Engine, SetEngineLoadLibLogicPath, libLogicPath: "

    const/4 v2, 0x0

    :try_start_0
    const-class v3, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v4, "s_libLogicPath"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string/jumbo p1, "s_il2cppDataPath"

    invoke-virtual {v3, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, v5, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", il2cppDataPath: "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "SetEngineLoadLibLogicPath, Throwable: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return v2
.end method

.method private SetLoadInternalLibUnity(Z)V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "Engine, SetLoadInternalLibUnity: "

    :try_start_0
    const-class v2, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v3, "s_loadInternalLibUnity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SetLoadInternalLibUnity, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private SetUnityEngineSDKReporter()V
    .locals 7

    :try_start_0
    const-class v0, Lcom/unity3d/player/UnityPlayer;

    const-string v1, "SetSDKReporter"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "com.moba.unityplugin.MobaGameUnityActivity"

    aput-object v2, v1, v5

    const-string v2, "ReportColdStartForUnityEngine"

    aput-object v2, v1, v6

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SetUnityEngineSDKReporter, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static StartGameFromNativeLogin()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "MobaGameUnityActivity"

    if-nez v0, :cond_0

    const-string v0, "StartGameFromNativeLogin, Static Activity is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "StartGameFromNativeLogin..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$19;

    invoke-direct {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity$19;-><init>()V

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static StopSplashScreenFromCSharp()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "UnityPlayer, SplashScreen, CSharp, StopSplashScreenFromCSharp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "onUIPreLoadingFinished"

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkShowGame(Ljava/lang/String;)V

    return-void
.end method

.method public static TraceRt(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->trac:Lcom/moba/unityplugin/TracRoute;

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/TracRoute;

    invoke-direct {v0}, Lcom/moba/unityplugin/TracRoute;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->trac:Lcom/moba/unityplugin/TracRoute;

    iput-object p2, v0, Lcom/moba/unityplugin/TracRoute;->UnityMessageObj:Ljava/lang/String;

    sget-object p2, Lcom/moba/unityplugin/MobaGameUnityActivity;->trac:Lcom/moba/unityplugin/TracRoute;

    invoke-virtual {p2, p0, p1}, Lcom/moba/unityplugin/TracRoute;->StartTrac(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public static TraceStop(Z)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->trac:Lcom/moba/unityplugin/TracRoute;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/TracRoute;->StopTrac(Z)V

    const/4 p0, 0x0

    sput-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->trac:Lcom/moba/unityplugin/TracRoute;

    :cond_0
    return-void
.end method

.method private TryUploadLoginLog()V
    .locals 11

    const-string v0, "nativelogin_log_path"

    const-string v1, "newcoldstart_cpplog"

    const-string v2, ""

    const-string v3, "nativelogin_log_report_tag"

    const-string v4, "MobaGameUnityActivity"

    const-string v5, "TryUploadLoginLog: login log file not exist"

    const-string v6, "TryUploadLoginLog, newcoldstart_cpplog activity is close,value:"

    const-string v7, "TryUploadLoginLog, newcoldstart_cpplog activity is open, value:"

    :try_start_0
    invoke-static {p0, v3, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, "1"

    const/4 v10, 0x1

    if-eqz v8, :cond_9

    :try_start_1
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {p0, v3, v9, v10}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v3, 0x0

    invoke-static {p0, v1, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    if-gtz v3, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    add-int/lit8 v3, v3, -0x1

    invoke-static {p0, v1, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v0, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_0

    :cond_4
    const-string v3, "//"

    const-string v6, "/"

    invoke-virtual {v1, v3, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v2, v10}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return-void

    :cond_6
    const-string v0, "_NativeLogin_Log_MaxSize_"

    const/16 v2, 0x14

    invoke-static {p0, v0, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kLoginLogUploadStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v2, v3, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    new-instance v2, Lcom/moba/unityplugin/FTPUploader;

    const-string v3, "47.241.73.124"

    const-string v5, "ml_upload_video"

    const-string v6, "Ech3hdbbtJZ85FZpwG3e"

    const/16 v7, 0x3fd

    invoke-direct {v2, v3, v7, v5, v6}, Lcom/moba/unityplugin/FTPUploader;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "/loginlog"

    new-instance v5, Lcom/moba/unityplugin/MobaGameUnityActivity$26;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$26;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {v2, v1, v3, v0, v5}, Lcom/moba/unityplugin/FTPUploader;->upload(Ljava/lang/String;Ljava/lang/String;ILcom/moba/unityplugin/FTPUploader$UploadCallback;)V

    goto :goto_2

    :cond_7
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "TryUploadLoginLog, loginLogName is empty"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-void

    :cond_9
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "TryUploadLoginLog, nativelogin_report_tag is empty, do not need report"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    invoke-static {p0, v3, v9, v10}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TryUploadLoginLog, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private UnityPlayerCheckSupportLazyLogic()V
    .locals 3

    const-string v0, "newcoldstart_pre_engine"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v2, v2, -0x1

    invoke-static {p0, v0, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerPreEngine:Z

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->UnityPlayerSetLibLogicLoaded(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Engine, UnityPlayerCheckSupportLazyLogic: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newcoldstart_pre_engine: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method private UnityPlayerDispatchNextFrame()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    const-class v1, Lcom/unity3d/player/UnityPlayer;

    const-string v2, "dispatchNextFrame"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Engine, UnityPlayerDispatchNextFrame"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Engine, UnityPlayerDispatchNextFrame, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private UnityPlayerSetLibLogicLoaded(Z)Z
    .locals 8

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "Engine, UnityPlayerSetLibLogicLoaded: "

    const/4 v2, 0x0

    :try_start_0
    const-class v3, Lcom/unity3d/player/UnityPlayer;

    const-string/jumbo v4, "setLibLogicLoaded"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Engine, UnityPlayerSetLibLogicLoaded, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return v2
.end method

.method private appendCommandLineArgument(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    const-string v0, "-1"

    const-string v1, "__allocator_type__"

    const-string v2, "MobaGameUnityActivity"

    const-string v3, " "

    const-string v4, "Engine, CheckEngineMemoryConfig, allocatorType: "

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_0
    invoke-static {p0, v1, v0}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v5, :cond_0

    invoke-static {p0, v1, v0, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cmdLine "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "CheckEngineMemoryConfig, allocatorType Error, Throwable: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string/jumbo v7, "unity_commands.txt"

    invoke-virtual {v4, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v1, 0x400

    :try_start_3
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_1

    invoke-virtual {v7, v1, v6, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->flush()V

    new-instance v1, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    const-string v9, "ISO-8859-1"

    invoke-direct {v1, v8, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "\r\n"

    invoke-virtual {v1, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "\r"

    invoke-virtual {v1, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "\n"

    invoke-virtual {v1, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "\t"

    invoke-virtual {v1, v8, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    array-length v8, v1

    if-lez v8, :cond_6

    const/4 v8, 0x0

    :goto_1
    array-length v9, v1

    if-ge v6, v9, :cond_6

    aget-object v9, v1, v6

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_2

    :cond_2
    const-string v10, "-systemallocator"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    const-string v10, "Default"

    iput-object v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityMemoryAllocatorType:Ljava/lang/String;

    :cond_3
    if-eqz v8, :cond_4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v8, 0x1

    :cond_5
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :catchall_1
    nop

    goto :goto_3

    :catchall_2
    nop

    move-object v7, v1

    :goto_3
    move-object v1, v4

    goto :goto_4

    :catchall_3
    nop

    move-object v7, v1

    :goto_4
    move-object v4, v1

    :cond_6
    const-string v1, "appendCommandLineArgument, close Throwable: "

    if-eqz v7, :cond_7

    :try_start_4
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_5
    if-eqz v4, :cond_8

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_6
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "appendCommandLineArgument: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_7

    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_a
    :goto_7
    return-object v0

    :cond_b
    return-object p1
.end method

.method private checkAllExtractFinished()V
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceSucceededCount:I

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceFailedCount:I

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    const-string v3, "MobaGameUnityActivity"

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "checkAllExtractFinished, "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " + "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    add-int/2addr v0, v1

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    if-ge v0, v2, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/moba/unityplugin/AppInfo;->getOverrideInstallUUID(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Lcom/moba/unityplugin/AppInfo;->setOverrideInstall(Landroid/app/Activity;Ljava/lang/String;Z)V

    const-string v4, "__LastCopyPlatform__"

    const-string v5, ""

    invoke-static {p0, v4, v5, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v4, "__ENABLE_LIBUNITY_APKUUID__"

    invoke-static {p0, v4, v5, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    if-lez v1, :cond_2

    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kExtract:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kExtractFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v2, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    const-string v2, "__Extracted_Result__"

    const-string v3, "1"

    invoke-static {p0, v2, v3, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkAllExtractFinished, failedCount: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v5, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_2
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kExtract:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kExtractEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v1, v4, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :try_start_0
    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$6;

    invoke-direct {v1, p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity$6;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "checkAllExtractFinished, 1 Throwable: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    const-string v2, "checkAllExtractFinished"

    invoke-direct {p0, v2, v1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method private checkExtract(Ljava/lang/String;)Z
    .locals 6

    const-string v0, "MobaGameUnityActivity"

    const/4 v1, 0x1

    invoke-static {v0, p1, v1, v1}, Lcom/moba/unityplugin/UnityConfig;->canStartUnity(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v2

    const-string v3, "null"

    const-string v4, "checkExtract, from: "

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v3

    :goto_0
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", info: "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {v1}, Lcom/moba/unityplugin/AppInfo;->setExtractAll(Z)V

    invoke-static {}, Lcom/moba/unityplugin/report/client_loginv2_data;->extractRes()V

    const-string p1, "__If_Extracted_Resources__"

    const-string v0, "1"

    invoke-static {p0, p1, v0, v1}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kExtract:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {p1, v0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kExtract:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kExtractStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Extract With "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->extractAll(Ljava/lang/String;)V

    return v1

    :cond_3
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    move-object p1, v3

    :goto_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method private checkLibUnity()V
    .locals 19

    move-object/from16 v1, p0

    const-string v2, "__ENABLE_LIBUNITY_APKUUID__"

    const-string v0, "__ENABLE_LIBUNITY__"

    const-string v3, "__DELECT_LIBUNITY__"

    const-string v4, ""

    const-string v5, "MobaGameUnityActivity"

    const-string v6, "checkLibUnity, save __ENABLE_LIBUNITY_APKUUID__: "

    const-string v7, "MobaGameUnityActivity, "

    const-string v8, "checkLibUnity, __ENABLE_LIBUNITY_APKUUID__: "

    const-string v9, "checkLibUnity, extractor, not exists: "

    const-string v10, "checkLibUnity, extractor, Throwable: "

    const-string v11, "checkLibUnity, __DELECT_LIBUNITY__: "

    :try_start_0
    const-string v12, "checkLibUnity"

    iget-boolean v13, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLibUnity:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v14, "MobaGameUnityActivity, checkLibUnity"

    const-string v15, "libunity"

    if-nez v13, :cond_1

    :try_start_1
    const-string v0, "checkLibUnity, engine: not support"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "MobaGameUnityActivity, checkLibUnity, engine: not support"

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {v1, v3, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v16, v12

    const-string v12, "1"

    move-object/from16 v17, v6

    const/4 v6, 0x1

    if-eqz v13, :cond_3

    :try_start_2
    invoke-virtual {v13, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_3

    invoke-static {v1, v3, v6}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-static {v1, v0, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v11, "null"

    const-string v13, "checkLibUnity, __ENABLE_LIBUNITY__: "

    if-eqz v3, :cond_1a

    :try_start_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-eqz v18, :cond_4

    goto/16 :goto_3

    :cond_4
    invoke-static {v1, v0, v6}, Lcom/moba/unityplugin/Utile;->RemoveSharedPrefrences(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-virtual {v3, v12}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :cond_6
    :try_start_4
    new-instance v0, Ljava/io/File;

    iget-object v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :cond_8
    move-object/from16 v12, v16

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {v5, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_0
    invoke-static {v1, v2, v4}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKUUId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d

    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", currentAPKUUID: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_b

    move-object v11, v3

    :cond_b
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    return-void

    :cond_d
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v15, v3}, Lcom/moba/unityplugin/DynamicSOLoader;->copyOrMoveDynamicLibrary(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCopyLibUnity:Z

    if-eqz v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", copy: succeeded"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v4

    const-string v8, "RepackIL2CPP"

    if-ne v4, v8, :cond_10

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->verifyDynamicLibrary(Ljava/lang/String;)Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    move-result-object v4

    iput-object v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckLibUnity:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    sget-object v8, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->kSucceeded:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    if-ne v4, v8, :cond_f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", verify: succeeded"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", verify: failed("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckLibUnity:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    invoke-virtual {v0}, Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    const/4 v6, 0x0

    :cond_11
    :goto_1
    if-eqz v6, :cond_17

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v4, "checkLibUnity, load: libunity, ..."

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->loadDynamicLibrary(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLoadLibUnity:Z

    if-eqz v4, :cond_15

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", load: succeeded"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKUUId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v4}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_14

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v6, v17

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    invoke-direct {v1, v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetLoadInternalLibUnity(Z)V

    const-string v2, "UnityPlayer-unity.so_loaded_byJava"

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->ReportColdStartForUnityEngine(Ljava/lang/String;)V

    goto :goto_2

    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", load: failed"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_17
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", copy: failed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/moonton/sdk/SDKReportClient;->SendLog(Ljava/lang/String;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V

    goto :goto_5

    :cond_1a
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v3, :cond_1b

    goto :goto_4

    :cond_1b
    move-object v3, v11

    :goto_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkLibUnity, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_5
    return-void
.end method

.method private checkNativeLoginCClass()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "checkNativeLoginCClass, cppOptFlag: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "newcoldstart_mainctrl"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_3

    const-string v2, "newcoldstart_cpp_login"

    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v4, "newcoldstart_cpp_update"

    invoke-static {p0, v4, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_1

    add-int/lit8 v2, v2, 0xa

    :cond_1
    const-string v4, "newcoldstart_cppcopyloadso4java"

    invoke-static {p0, v4, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_2

    add-int/lit16 v3, v2, 0x3e8

    goto :goto_1

    :cond_2
    move v3, v2

    :cond_3
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-static {v3}, Lcom/moba/unityplugin/AppInfo;->setCClass(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNativeLoginCClass, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    return-void
.end method

.method private checkNativeLoginIfCClass()V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "checkNativeLoginIfCClass: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "newcoldstart_ifcclass"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {v2}, Lcom/moba/unityplugin/AppInfo;->setIfCClass(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNativeLoginIfCClass, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private checkNativeLoginInitAndLoad()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsPreSetupFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "MobaGameUnityActivity"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "checkNativeLoginInitAndLoad, preSetup not finished..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "checkNativeLoginInitAndLoad, ifcclass not finished..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kNativeLoginStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getIfCClass()I

    move-result v0

    invoke-static {p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "checkNativeLoginInitAndLoad, scriptingBackend: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", ifCClass: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", CClass: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCClass()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    const-string v0, "RepackIL2CPP"

    if-ne v2, v0, :cond_5

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->initNativeLoginSwitch()V

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->cleanNativeLoginSwitch()V

    goto :goto_0

    :cond_6
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->cleanNativeLoginSwitch()V

    :goto_0
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->nativeLoginAsync()V

    return-void
.end method

.method private checkNativeLoginRequestIfCClass()V
    .locals 9

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "checkNativeLoginRequestIfCClass, HttpWebRequest, url: "

    const-string v2, "checkNativeLoginRequestIfCClass, timer Throwable: "

    const-string v3, "checkNativeLoginIfCClass, params, Throwable: "

    const-string v4, "checkNativeLoginRequestIfCClass: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getIfCClass()I

    move-result v5

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :cond_0
    const/4 v4, 0x1

    const/4 v6, 0x0

    if-ne v5, v4, :cond_4

    :try_start_1
    const-string v7, "newcoldstart_ifcclass_params"

    const-string v8, "999;999;999;999;999;0;999;999"

    invoke-static {p0, v7, v8}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_0

    :cond_1
    const-string v8, "UnityPlayerPrefs"

    invoke-direct {p0, v8, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseNativeLoginSwitch(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginCClass()V

    goto :goto_2

    :cond_2
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "checkNativeLoginRequestIfCClass, params is null or empty"

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_3
    :try_start_2
    const-string v5, "newcoldstart_ifcclass"

    invoke-static {p0, v5, v6}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {v6}, Lcom/moba/unityplugin/AppInfo;->setIfCClass(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v5, 0x0

    goto :goto_2

    :catchall_0
    move-exception v7

    const/4 v5, 0x0

    goto :goto_1

    :catchall_1
    move-exception v7

    :goto_1
    :try_start_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    if-lez v5, :cond_5

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_4

    :cond_5
    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/moba/unityplugin/MobaGameUnityActivity$15;

    invoke-direct {v4, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$15;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    const-wide/16 v5, 0x3e8

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v3

    :try_start_5
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_3
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getGetVersionUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[/?]+$"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/get_nativeloginswitch"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    new-instance v1, Lcom/moba/common/network/http/HttpWebRequest;

    invoke-direct {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->setLoggable(Z)V

    const-string v2, "POST"

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->setMethod(Ljava/lang/String;)V

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->setConnectTimeoutMS(I)V

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->setReadTimeoutMS(I)V

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->setWriteTimeoutMS(I)V

    new-instance v2, Lcom/moba/unityplugin/MobaGameUnityActivity$16;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$16;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {v1, v2}, Lcom/moba/common/network/http/HttpWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNativeLoginRequestIfCClass, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_4
    return-void
.end method

.method private checkPlaySplashVideo(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlayed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlayed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-nez p1, :cond_1

    const-string p1, "null"

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, SplashScreen, checkPlaySplashVideo, from: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", isUnityPlayerRemoved: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const-string p1, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->isTaptestPlaySplashVideo()Z

    move-result p1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    :goto_0
    if-eqz p1, :cond_4

    const-string p1, "__PlaySplashVideoJava__"

    const-string v0, "1"

    invoke-static {p0, p1, v0, v1}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "Audio/android/"

    const-string/jumbo v0, "splash.mp4"

    const-string v1, "Java"

    invoke-direct {p0, v1, p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->playSplashVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string/jumbo p1, "taptest"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashVideo(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private checkReport(Ljava/lang/String;)V
    .locals 9

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "checkReport: "

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->IsRunning()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", SDKReportClient is running..."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->IsRunning()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", SDKCommonReport is running..."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {}, Lcom/moonton/sdk/SDKReportClient;->IsRunning()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->IsRunning()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v4, :cond_4

    :cond_3
    const-wide/16 v4, 0x32

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/16 v6, 0x3e8

    cmp-long v8, v4, v6

    if-ltz v8, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", has been waiting for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " seconds, there may be a network error!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private checkResources()V
    .locals 2

    const-string v0, "Resources.dat"

    invoke-static {v0}, Lcom/moba/unityplugin/FileUtile;->IsFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sput-object v0, Lcom/moba/unityplugin/Utile;->Z7RESOURCE_NAME:Ljava/lang/String;

    const/4 v0, 0x1

    sput v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    goto :goto_0

    :cond_0
    const-string v0, "Resources2-1.dat"

    invoke-static {v0}, Lcom/moba/unityplugin/FileUtile;->IsFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    sput-object v0, Lcom/moba/unityplugin/Utile;->Z7RESOURCE_NAME:Ljava/lang/String;

    const/4 v0, 0x2

    sput v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    goto :goto_0

    :cond_1
    const-string v0, "Resources4-1.dat"

    invoke-static {v0}, Lcom/moba/unityplugin/FileUtile;->IsFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    sput-object v0, Lcom/moba/unityplugin/Utile;->Z7RESOURCE_NAME:Ljava/lang/String;

    const/4 v0, 0x4

    sput v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    goto :goto_0

    :cond_2
    const-string v0, "Resources8-1.dat"

    invoke-static {v0}, Lcom/moba/unityplugin/FileUtile;->IsFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    sput-object v0, Lcom/moba/unityplugin/Utile;->Z7RESOURCE_NAME:Ljava/lang/String;

    const/16 v0, 0x8

    sput v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    :cond_3
    :goto_0
    return-void
.end method

.method private checkShowGame(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "checkShowGame, from: "

    const-string v2, "MobaGameUnityActivity"

    if-nez v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", splash video playing..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", UI loading..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showGame(Ljava/lang/String;)V

    return-void
.end method

.method private checkSplashVideoPause()V
    .locals 4

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoPause, isPlaying: "

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    const-string v2, "MobaGameUnityActivity"

    if-nez v1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoPause, splashVideoView is null"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoPause, UIPreloading is finished"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v1

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v3}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v3

    iput v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    iget v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    if-gtz v3, :cond_4

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v3}, Landroid/widget/VideoView;->getDuration()I

    move-result v3

    iput v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isCompleted: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoCompleted:Z

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", currentPosition: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", duration: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "UnityPlayer, SplashScreen, checkSplashVideoPause, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_0
    return-void
.end method

.method private checkSplashVideoResume()V
    .locals 5

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoResume, can not get last frame bitmap of video at filePath: "

    const-string v1, "UnityPlayer, SplashScreen, checkSplashVideoResume, isPlaying: "

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    const-string v3, "MobaGameUnityActivity"

    if-nez v2, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoResume, splashVideoView is null"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUIPreLoadingFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "UnityPlayer, SplashScreen, checkSplashVideoResume, UIPreloading is finished"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v2}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isCompleted: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoCompleted:Z

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", lastPosition: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", duration: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    if-gez v1, :cond_5

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    goto/16 :goto_1

    :cond_5
    iget-boolean v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoCompleted:Z

    if-nez v2, :cond_7

    if-lez v1, :cond_6

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoLastPosition:I

    if-lt v2, v1, :cond_6

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$25;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$25;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z

    goto :goto_1

    :cond_7
    :goto_0
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoLastFrameSet:Z

    if-nez v1, :cond_9

    const-string v1, "Audio/android/"

    const-string/jumbo v2, "splash.mp4"

    invoke-direct {p0, v1, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getVideoPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoDuration:I

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->GetVideoFrameAtTime(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashVideoView:Landroid/widget/VideoView;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoLastFrameSet:Z

    goto :goto_1

    :cond_8
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_9

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, SplashScreen, checkSplashVideoResume, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_1
    return-void
.end method

.method private checkStartGame(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsGameStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "checkStartGame, from: "

    const-string v2, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", game started"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mShouldReportCheckStartGame:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->reportCheckStartGame()V

    :cond_2
    if-nez p1, :cond_3

    const-string p1, "null"

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", splash logo showing..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", native loging..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return-void

    :cond_7
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", logic copying..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-void

    :cond_9
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", logic copy failed..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    return-void

    :cond_b
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", NativeLogin logic copying..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    return-void

    :cond_d
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", NativeLogin logic copy failed..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    return-void

    :cond_f
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mShouldReportCheckStartGame:Z

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->reportCheckStartGame()V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->startGame(Ljava/lang/String;)V

    return-void
.end method

.method private checkThemeAndDismissSystemBar(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0, p1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->dismissSystemBar(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkThemeAndDismissSystemBar, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private checkUnityPlayer()V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckOpenMultiThreadRending()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckColorSpaceLinear()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckBlitType()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckEnableSwappy()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckGCMaxTimeSlice()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckEngineMemoryConfig()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckGCAllInteriorPointers()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetUnityEngineSDKReporter()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->UnityPlayerCheckSupportLazyLogic()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckCommonArgs()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckLoadInternalLibUnity()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->CheckEngineSupportLoadLibLogic()V

    return-void
.end method

.method private cleanNativeLoginSwitch()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "cleanNativeLoginSwitch"

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    const-string v1, "newcoldstart_mainctrl_result"

    invoke-static {p0, v1, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v1, "newcoldstart_cppcopyloadso4cpp"

    invoke-static {p0, v1, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method private cleanupIL2CPP()V
    .locals 3

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    const-string v1, "com.moba.sdk.appbuild.Builder"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v1, "---- ML KM Build -----"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isSOSplit()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "---- ML SOSplit Build -----"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/UnityConfig;->isCopyOrMoveLogic()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    const-string v1, "liblogic"

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/DynamicSOLoader;->deleteApplibAfterLoaded(Ljava/lang/String;)V

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "UnityData/Managed/SymbolMap-ARMv7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cleanupIL2CPP"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "UnityData/Managed/SymbolMap-ARM64"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "UnityData/Managed/SymbolMap-x86"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->tryDeleteFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private dismissSystemBar(Ljava/lang/String;Z)V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v0

    const/16 v1, 0x13

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const-string v0, "MobaGameUnityActivity"

    const-string v1, "dismissSystemBar, from: "

    if-nez p1, :cond_1

    :try_start_0
    const-string p1, "null"

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", forceSet: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_3
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getNewSystemUiVisibility()I

    move-result v3

    if-ne v3, v2, :cond_4

    if-nez p2, :cond_4

    return-void

    :cond_4
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private doPreSetup()V
    .locals 3

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadLogicCheckCount:I

    if-gtz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kPreDownload:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kPreDownload:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kPreDownloadStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    invoke-static {v0}, Lcom/moba/unityplugin/PreDownloadLogic;->setLoggable(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/moba/unityplugin/PreDownloadLogic;->setPersistentAssetsDataPath(Ljava/lang/String;)V

    :cond_0
    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadLogicCheckCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadLogicCheckCount:I

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->getOverrideTypeCount()I

    move-result v1

    if-gt v0, v1, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadCheckResult:Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;

    invoke-static {p0, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->check(Landroid/app/Activity;Lcom/moba/unityplugin/PreDownloadLogic$CheckResult;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUsePreDownloadLogic:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doPreSetup, PreDownloadLogic.check "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPreDownloadLogicCheckCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUsePreDownloadLogic:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUsePreDownloadLogic:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_2
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onPreSetupFinished()V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->onPreSetupFinished()V

    :cond_4
    :goto_0
    return-void
.end method

.method private extractAll(Ljava/lang/String;)V
    .locals 29

    move-object/from16 v11, p0

    const-string v12, "libResources.so"

    const-string v0, "&"

    if-eqz p1, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v13, p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string v1, "Extract With"

    move-object v13, v1

    :goto_1
    iget-boolean v1, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    const-string v14, "extractAll, info: "

    const-string v15, "MobaGameUnityActivity"

    if-eqz v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extracting..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showExtractScreen()V

    const/4 v10, 0x1

    iput-boolean v10, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    const/4 v9, 0x0

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFakePercent:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceSucceededCount:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceFailedCount:I

    iget-object v1, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, "extractAll, clear tasks"

    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_3
    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    iput v9, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    const-string v1, "__Extracted_Result__"

    const-string v2, ""

    invoke-static {v11, v1, v2, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKUUId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/AppInfo;->getInstallUUID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getSceneSessionId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "__Extracted_UUID__"

    invoke-static {v11, v1, v0, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "__First_Start_After_Extracted__"

    invoke-static {v11, v1, v2, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/moba/unityplugin/AppInfo;->setExtractUUId(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", SetExtractInfo, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractTime:J

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v0

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_4

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/Utile;->GetTotalPSS(Landroid/app/Activity;)I

    move-result v0

    iput v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    :cond_4
    sget v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    const-wide/32 v1, 0x1000000

    if-lez v0, :cond_5

    sget v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    int-to-long v3, v0

    div-long/2addr v1, v3

    :cond_5
    move-wide/from16 v24, v1

    invoke-static {}, Lcom/moba/sevenzip/SevenZipInterface;->getVersion()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    const-string v1, "__Extracted_Version__"

    invoke-static {v11, v1, v0, v10}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v1

    const-string v3, "Extract Start"

    const-wide/16 v4, 0x0

    iget v7, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    const/4 v8, 0x0

    sget v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v6, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    move-object/from16 v2, p0

    move-object/from16 v16, v6

    move-object v6, v13

    const/16 v26, 0x0

    move v9, v0

    const/16 v27, 0x1

    move-object/from16 v10, v16

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V

    invoke-static {}, Lcom/moba/sevenzip/SevenZipManager;->getInstance()Lcom/moba/sevenzip/SevenZipManager;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1, v11}, Lcom/moba/sevenzip/SevenZipManager;->setHandlerCallback(Landroid/os/Looper;Lcom/moba/sevenzip/ISevenZipTaskCallback;)V

    const/high16 v28, 0x35800000

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v9, 0x1

    :goto_3
    sget v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    if-gt v9, v0, :cond_6

    iget v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    sget-object v0, Lcom/moba/unityplugin/Utile;->Z7RESOURCE_NAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {v6}, Lcom/moba/unityplugin/FileUtile;->GetFileSize(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v28

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    double-to-int v0, v0

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Extract Resources.dat GetFileSize, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_4
    invoke-static {}, Lcom/moba/sevenzip/SevenZipManager;->getInstance()Lcom/moba/sevenzip/SevenZipManager;

    move-result-object v16

    int-to-long v1, v9

    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v19

    iget-object v3, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    move-wide/from16 v17, v1

    move-object/from16 v20, v6

    move-object/from16 v21, v3

    move-wide/from16 v22, v24

    invoke-virtual/range {v16 .. v23}, Lcom/moba/sevenzip/SevenZipManager;->addAssetTask(JLandroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;J)Z

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v1

    int-to-long v4, v0

    iget v7, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    iget v8, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractPSS:I

    sget v0, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v3, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    move-object/from16 v2, p0

    move-object/from16 v16, v3

    move-object v3, v13

    move/from16 v17, v9

    move v9, v0

    move-object/from16 v18, v10

    move-object/from16 v10, v16

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    add-int/lit8 v9, v17, 0x1

    move-object/from16 v10, v18

    goto/16 :goto_3

    :catchall_2
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Extract Resources.dat, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_6
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-eqz v1, :cond_a

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    new-instance v1, Ljava/io/File;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v1, v0, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->extractFromJarFile()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->extractFromZipFile()Ljava/lang/String;

    move-result-object v0

    :cond_7
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_8
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v0, :cond_9

    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-float v0, v2

    mul-float v0, v0, v28

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    double-to-int v9, v2

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Extract libResources.so GetFileSize, Throwable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v9, 0x0

    :goto_5
    iget v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    invoke-static {}, Lcom/moba/sevenzip/SevenZipManager;->getInstance()Lcom/moba/sevenzip/SevenZipManager;

    move-result-object v16

    iget v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    int-to-long v2, v0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v19

    iget-object v0, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    move-wide/from16 v17, v2

    move-object/from16 v20, v0

    move-wide/from16 v21, v24

    invoke-virtual/range {v16 .. v22}, Lcom/moba/sevenzip/SevenZipManager;->addFileTask(JLjava/lang/String;Ljava/lang/String;J)Z

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v0

    int-to-long v4, v9

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    iget v7, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    iget v8, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mEndExtractPSS:I

    sget v9, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v10, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object v3, v13

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V

    goto/16 :goto_6

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not exists in path: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    goto :goto_6

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Extract libResources.so, nativeLibraryDir is null or empty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    goto :goto_6

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Extract libResources.so, applicationInfo is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Extract libResources.so, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method private extractFromJarFile()Ljava/lang/String;
    .locals 6

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "extractFromJarFile, getInputStream, Throwable: "

    const-string v2, "jar:file://"

    const/4 v3, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getResourcesPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    move-object v1, v3

    :goto_0
    const-string v2, "extractFromJarFile"

    invoke-direct {p0, v1, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->writeStream2Dat(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v0, :cond_0

    move-object v3, v1

    goto :goto_1

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "extractFromJarFile, writeStream, Throwable: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/muf/sdk/service/crash/LogService;->E(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_0
    :goto_1
    return-object v3
.end method

.method private extractFromZipFile()Ljava/lang/String;
    .locals 7

    const-string v0, "MobaGameUnityActivity"

    const/4 v1, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getResourcesPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "!"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "extractFromZipFile, find apk, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    move-object v2, v1

    :goto_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v1

    :cond_0
    :try_start_1
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v2, :cond_1

    :try_start_3
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-object v1

    :cond_1
    :try_start_4
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "libResources.so"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v5, :cond_1

    goto :goto_2

    :catchall_2
    move-exception v2

    goto :goto_1

    :catchall_3
    move-exception v2

    move-object v3, v1

    :goto_1
    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extractFromZipFile, find Resources, Throwable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/muf/sdk/service/crash/LogService;->E(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :cond_2
    move-object v4, v1

    :goto_2
    if-eqz v4, :cond_3

    :try_start_6
    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    const-string v4, "extractFromZipFile"

    invoke-direct {p0, v2, v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->writeStream2Dat(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-nez v0, :cond_3

    move-object v1, v2

    goto :goto_3

    :catchall_4
    move-exception v2

    :try_start_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extractFromZipFile, writeStream, Throwable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :cond_3
    :goto_3
    if-eqz v3, :cond_4

    :try_start_8
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :catchall_5
    :cond_4
    return-object v1

    :catchall_6
    move-exception v0

    if-eqz v3, :cond_5

    :try_start_9
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    :catchall_7
    :cond_5
    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method private forceHideSplashScreen()V
    .locals 1

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$12;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getAndResetSharedPreferences(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eq v0, p2, :cond_0

    if-eqz p3, :cond_0

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static getDeepLinkURI()Ljava/lang/String;
    .locals 4

    const-string v0, "getDeepLinkURI, URLDecoder: "

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    const-string v2, ""

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    const-string v3, "UTF8"

    invoke-static {v1, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getDeepLinkURI, URLDecoder Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getDeepLinkURI: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;)V

    :cond_2
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    sput-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mDeepLinkUri:Ljava/lang/String;

    return-object v0

    :cond_3
    :goto_1
    return-object v2
.end method

.method private getNewSystemUiVisibility()I
    .locals 1

    const/16 v0, 0x1706

    return v0
.end method

.method private getResourcesPath()Ljava/lang/String;
    .locals 14

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "getResourcesPath, new path not exists: "

    const-string v2, "getResourcesPath, new path: "

    const-string v3, "getResourcesPath, install Root: "

    const-string v4, "getResourcesPath, /split_config not found in path: "

    const-string v5, "getResourcesPath, ! not found in path: "

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "findLibrary"

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v12, v11, v13

    invoke-virtual {v8, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v9, v10, [Ljava/lang/Object;

    const-string v10, "Resources"

    aput-object v10, v9, v13

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v6, :cond_0

    :try_start_1
    const-string v1, "getResourcesPath, path is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v7

    :cond_0
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1d

    if-gt v7, v8, :cond_1

    return-object v6

    :cond_1
    const-string v7, "!"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    return-object v6

    :cond_2
    const-string v5, "/split_config."

    invoke-virtual {v6, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    return-object v6

    :cond_3
    invoke-virtual {v6, v13, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    :cond_4
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-eqz v3, :cond_7

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_0

    :cond_5
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "!/lib/"

    invoke-virtual {v6, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Ljava/io/File;

    invoke-virtual {v7, v13, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    return-object v6

    :cond_6
    const-string v1, "getResourcesPath, done"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :cond_7
    :goto_0
    return-object v6

    :catchall_0
    move-exception v1

    move-object v7, v6

    goto :goto_1

    :catchall_1
    move-exception v1

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getResourcesPath, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_2
    return-object v7
.end method

.method public static getSDPath()Ljava/lang/String;
    .locals 3

    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getSDPath, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    return-object v0
.end method

.method private getVideoPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "UnityPlayer, SplashScreen, getVideoPath, not exists file: "

    const-string v2, "UnityPlayer, SplashScreen, getVideoPath, not exists asset: "

    const-string v3, ""

    :try_start_0
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-direct {v4, v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v3, p1

    goto :goto_1

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/FileUtile;->IsFileExist(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, p1, v5, p2}, Lcom/moba/unityplugin/Utils;->CopyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance p1, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, getVideoPath, Throwable: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return-object v3
.end method

.method private hideExtractScreen()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    const-string v1, "MobaGameUnityActivity"

    if-nez v0, :cond_0

    const-string v0, "hideExtractScreen, hided..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "hideExtractScreen..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    if-eqz v3, :cond_1

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    if-eqz v2, :cond_2

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$4;

    invoke-direct {v0, p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity$4;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;)V

    const-wide/16 v3, 0x1

    invoke-virtual {v2, v0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_3

    const-string v0, "hideExtractScreen, clear tasks"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_3
    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    return-void
.end method

.method private initNativeLoginSwitch()V
    .locals 7

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->isChannelAvailable()Z

    move-result v0

    const-string v1, "MobaGameUnityActivity"

    if-eqz v0, :cond_3

    const-string v0, "newcoldstart_mainctrl"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "initNativeLoginSwitch, newcoldstart_mainctrl: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v4, "newcoldstart_mainctrl_result"

    const-string v5, "newcoldstart_cppcopyloadso4cpp"

    if-lez v3, :cond_2

    add-int/lit8 v3, v3, -0x1

    invoke-static {p0, v0, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    const/4 v0, 0x1

    invoke-static {p0, v4, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    const-string v3, "newcoldstart_cppcopyloadso4java"

    invoke-static {p0, v3, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "initNativeLoginSwitch, newcoldstart_cppcopyloadso4java: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    if-lez v2, :cond_4

    add-int/lit8 v2, v2, -0x1

    invoke-static {p0, v3, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v5, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v5, v0}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_4

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    goto :goto_0

    :cond_2
    invoke-static {p0, v4, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p0, v5, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "initNativeLoginSwitch, NativeLogin not available on channel: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method

.method private initWebViewSettings()V
    .locals 3

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initWebViewSettings, setDataDirectorySuffix, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private insertOrReplaceTask(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/sevenzip/SevenZipTask;

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    invoke-virtual {v1}, Lcom/moba/sevenzip/SevenZipTask;->getTotalFileCount()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    invoke-virtual {v1}, Lcom/moba/sevenzip/SevenZipTask;->getCurrentFileCount()I

    move-result v1

    add-int/2addr v2, v1

    iput v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertOrReplaceTask, Map, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "insertOrReplaceTask, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private killMe(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsKilled:Z

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "killMe, from: "

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", killed..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsKilled:Z

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v3, "__ACTIVITY_TAG_"

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", pid: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", tid: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", threadId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "killMe"

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkReport(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", finish, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_0
    :try_start_3
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", killProcess, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private loadIL2CPP()V
    .locals 12

    const-string v0, "newcoldstart_skip_fake_il2cpp"

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "loadIL2CPP, CPUArchitecture: "

    const-string v3, "loadIL2CPP, newcoldstart_use_fake_il2cpp: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/moba/unityplugin/DynamicSOLoader;->setLoggable(Z)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/moba/unityplugin/DynamicSOLoader;->setGameProcess(Z)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, p0}, Lcom/moba/unityplugin/DynamicSOLoader;->setActivity(Landroid/app/Activity;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/moba/unityplugin/DynamicSOLoader;->setPersistentAssetsDataPath(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/moba/unityplugin/DynamicSOLoader;->setUseMD5(Z)V

    invoke-static {p0}, Lcom/moba/unityplugin/CPUArch;->get(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v6

    iput-boolean v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUseFakeIL2CPP:Z

    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v8, "RepackIL2CPP"

    if-ne v6, v8, :cond_4

    :try_start_1
    iget-boolean v9, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLoadLibLogic:Z

    if-eqz v9, :cond_4

    invoke-static {p0, v0, v7}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v5, :cond_0

    invoke-static {p0, v0, v7}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v9, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v0, 0x0

    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_2

    iput-boolean v7, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUseFakeIL2CPP:Z

    iput-boolean v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_2
    :try_start_2
    const-class v0, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v9, "findLibrary"

    new-array v10, v5, [Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    aput-object v11, v10, v7

    invoke-virtual {v3, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v9, v5, [Ljava/lang/Object;

    const-string v10, "il2cpp"

    aput-object v10, v9, v7

    invoke-virtual {v3, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    iput-boolean v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    :try_start_3
    iput-boolean v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    :cond_4
    :goto_1
    const-string v0, "newcoldstart_cpp_use_fake_il2cpp"

    iget-boolean v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    if-nez v3, :cond_5

    const/4 v3, 0x1

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    :goto_2
    invoke-static {p0, v0, v3}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/moba/unityplugin/UnityConfig;->setPersistentAssetsDataPath(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    :goto_3
    invoke-static {p0, v0}, Lcom/moba/unityplugin/UnityConfig;->init(Landroid/app/Activity;Z)V

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    if-nez v0, :cond_7

    const/4 v7, 0x1

    :cond_7
    invoke-static {p0, v7}, Lcom/moba/unityplugin/UnityConfig;->getRepackIL2CPPVersion(Landroid/app/Activity;Z)I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-ne v4, v5, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(x86)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_8
    const/4 v3, 0x3

    if-ne v4, v3, :cond_9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(arm64)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_9
    const/4 v3, 0x2

    if-ne v4, v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(arm)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_a
    :goto_4
    if-ne v6, v8, :cond_b

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", This is Repack IL2CPP version: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_b
    const-string v0, "IL2CPP"

    if-ne v6, v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", This is Unity IL2CPP version"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_c
    const-string v0, "Mono"

    if-ne v6, v0, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", This is Unity Mono version"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_d
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", allocator: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityMemoryAllocatorType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", useMD5: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/DynamicSOLoader;->useMD5()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/DynamicSOLoader;->checkUseXXHash()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", useXXHash: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", lXXHashSeed: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/DynamicSOLoader;->getXXHashSeed()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", useFakeIL2CPP: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUseFakeIL2CPP:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isEngineSupportLoadLibLogic: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLoadLibLogic:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isEngineNeedLoadLibLogic: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sput-object v6, Lcom/moonton/sdk/SDKReportClient;->mScriptingBackend:Ljava/lang/String;

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadIL2CPP, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-void
.end method

.method private logicCopyAsync(I)V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    const-string v1, "MobaGameUnityActivity"

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "logicCopyAsync, cpp copy logic..."

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCppCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    const-string v0, ""

    if-eqz p1, :cond_1

    sget-object v1, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-virtual {p1, v1, v0}, Lcom/moba/unityplugin/CopySOResult;->setError(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/moba/unityplugin/CopySOResult;

    sget-object v1, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-direct {p1, v1, v0}, Lcom/moba/unityplugin/CopySOResult;-><init>(Lcom/moba/unityplugin/CopySOResult$eErrorCode;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "logicCopyAsync, java copy logic, from: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    if-nez p1, :cond_4

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_1

    :cond_4
    if-ne p1, v2, :cond_5

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaReCopyLogicStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$20;

    invoke-direct {v1, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$20;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private nativeLoginAsync()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$17;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private onLogicCopyFinished(I)V
    .locals 4

    const/4 v0, 0x1

    if-nez p1, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_10

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_0
    invoke-static {p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "RepackIL2CPP"

    if-ne v1, v2, :cond_b

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_b

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_WithoutExtracted:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_OverrideInstall:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5Missing:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v1}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    if-ne v1, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    :goto_1
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :cond_5
    :goto_2
    const/4 v1, 0x0

    :goto_3
    const-string v2, ""

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-eqz v1, :cond_6

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_4

    :cond_6
    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicMD5Error:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onLogicCopyFinished-"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v0}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_7
    if-ne p1, v0, :cond_9

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-eqz v1, :cond_8

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaReCopyLogicFailed:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_5

    :cond_8
    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaReCopyLogicMD5Error:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :goto_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onNativeLoginLogicCopyFinished-"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v0}, Lcom/moba/unityplugin/CopySOResult;->getErrorCode()Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_9
    move-object p1, v2

    :goto_6
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->cpSo2AppLib:Lcom/moba/unityplugin/CopySOResult;

    invoke-virtual {v0}, Lcom/moba/unityplugin/CopySOResult;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, ", filePath: "

    const-string v3, ", \nfilePath: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ", fileMD5: "

    const-string v3, ", \nfileMD5: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ", not equals to libraryMD5: "

    const-string v3, ", not equals to \nlibraryMD5: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ", fileXXHash: "

    const-string v3, ", \nfileXXHash: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ", not equals to libraryXXHash: "

    const-string v3, ", not equals to \nlibraryXXHash: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ", libraryName: "

    const-string v3, ", \nlibraryName: "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    :cond_a
    invoke-direct {p0, p1, v2, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_7

    :cond_b
    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    const-string v1, "onLogicCopyFinished"

    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicWaitNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkStartGame(Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicNotifyNativeLogin:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->onLogicCopyFinished()Z

    goto :goto_7

    :cond_d
    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaCopyLogicEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCheckStartGameFromJavaCopyLogicEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkStartGame(Ljava/lang/String;)V

    goto :goto_7

    :cond_e
    if-ne p1, v0, :cond_f

    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kCopyLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaReCopyLogicEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCheckStartGameFromJavaReCopyLogicEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    const-string p1, "onNativeLoginLogicCopyFinished"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkStartGame(Ljava/lang/String;)V

    :cond_f
    :goto_7
    return-void

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onLogicCopyFinished, msg: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " != (MSG_SETUP || MSG_UPDATE)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onNativeLoginIfCClassServerReturn(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassServerReturned:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "null"

    const-string v2, "onNativeLoginIfCClassServerReturn, from: "

    const-string v3, "MobaGameUnityActivity"

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", returned..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassServerReturned:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    move-object v5, p1

    goto :goto_1

    :cond_3
    move-object v5, v1

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", serverCode: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", serverValue: "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", serverRawResponse: "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const-string p2, "newcoldstart_ifcclass"

    if-eqz p4, :cond_8

    const-string p3, ""

    if-eq p4, p3, :cond_8

    const-string p3, "0"

    if-ne p4, p3, :cond_5

    goto :goto_3

    :cond_5
    const-string p3, "2"

    if-ne p4, p3, :cond_6

    const/4 p1, 0x2

    invoke-static {p0, p2, p1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p1}, Lcom/moba/unityplugin/AppInfo;->setIfCClass(I)V

    goto :goto_4

    :cond_6
    :try_start_0
    invoke-direct {p0, p1, p4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseNativeLoginSwitch(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginCClass()V

    const-string p3, "newcoldstart_ifcclass_params"

    invoke-static {p0, p3, p4}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setString(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p2, v4}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {v4}, Lcom/moba/unityplugin/AppInfo;->setIfCClass(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    move-object p1, v1

    :goto_2
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_8
    :goto_3
    const/4 p1, 0x0

    invoke-static {p0, p2, p1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {p1}, Lcom/moba/unityplugin/AppInfo;->setIfCClass(I)V

    :goto_4
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginIfCClassFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginInitAndLoad()V

    return-void
.end method

.method private onPreSetupFinished()V
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kPreDownload:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kPreDownloadEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsPreSetupFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginInitAndLoad()V

    return-void
.end method

.method private onSplashLogoFinished(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v0, "onSplashLogoFinished"

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkStartGame(Ljava/lang/String;)V

    if-nez p1, :cond_1

    const-string p1, "null"

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, onSplashLogoFinished, from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isUnityPlayerRemoved: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkPlaySplashVideo(Ljava/lang/String;)V

    return-void
.end method

.method private onSplashVideoFinished(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "null"

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, onSplashVideoFinished, from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onSplashVideoFinished-"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkShowGame(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz p1, :cond_3

    invoke-static {v1}, Lcom/moba/unityplugin/NativeLogin;->setSplashVideoFinished(Z)V

    :cond_3
    return-void
.end method

.method private parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V
    .locals 7

    const-string v0, ", defaultValue: "

    const-string v1, "null"

    const-string v2, ", key: "

    const-string v3, "MobaGameUnityActivity"

    const-string v4, "parseIntParamAndUpdatePref, index: "

    if-eqz p1, :cond_3

    :try_start_0
    array-length v5, p1

    if-ge p2, v5, :cond_3

    aget-object p1, p1, p2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, p4

    :goto_0
    invoke-static {p0, p3, p1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->setInt(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_1

    move-object v6, p3

    goto :goto_1

    :cond_1
    move-object v6, v1

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    move-object p3, v1

    :goto_2
    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", Throwable: "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_3
    return-void
.end method

.method private parseNativeLoginSwitch(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const-string v0, ", params: "

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "null"

    const-string v3, "parseNativeLoginSwitch, from: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    move-object v5, p1

    goto :goto_0

    :cond_0
    move-object v5, v2

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    move-object v5, p2

    goto :goto_1

    :cond_1
    move-object v5, v2

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const-string v4, ";"

    invoke-virtual {p2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const-string v5, "newcoldstart_mainctrl"

    const/4 v6, 0x0

    const/16 v7, 0x3e7

    invoke-direct {p0, v4, v6, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_cpp_login"

    const/4 v8, 0x1

    invoke-direct {p0, v4, v8, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_cpp_update"

    const/4 v8, 0x2

    invoke-direct {p0, v4, v8, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_pre_engine"

    const/4 v8, 0x3

    invoke-direct {p0, v4, v8, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_cppcopyloadso4java"

    const/4 v8, 0x4

    invoke-direct {p0, v4, v8, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_cpplog"

    const/4 v8, 0x5

    invoke-direct {p0, v4, v8, v5, v6}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_refresh_popup"

    const/4 v6, 0x6

    invoke-direct {p0, v4, v6, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V

    const-string v5, "newcoldstart_skip_refresh_if_lack_disk_space"

    const/4 v6, 0x7

    invoke-direct {p0, v4, v6, v5, v7}, Lcom/moba/unityplugin/MobaGameUnityActivity;->parseIntParamAndUpdatePref([Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, v2

    :goto_2
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    move-object p2, v2

    :goto_3
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    return-void
.end method

.method private playSplashVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "null"

    const-string v2, "UnityPlayer, SplashScreen, from: "

    const-string v3, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", playSplashVideo, is playing..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    move-object v4, p1

    goto :goto_1

    :cond_2
    move-object v4, v1

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", isUnityPlayerRemoved: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", playSplashVideo..."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashVideo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashVideoStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v4, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/moba/unityplugin/MobaGameUnityActivity$22;

    invoke-direct {v4, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$22;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    const-wide/16 v5, 0x1770

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    move-object v1, p1

    :cond_4
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", playSplashVideo, postDelayed, Throwable: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$23;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$23;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private preSetup(Ljava/lang/String;)V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$13;

    invoke-direct {v1, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$13;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private removeAllSplashVideoViews(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, removeAllSplashVideoViews, from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "null"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance p1, Lcom/moba/unityplugin/MobaGameUnityActivity$27;

    invoke-direct {p1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$27;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private removeSplashLogoView(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    if-nez v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, removeSplashLogoView\uff0c from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "null"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    iput-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    iput-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    if-eqz v0, :cond_5

    iput-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$9;

    invoke-direct {v1, p0, v0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$9;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;Ljava/lang/String;)V

    const-wide/16 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method

.method private reportCheckStartGame()V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    const/16 v1, 0x1000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "kStartEngine4096"

    invoke-static {p0, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x4

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x8

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x10

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v2, 0x20

    :cond_5
    add-int/2addr v0, v2

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    :cond_6
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckStartGameReportedStep:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "kStartEngine"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    return-void
.end method

.method private restart(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsRestart:Z

    const-string v1, "MobaGameUnityActivity"

    const-string/jumbo v2, "restart, from: "

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", restart..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsRestart:Z

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v3, "__ACTIVITY_TAG_"

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", pid: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", tid: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", threadId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string/jumbo v0, "restart"

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkReport(Ljava/lang/String;)V

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcom/moba/unityplugin/AndroidUtile;->ReStart(Landroid/app/Activity;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setFullScreenWindowsAndroidP()V
    .locals 3

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, 0x1

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x606

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    const/high16 v1, 0x8000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setFullScreenWindowsAndroidP, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private setupIL2CPP()Z
    .locals 20

    move-object/from16 v1, p0

    const-string v0, ")"

    const-string v2, "MobaGameUnityActivity"

    const-string/jumbo v3, "setupIL2CPP, set engine load logic, exists liblogic: "

    const-string v4, ", NativeLoginJ"

    const-string/jumbo v5, "setupIL2CPP, java set fake il2cpp load logic, exists liblogic: "

    const-string/jumbo v6, "setupIL2CPP, CPUArchitecture: "

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const-string v9, "RepackIL2CPP"

    if-ne v8, v9, :cond_13

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/CPUArch;->get(Landroid/content/Context;)I

    move-result v12

    iget-boolean v13, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    if-nez v13, :cond_0

    const/4 v13, 0x1

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    :goto_0
    invoke-static {v1, v13}, Lcom/moba/unityplugin/UnityConfig;->getRepackIL2CPPVersion(Landroid/app/Activity;Z)I

    move-result v13

    iget-boolean v15, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v15, :cond_1

    :try_start_2
    const-string/jumbo v3, "setupIL2CPP, cpp loaded logic"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v17, v0

    move-object/from16 v18, v4

    move-object v3, v8

    move/from16 v19, v13

    const/4 v0, 0x0

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_a

    :cond_1
    :try_start_3
    sget-object v15, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v14, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadLogicStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v15, v14, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    iget-boolean v7, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    const-string v14, ", exists UnityData_NEW/Managed/Metadata/global-metadata.dat: "

    const-string v15, "/Metadata/global-metadata.dat"

    move-object/from16 v17, v0

    const-string v0, "UnityData_NEW/Managed"

    move-object/from16 v18, v4

    const-string v4, "liblogic"

    move/from16 v19, v13

    const-string v13, ", length: "

    if-eqz v7, :cond_5

    :try_start_4
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/moba/unityplugin/DynamicSOLoader;->loadDynamicLibrary(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string/jumbo v5, "setupIL2CPP, java loaded logic"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetEngineLoadLibLogicPath(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v5, :cond_2

    :try_start_5
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object v3, v8

    :try_start_6
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catchall_1
    move-object v3, v8

    :catchall_2
    nop

    goto :goto_1

    :cond_2
    move-object v3, v8

    goto :goto_1

    :cond_3
    move-object v3, v8

    :try_start_7
    const-string/jumbo v0, "setupIL2CPP, set engine load logic failed"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    goto/16 :goto_2

    :cond_4
    move-object v3, v8

    const-string/jumbo v0, "setupIL2CPP, java loaded logic failed"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :goto_1
    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    move-object v3, v8

    :try_start_8
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    if-eqz v7, :cond_6

    :try_start_9
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    :cond_6
    :try_start_a
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->NativeSetupIL2CPP()I

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :goto_2
    if-nez v0, :cond_7

    :try_start_b
    sget-object v4, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadLogicEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v4, v5, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    goto :goto_3

    :cond_7
    :try_start_c
    sget-object v4, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadLogicError:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v4, v5, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :goto_3
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isSOSplit()Z

    move-result v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    if-nez v0, :cond_a

    if-eqz v4, :cond_a

    :try_start_d
    iget-boolean v5, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    if-eqz v5, :cond_8

    const-string/jumbo v5, "setupIL2CPP, cpp loaded split"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_8
    sget-object v5, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v8, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadSplitSOStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v5, v7, v8}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v5

    invoke-virtual {v5}, Lcom/moba/unityplugin/DynamicSOLoader;->loadSplit()I

    move-result v5

    const-string/jumbo v7, "setupIL2CPP, java loaded split"

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v5, :cond_9

    sget-object v7, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v8, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v13, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadSplitSOEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v7, v8, v13}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    goto :goto_5

    :cond_9
    sget-object v7, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v8, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v13, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kJavaLoadSplitSOError:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v7, v8, v13}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_5

    :cond_a
    :goto_4
    move v5, v0

    :goto_5
    :try_start_e
    invoke-direct/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->cleanupIL2CPP()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v7, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    const/4 v10, 0x1

    if-ne v12, v10, :cond_b

    :try_start_f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "(x86)"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_b
    const/4 v10, 0x3

    if-ne v12, v10, :cond_c

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "(arm64)"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_c
    const/4 v10, 0x2

    if-ne v12, v10, :cond_d

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "(arm)"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_d
    :goto_6
    if-ne v3, v9, :cond_e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", This is Repack IL2CPP version: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, v19

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    goto :goto_7

    :cond_e
    :try_start_10
    const-string v9, "IL2CPP"
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    if-ne v3, v9, :cond_f

    :try_start_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", This is Unity IL2CPP version"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto :goto_7

    :cond_f
    :try_start_12
    const-string v9, "Mono"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    if-ne v3, v9, :cond_10

    :try_start_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", This is Unity Mono version"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    :cond_10
    :goto_7
    :try_start_14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", allocator: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityMemoryAllocatorType:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "(cppMainCtrl: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", cppCopyLoad: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginCopyLoadSO:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", preEngine: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerPreEngine:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", engineSupportLazyLogic: "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-object/from16 v3, v17

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", isSOSplit: "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", elapsedTime: "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " milliseconds"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", checkLibUnity(engineSupport: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLibUnity:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", copy: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCopyLibUnity:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", verify: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCheckLibUnity:Lcom/moba/unityplugin/DynamicSOLoader$VerifyResult;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", load: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLoadLibUnity:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", fakeIL2CPP(use: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUseFakeIL2CPP:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", engineSupport: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineSupportLoadLibLogic:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", engineNeedLoad: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsEngineNeedLoadLibLogic:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    if-nez v5, :cond_11

    :try_start_15
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    const/16 v16, 0x1

    goto :goto_9

    :cond_11
    const/16 v4, 0x7d6

    if-ne v0, v4, :cond_12

    :try_start_16
    const-string v0, "__New_Logic_Dir__"

    const-string v4, ""

    const/4 v5, 0x1

    invoke-static {v1, v0, v4, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_8

    :catchall_4
    move-exception v0

    const/4 v7, 0x0

    goto :goto_b

    :cond_12
    :goto_8
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    const/16 v16, 0x0

    :goto_9
    :try_start_17
    new-instance v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-direct {v0}, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;-><init>()V

    iput-wide v7, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipTotalTimeMS:J

    invoke-static {v3, v0}, Lcom/moonton/sdk/SDKReportClient;->SendLog(Ljava/lang/String;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_5

    move/from16 v7, v16

    goto :goto_c

    :catchall_5
    move-exception v0

    move/from16 v7, v16

    goto :goto_b

    :cond_13
    const/4 v5, 0x1

    const/4 v7, 0x1

    goto :goto_c

    :catchall_6
    move-exception v0

    const/4 v5, 0x1

    :goto_a
    const/4 v7, 0x1

    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "setupIL2CPP, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2, v0}, Lcom/muf/sdk/service/crash/LogService;->E(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-direct {v2}, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;-><init>()V

    invoke-static {v0, v2}, Lcom/moonton/sdk/SDKReportClient;->SendLog(Ljava/lang/String;Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;)V

    :goto_c
    return v7
.end method

.method private showErrorDialogAndReExtract(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$18;

    invoke-direct {v0, p0, p2, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$18;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_1
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const-string p1, ""

    :goto_1
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->restart(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private showExtractScreen()V
    .locals 5

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    const-string v1, "MobaGameUnityActivity"

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showExtractScreen, showing..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string/jumbo v0, "showExtractScreen..."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v2, 0x31

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcom/moba/unityplugin/R$layout;->extrat_screen:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractScreenView:Landroid/view/View;

    invoke-virtual {p0, v2, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/moba/unityplugin/R$anim;->fade_in:I

    invoke-static {v0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    sget v2, Lcom/moba/unityplugin/R$id;->extrator_parent:I

    invoke-virtual {p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    sget v0, Lcom/moba/unityplugin/R$id;->progress_bar:I

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/ClipDrawable;

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBar:Landroid/graphics/drawable/ClipDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/ClipDrawable;->setLevel(I)Z

    sget v0, Lcom/moba/unityplugin/R$id;->progress_number_label:I

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressBarLabel:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$3;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showGame(Ljava/lang/String;)V
    .locals 7

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    const-string v1, "UnityPlayer, showGame, from: "

    const-string v2, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", newcoldstart_pre_engine: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", elapsedTimeMS: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCreateBeginTime:J

    sub-long/2addr v3, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowGame:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->removeSplashLogoView(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->removeAllSplashVideoViews(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LoginMgr;->getLogic()Lcom/moba/unityplugin/login/LoginLogic;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/login/LoginLogic;->onFinish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private showNoSpaceError(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    const-string v0, ""

    if-nez p1, :cond_1

    move-object p1, v0

    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Show no space error("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    sget p1, Lcom/moba/unityplugin/R$string;->SpaceTips:I

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_0
    new-instance p1, Lcom/moba/unityplugin/MobaGameUnityActivity$11;

    invoke-direct {p1, p0, p2, p3}, Lcom/moba/unityplugin/MobaGameUnityActivity$11;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Z)V

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showSplashLogo()V
    .locals 19

    move-object/from16 v1, p0

    const-string v2, "UnityPlayer, SplashScreen, showSplashLogo, startDuration: "

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v3, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "UnityPlayer, SplashScreen, showSplashLogo, showing..."

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "UnityPlayer, SplashScreen, showSplashLogo"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v0, "__SplashLogoStartDuration__"

    const-string v5, "0"

    invoke-direct {v1, v0, v5, v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAndResetSharedPreferences(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const-string v6, "__SplashLogoEndDuration__"

    invoke-direct {v1, v6, v5, v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAndResetSharedPreferences(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    const-string v7, "__SplashLogoStayDuration__"

    const/4 v8, 0x0

    invoke-direct {v1, v7, v5, v8}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAndResetSharedPreferences(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v9, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    goto :goto_0

    :catchall_1
    nop

    move-wide v13, v9

    goto :goto_0

    :catchall_2
    nop

    move-wide v11, v9

    move-wide v13, v11

    :goto_0
    move-wide v5, v9

    :goto_1
    cmp-long v0, v11, v9

    if-eqz v0, :cond_3

    cmp-long v0, v5, v9

    if-eqz v0, :cond_3

    add-long v15, v11, v5

    add-long/2addr v15, v13

    goto :goto_2

    :cond_3
    const-wide/16 v15, 0x4b0

    :goto_2
    const-wide/16 v13, 0x1388

    cmp-long v0, v15, v13

    if-lez v0, :cond_4

    move-wide v15, v13

    :cond_4
    :try_start_3
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v0, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v7, Lcom/moba/unityplugin/MobaGameUnityActivity$7;

    invoke-direct {v7, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity$7;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    const-wide/16 v17, 0x64

    add-long v13, v15, v17

    invoke-virtual {v0, v7, v13, v14}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v13, "UnityPlayer, SplashScreen, showSplashLogo, postDelayed, Throwable: "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashLogo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v7}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v7, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kShowSplashLogo:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v13, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kShowSplashLogoStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v7, v13}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :try_start_4
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v0, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x11

    iput v7, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v8, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v8, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    sget v13, Lcom/moba/unityplugin/R$layout;->splash_screen:I

    const/4 v14, 0x0

    invoke-virtual {v7, v13, v14}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    iput-object v7, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v7, v13}, Landroid/view/View;->setAlpha(F)V

    iget-object v7, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v7, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    iget-object v8, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    invoke-virtual {v7, v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v7, Lcom/moba/unityplugin/R$anim;->fade_in:I

    invoke-static {v0, v7}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", endDuration: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v7

    cmp-long v0, v11, v9

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    goto :goto_4

    :cond_6
    const-wide/16 v11, 0x3e8

    cmp-long v0, v7, v11

    if-lez v0, :cond_7

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    :cond_7
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/moba/unityplugin/R$anim;->fade_out:I

    invoke-static {v0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v7

    cmp-long v0, v5, v9

    if-eqz v0, :cond_8

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    invoke-virtual {v0, v5, v6}, Landroid/view/animation/Animation;->setDuration(J)V

    goto :goto_5

    :cond_8
    const-wide/16 v5, 0xc8

    cmp-long v0, v7, v5

    if-lez v0, :cond_9

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    invoke-virtual {v0, v5, v6}, Landroid/view/animation/Animation;->setDuration(J)V

    :cond_9
    :goto_5
    const-string v0, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->isTaptestPlaySplashVideo()Z

    move-result v4

    :cond_a
    if-nez v4, :cond_b

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    const-wide/16 v4, 0x1388

    invoke-virtual {v0, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    :cond_b
    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    iget-object v2, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    invoke-virtual {v0, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "UnityPlayer, SplashScreen, showSplashLogo, Throwable: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    const-string v0, "Throwable"

    invoke-direct {v1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashLogo(Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method private startGame(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v11, p0

    const-string v0, "__First_Start_After_Extracted__"

    if-nez p1, :cond_0

    const-string v1, "null"

    move-object v12, v1

    goto :goto_0

    :cond_0
    move-object/from16 v12, p1

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    const-string v2, "UnityPlayer, startGame, from: "

    const-string v13, "MobaGameUnityActivity"

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "RepackIL2CPP"

    if-ne v1, v3, :cond_3

    iget-object v4, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/moba/unityplugin/AppInfo;->getExternalRealVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v5

    invoke-virtual {v5}, Lcom/moba/unityplugin/DynamicSOLoader;->getBinaryPatchMD5RealVersion()Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v4, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v0, "kStartEngine4160"

    const/16 v1, 0x1040

    invoke-static {v11, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startGame, realVersion: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", not equals to binaryPatchMD5RealVersion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "realversion.xml\u7684\u7248\u672c\u53f7\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u548cBinaryPatchMD5.xml\u7684realversion: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4e0d\u5339\u914d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "startGame"

    invoke-direct {v11, v2, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->showErrorDialogAndReExtract(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v1

    const-string v3, "SDKVerify"

    const-string v5, "BinaryPatchMD5.xml"

    const-string v6, ""

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    move-object/from16 v2, p0

    move-object v4, v0

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportColdStartAppVerify(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MobaGameUnityActivity, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/SDKReportClientBridge;->SendError(Ljava/lang/String;)V

    return-void

    :cond_3
    sget-object v4, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v5, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartGame:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v4, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    const-string v4, "kStartEngine4161"

    const/16 v5, 0x1041

    invoke-static {v11, v4, v5}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicLoadedTimeMS:J

    iget-boolean v4, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", add UnityPlayer"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v4, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    iget-object v7, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v4}, Lcom/unity3d/player/UnityPlayer;->requestFocus()Z

    iput-boolean v6, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", add UnityPlayer, translationX: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayerTranslationX:F

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    const/4 v14, 0x0

    goto :goto_1

    :cond_6
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", exists UnityPlayer"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    const/4 v14, 0x1

    :goto_1
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kLoadLogic:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v2, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    const-string v2, "kStartEngine4162"

    const/16 v4, 0x1042

    invoke-static {v11, v2, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string v15, ""

    if-ne v1, v3, :cond_d

    invoke-direct/range {p0 .. p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->setupIL2CPP()Z

    move-result v1

    if-nez v1, :cond_9

    const-string v0, "kStartEngine4163"

    const/16 v1, 0x1043

    invoke-static {v11, v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string/jumbo v0, "startGame, setupIL2CPP failed, restart"

    invoke-static {v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_8
    const-string/jumbo v0, "startGame-failed"

    invoke-direct {v11, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->restart(Ljava/lang/String;)V

    return-void

    :cond_9
    :try_start_1
    new-instance v1, Ljava/io/File;

    iget-object v2, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "__Extracted_Result__"

    invoke-static {v11, v1, v15}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "__Extracted_UUID__"

    invoke-static {v11, v1, v15}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v0, v15}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_2

    :cond_a
    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_b
    :goto_2
    const/4 v6, 0x1

    :cond_c
    if-eqz v6, :cond_d

    invoke-static {v11, v0, v1, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "__Extracted_Version__"

    invoke-static {v11, v0, v15}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v1

    const-string v3, "First Start After Extract"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v11, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCreateBeginTime:J

    sub-long/2addr v4, v6

    const-string v6, ""

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget v9, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    move-object/from16 v2, p0

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startGame, First Start After Extract, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    :goto_3
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v1, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kStartEngine:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;

    invoke-direct {v0, v11, v14, v12}, Lcom/moba/unityplugin/MobaGameUnityActivity$21;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;ZLjava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "and_taptap_test"

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v15}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dev_taptest_logic_loaded_delay"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_e

    const-string/jumbo v1, "startGame-[NotifyStartGameByUnityEngine-Dev], please press Home key. sleep 6s"

    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v2, 0x1770

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    :cond_e
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_4

    :cond_f
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_4
    return-void
.end method

.method private stopSplashLogo(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashLogoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "null"

    const-string v2, "UnityPlayer, SplashScreen, from: "

    const-string v3, "MobaGameUnityActivity"

    if-nez v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", stopSplashLogo, stoped"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", stopSplashLogo"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    new-instance p1, Lcom/moba/unityplugin/MobaGameUnityActivity$8;

    invoke-direct {p1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$8;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private stopSplashVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsSplashVideoPlaying:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnityPlayer, SplashScreen, from: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "null"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", stopSplashVideo, stoped"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$24;

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$24;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private writeStream2Dat(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    const-string v0, "MobaGameUnityActivity"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->getInstance()Lcom/moba/unityplugin/DynamicSOLoader;

    move-result-object v2

    const-string v3, "libResources"

    invoke-virtual {v2, v3}, Lcom/moba/unityplugin/DynamicSOLoader;->getApplibFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_1
    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    :try_start_0
    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-direct {v7, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v8, Ljava/io/BufferedOutputStream;

    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v3, 0x2000

    :try_start_2
    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v7, v3}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_2

    invoke-virtual {v8, v3, v6, v9}, Ljava/io/BufferedOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, v2

    goto :goto_2

    :catchall_0
    move-exception v2

    goto :goto_1

    :catchall_1
    move-exception v2

    move-object v8, v1

    goto :goto_1

    :catchall_2
    move-exception v2

    move-object v7, v1

    move-object v8, v7

    :goto_1
    new-array v3, v5, [Ljava/lang/Object;

    aput-object p2, v3, v6

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    const-string/jumbo v2, "writeStream2Dat, from: %s, Throwable: %s"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/muf/sdk/service/crash/LogService;->E(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_2
    if-eqz v8, :cond_3

    :try_start_3
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v2

    new-array v3, v5, [Ljava/lang/Object;

    aput-object p2, v3, v6

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    const-string/jumbo v2, "writeStream2Dat, from: %s, close bos, Throwable: %s"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_3
    if-eqz v7, :cond_4

    :try_start_4
    invoke-virtual {v7}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v2

    new-array v3, v5, [Ljava/lang/Object;

    aput-object p2, v3, v6

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    const-string/jumbo v2, "writeStream2Dat, from: %s, close bis, Throwable: %s"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_4
    if-eqz p1, :cond_5

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p1

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p2, v2, v6

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v4

    const-string/jumbo p1, "writeStream2Dat, from: %s, close is, Throwable: %s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_5
    return-object v1
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity$1;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/content/Context;)V

    invoke-super {p0, v0}, Lcom/unity3d/player/UnityPlayerActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public isTaptestPlaySplashVideo()Z
    .locals 3

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mTaptestPlaySplashVideo:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string/jumbo v1, "taptest_play_splashvideo"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->contains(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityPlayerPrefs;->getInt(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mTaptestPlaySplashVideo:I

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/UnityPlayerPrefs;->remove(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iput v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mTaptestPlaySplashVideo:I

    :cond_1
    :goto_0
    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mTaptestPlaySplashVideo:I

    if-ne v0, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 10

    const-string v0, "onActivityResult"

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    const-string v2, "MobaGameUnityActivity"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    sget-object v4, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    :try_start_0
    sget-object v4, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/moba/unityplugin/GameActivityEventListener;

    invoke-virtual {v4, p1, p2, p3}, Lcom/moba/unityplugin/GameActivityEventListener;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onActivityResult, ActivityEventListener, Throwable: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/FacebookManager;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onActivityResult, FacebookManager, Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_2
    const/4 v1, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    :try_start_2
    const-string v6, "com.moba.unityplugin.SocialGooglePlay"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "OnActivityResult"

    new-array v8, v4, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v3

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v5

    const-class v9, Landroid/content/Intent;

    aput-object v9, v8, v1

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    aput-object p3, v8, v1

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, SocialGooglePlay, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_3
    :try_start_3
    const-string v6, "com.muf.sdk.VKManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_4

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    const-class v8, Landroid/content/Intent;

    aput-object v8, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    aput-object p3, v8, v1

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v6, :cond_4

    return-void

    :catchall_3
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, VKManager, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :try_start_4
    const-string v6, "com.moba.unityplugin.StreamManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_5

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    const-class v8, Landroid/content/Intent;

    aput-object v8, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    aput-object p3, v8, v1

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, StreamManager, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_4
    :try_start_5
    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/SDKImageHelper;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, SDKImageHelper, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_5
    :try_start_6
    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/InAppUpdateProxy;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_7

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, InAppUpdateProxy, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_6
    :try_start_7
    const-string v6, "com.muf.sdk.googleplaycore.DynamicDelivery"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_8

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    const-class v8, Landroid/content/Intent;

    aput-object v8, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    aput-object p3, v8, v1

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_8

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, DynamicDelivery, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_7
    :try_start_8
    const-string v6, "com.muf.sdk.qiniushortvideo.QiniuShortVideo"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_9

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    const-class v8, Landroid/content/Intent;

    aput-object v8, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    aput-object p3, v8, v1

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_9

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, QiniuShortVideo, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_8
    :try_start_9
    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/PermissionManager;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_9

    :catchall_9
    move-exception v6

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v7

    if-eqz v7, :cond_a

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onActivityResult, PermissionManager, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_9
    const/16 v6, 0x1f41

    if-ne p1, v6, :cond_b

    :try_start_a
    const-string v6, "org.onepf.oms.CatappultPayManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    const-class v8, Landroid/content/Intent;

    aput-object v8, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v5

    aput-object p3, v4, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_a

    :catchall_a
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onActivityResult, CatappultPayManager, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    :goto_a
    invoke-super {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "UnityPlayer, SplashScreen, SplashLogo, onAnimationEnd staytime: "

    const-string v2, "UnityPlayer, SplashScreen, SplashLogo, onAnimationEnd: "

    :try_start_0
    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    if-ne p1, v3, :cond_1

    const-string p1, "__SplashLogoStayDuration__"

    const-string v2, "0"

    const/4 v3, 0x1

    invoke-direct {p0, p1, v2, v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAndResetSharedPreferences(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    const-wide/16 v2, 0x0

    :goto_0
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoView:Landroid/view/View;

    if-eqz p1, :cond_3

    new-instance v1, Lcom/moba/unityplugin/MobaGameUnityActivity$10;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$10;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    if-ne p1, v1, :cond_2

    const-string p1, "onAnimationEnd-FadeOut"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->stopSplashLogo(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, SplashScreen, SplashLogo, onAnimationEnd, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 3

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "UnityPlayer, SplashScreen, SplashLogo, onAnimationStart: "

    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeIn:Landroid/view/animation/Animation;

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mSplashLogoAnimationFadeOut:Landroid/view/animation/Animation;

    if-ne p1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, SplashScreen, SplashLogo, onAnimationStart, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "onConfigurationChanged: "

    :try_start_0
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/res/Configuration;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string p1, ""

    invoke-static {p1}, Lcom/moba/unityplugin/AndroidUtile;->onConfigurationChanged(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onConfigurationChanged, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    const-string v0, "__Extracted_PersistentFilesPath__"

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "UnityPlayer, SplashScreen, remove UnityPlayer, translationX: "

    const-string v3, "onCreate, cached PersistentFilesPath: "

    const-string v4, "onCreate, can not read cached PersistentFilesPath, now generate: "

    sput-object p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCreateBeginTime:J

    invoke-static {v5, v6}, Lcom/moba/unityplugin/report/client_report_init;->SetStartupTime(J)V

    invoke-static {p0}, Lcom/moba/unityplugin/ActivityInstanceManager;->SetupEnvironment(Landroid/app/Activity;)V

    iget-wide v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mCreateBeginTime:J

    invoke-static {v5, v6}, Lcom/moba/unityplugin/AppInfo;->setAppBeginTime(J)V

    const/4 v5, 0x1

    invoke-static {p0, v5}, Lcom/moba/unityplugin/AppInfo;->InitActivity(Landroid/app/Activity;Z)V

    const/4 v6, 0x0

    invoke-static {v6}, Lcom/moba/unityplugin/AppInfo;->setExtractAll(Z)V

    const-string v6, "__If_Extracted_Resources__"

    const-string v7, ""

    invoke-static {p0, v6, v7, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :try_start_0
    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "__AppBackgroundTotalCount__"

    const-wide/16 v9, 0x0

    invoke-interface {v6, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v8, "__AppLastBackgroundTime__"

    invoke-interface {v6, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v8, "__AppBackgroundTotalTime__"

    invoke-interface {v6, v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onCreate, backgroundTime, Throwable: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    :try_start_1
    invoke-static {p0, v0, v7}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentDataPath()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", not equals now generate: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_1
    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentDataPath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    invoke-static {p0, v0, v3, v5}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentFilesPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/moba/unityplugin/DeviceEnvironment;->SetPersistentDataPath(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_extractor_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, init DeviceEnvironment, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginIfCClass()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginRequestIfCClass()V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    invoke-static {v0}, Lcom/moba/unityplugin/report/ReportManager;->SetLoggable(Z)V

    invoke-static {v5}, Lcom/moba/unityplugin/report/ReportManager;->SetReportAvailable(Z)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMainStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :try_start_2
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-class v3, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v5}, Lcom/moba/unityplugin/AndroidUtile;->initGPM(Landroid/app/Application;Ljava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, init GPM, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    :try_start_3
    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->InitPerformanceSDK(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, InitPerformanceSDK, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kCheckUnityPlayer:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkUnityPlayer()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->loadIL2CPP()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkLibUnity()V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v4, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kUnityPlayerOnCreateStart:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {v0, v3, v4}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->setRequestedOrientation(I)V

    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onCreate(Landroid/os/Bundle;)V

    sget-object p1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mStaticActivity:Lcom/moba/unityplugin/MobaGameUnityActivity;

    sget-object v0, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kOnCreate:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$ministep;->kUnityPlayerOnCreateEnd:Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    invoke-static {p1, v0, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V

    :try_start_4
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result p1

    invoke-static {p1}, Lcom/moba/unityplugin/ExceptionHandlerManager;->SetDebug(Z)V

    invoke-static {p0}, Lcom/moba/unityplugin/ExceptionHandlerManager;->Install(Landroid/content/Context;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onCreate, init ExceptionHandler, Throwable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    const-string p1, "onCreate"

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkThemeAndDismissSystemBar(Ljava/lang/String;)V

    :try_start_5
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0, v5}, Lcom/moonton/sdk/DeviceInformation;->Init(Landroid/content/Context;Landroid/app/Activity;Z)V

    invoke-static {p0}, Lcom/moonton/sdk/DeviceInformation;->FatchWifiStateInfo(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, init DeviceInformation, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    :try_start_6
    invoke-static {p0, v5}, Lcom/moonton/sdk/SDKReportClient;->Init(Landroid/app/Activity;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, init SDKReportClient, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8
    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/moba/unityplugin/SDKReportManager;->SetPersistentAssetsDataPath(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/FileUtile;->SetAssetManager(Landroid/content/res/AssetManager;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkResources()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->TryUploadLoginLog()V

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/PushNotification;->init(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->ParseDeeplink()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->setFullScreenWindowsAndroidP()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->initWebViewSettings()V

    :try_start_7
    invoke-virtual {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/NativeUtility;->invokeFunctionSetAssetManager(Landroid/content/res/AssetManager;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate, invokeFunctionSetAssetManager, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9
    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->IsArc(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->registerPCInput(Landroid/app/Activity;)V

    :cond_3
    :try_start_8
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerSupportLazyLogic:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getTranslationX()F

    move-result v0

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayerTranslationX:F

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iput-boolean v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsUnityPlayerRemoved:Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayerTranslationX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", from parent: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mViewContainer:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_a

    :catchall_8
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCreate, removeView UnityPlayer, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_a
    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    invoke-direct {v0, p0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iput-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLogicCopyHandler:Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->preSetup(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "onDestroy, NetworkStateReceiver, Throwable: "

    :try_start_0
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onDestroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

    if-eqz v2, :cond_0

    invoke-virtual {p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->IsArc(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->unregisterPCInput(Landroid/app/Activity;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "onNewIntent, tag: "

    const-string v1, "MobaGameUnityActivity"

    const-string v2, "onNewIntent"

    invoke-static {v1, v2}, Lcom/muf/sdk/service/crash/LogService;->I(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->setIntent(Landroid/content/Intent;)V

    invoke-direct {p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkThemeAndDismissSystemBar(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->ParseDeeplink()V

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->GetBuddleTag(Landroid/app/Activity;)I

    move-result p1

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->ResetBuddleTag(Landroid/app/Activity;)V

    const/16 v2, 0x1770

    if-ne p1, v2, :cond_0

    const-string p1, "onNewIntent, tag: UNITY_KILL"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$2;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$2;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    const-wide/16 v2, 0x1

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x190

    if-ne p1, v0, :cond_1

    const-string p1, "MAIN_START_UNITY"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    invoke-static {p0}, Lcom/moba/unityplugin/FireBase;->logNotificationOpen(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onNewIntent, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method protected onPause()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "[ColdStart], onPause, backgroundTotalCount: "

    :try_start_0
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onPause()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", backgroundTotalTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " MS, currentTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", appBeginTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppBeginTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->WakeUnLock()V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkSplashVideoPause()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPause, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :goto_0
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v1, :cond_1

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnApplicationPause()V

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/moba/unityplugin/login/LogicDataProvider;->onActivityPaused(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPause, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 4

    invoke-super {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    sget-object v0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/unityplugin/GameActivityEventListener;

    invoke-virtual {v1, p1, p2, p3}, Lcom/moba/unityplugin/GameActivityEventListener;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onRequestPermissionsResult, ActivityEventListener, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MobaGameUnityActivity"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {p1, p2, p3}, Lcom/moba/unityplugin/PermissionManager;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method protected onResume()V
    .locals 12

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "[ColdStart], onResume, backgroundTotalCount: "

    const-string v2, "onResume, backgroundTime, Throwable: "

    const-string v3, "onResume, NetworkStateReceiver, Throwable: "

    :try_start_0
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onResume()V

    iget-wide v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    cmp-long v10, v4, v8

    if-lez v10, :cond_1

    sub-long v8, v4, v8

    iput-wide v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastBackgroundTime:J

    iget-wide v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    add-long/2addr v10, v8

    iput-wide v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "__AppBackgroundTotalCount__"

    iget v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    int-to-long v10, v10

    invoke-interface {v8, v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v9, "__AppLastBackgroundTime__"

    iget-wide v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastBackgroundTime:J

    invoke-interface {v8, v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v9, "__AppBackgroundTotalTime__"

    iget-wide v10, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    invoke-interface {v8, v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalCount:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastBackgroundTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastBackgroundTime:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " MS, backgroundTotalTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBackgroundTotalTime:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " MS, currentTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastPauseTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", appBeginTime: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppBeginTime()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :catchall_1
    :cond_0
    :goto_0
    iput-wide v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mLastPauseTime:J

    :cond_1
    const-string v1, "onResume"

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkThemeAndDismissSystemBar(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->WakeLock(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

    if-nez v1, :cond_2

    new-instance v1, Lcom/moba/unityplugin/NetworkStateReceiver;

    invoke-direct {v1}, Lcom/moba/unityplugin/NetworkStateReceiver;-><init>()V

    iput-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNetworkStateReceiver:Lcom/moba/unityplugin/NetworkStateReceiver;

    invoke-virtual {p0, v2, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkSplashVideoResume()V

    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    if-eqz v1, :cond_a

    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

    if-nez v1, :cond_3

    iput-boolean v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    iput-boolean v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsExtracting:Z

    const-string v1, "Extract With onResume-NoSpaceErrorShown"

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->extractAll(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "onResume, NoSpaceErrorShown: extracting, waiting for clicking the dialog"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void

    :cond_5
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractorPath:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mNoSpaceErrorPromptDialog:Lcom/moba/unityplugin/ui/PromptDialog;

    if-nez v1, :cond_7

    iput-boolean v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNoSpaceErrorShown:Z

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-direct {p0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->logicCopyAsync(I)V

    return-void

    :cond_6
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicSucceeded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mIsNativeLoginCopyLogicFinished:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->logicCopyAsync(I)V

    return-void

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "onResume, NoSpaceErrorShown: exists __extractor__, waiting for clicking the dialog"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "onResume, NoSpaceErrorShown: restart..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    const-string v1, "onResume-NoSpaceErrorShown"

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->restart(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return-void

    :catchall_3
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onResume, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_a
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v1, :cond_b

    :try_start_6
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnApplicationResume()V

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/moba/unityplugin/login/LogicDataProvider;->onActivityResumed(Landroid/app/Activity;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onResume, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    :goto_3
    return-void
.end method

.method public onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 13

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceFailedCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceFailedCount:I

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getErrorCode()I

    move-result v2

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    if-nez v0, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    move-object v4, v0

    :goto_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/checkDiskMsg.dat"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v5, v1}, Ljava/io/FileOutputStream;->write(I)V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v3

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "No space left on device"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v0, v1

    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractFailedLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Extract Failed. (ErrorCode: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ErrorMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mPersistentAssetsDataPath:Ljava/lang/String;

    invoke-virtual {v4, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", CheckDisk: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "], RetryCount: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getRetryCount()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getMaxRetryCount()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSevenZipTaskFailed, id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", filePath: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v11, "MobaGameUnityActivity"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractTime:J

    sub-long v5, v1, v3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v1

    const/16 v2, 0x1c

    if-gt v1, v2, :cond_3

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->GetTotalPSS(Landroid/app/Activity;)I

    move-result v1

    move v8, v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    const/4 v8, 0x0

    :goto_2
    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v1

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v7

    iget v9, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    sget v10, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v12, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    move-object v2, p0

    move-object v3, v0

    move-wide v4, v5

    move-object v6, v7

    move v7, v9

    move v9, v10

    move-object v10, v12

    invoke-virtual/range {v1 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V

    invoke-static {v11, v0}, Lcom/muf/sdk/service/crash/LogService;->E(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkAllExtractFinished()V

    :try_start_1
    new-instance v0, Lcom/moba/unityplugin/MobaGameUnityActivity$5;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/MobaGameUnityActivity$5;-><init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSevenZipTaskFailed, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method public onSevenZipTaskSetProgress(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->insertOrReplaceTask(Lcom/moba/sevenzip/SevenZipTask;)V

    iget p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    if-ge p1, v0, :cond_0

    return-void

    :cond_0
    iget p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractProgressFileCount:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    const-string p1, "MobaGameUnityActivity"

    const-string v0, "Extract Real Percent is 100"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x63

    iput p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractRealPercent:I

    :cond_1
    return-void
.end method

.method public onSevenZipTaskSetTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->insertOrReplaceTask(Lcom/moba/sevenzip/SevenZipTask;)V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSevenZipTaskSetTotalFileCount, id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", filePath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", totalFileCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getTotalFileCount()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTotalFileCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", taskCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractTaskCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceTotalCount:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onSevenZipTaskStart(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    const-string v1, "MobaGameUnityActivity"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onSevenZipTaskStart, id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", filePath: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Extract Start: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/muf/sdk/service/crash/LogService;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSevenZipTaskSucceeded(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 12

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceSucceededCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mResourceSucceededCount:I

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mExtractSucceededLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    const-string v10, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getRetryCount()I

    move-result v0

    const-string v1, ", filePath: "

    const-string v2, "onSevenZipTaskSucceeded, id: "

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", retryCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getRetryCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getMaxRetryCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getId()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractTime:J

    sub-long v4, v0, v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->GetAndroidVersionCode()I

    move-result v0

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_2

    invoke-static {p0}, Lcom/moba/unityplugin/Utile;->GetTotalPSS(Landroid/app/Activity;)I

    move-result v0

    move v7, v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v0

    const-string v2, "Extract Succeeded"

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v6

    iget v8, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mBeginExtractPSS:I

    sget v9, Lcom/moba/unityplugin/Utile;->kZ7RESOURCE_COUNT:I

    iget-object v11, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mZ7Version:Ljava/lang/String;

    move-object v1, p0

    move-wide v3, v4

    move-object v5, v6

    move v6, v8

    move v8, v9

    move-object v9, v11

    invoke-virtual/range {v0 .. v9}, Lcom/moba/unityplugin/SDKReportManager;->reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Extract Succeeded: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipTask;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/muf/sdk/service/crash/LogService;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkAllExtractFinished()V

    return-void
.end method

.method protected onStart()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onStart()V

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v1, v2, :cond_1

    :try_start_1
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/GameActivityEventListener;

    invoke-virtual {v2}, Lcom/moba/unityplugin/GameActivityEventListener;->onStart()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onStart, ActivityEventListener, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStart, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_1
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v1, :cond_2

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnApplicationStart()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStart, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_2
    return-void
.end method

.method protected onStop()V
    .locals 5

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onStop()V

    sget-object v1, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v1, v2, :cond_1

    :try_start_1
    sget-object v2, Lcom/moba/unityplugin/MobaGameUnityActivity;->mActivityEventListener:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moba/unityplugin/GameActivityEventListener;

    invoke-virtual {v2}, Lcom/moba/unityplugin/GameActivityEventListener;->onStop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onStop, ActivityEventListener, Throwable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStop, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_1
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v1, :cond_2

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnApplicationStop()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStop, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_2
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 4

    const-string v0, "MobaGameUnityActivity"

    :try_start_0
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    const-string v1, "onWindowFocusChanged"

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->checkThemeAndDismissSystemBar(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onWindowFocusChanged, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/moonton/sdk/SDKReportClient;->SendError(Ljava/lang/String;)V

    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUseNativeLoginMainCtrl:Z

    if-eqz v1, :cond_1

    :try_start_1
    invoke-static {p1}, Lcom/moba/unityplugin/NativeLogin;->nativeOnApplicationFocus(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onWindowFocusChanged, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public setFrameRate(F)V
    .locals 4

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    const-class v0, Lcom/unity3d/player/UnityPlayer;

    const-string v1, "mGlView"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    cmpg-float v3, p1, v2

    if-gtz v3, :cond_1

    invoke-virtual {v0, v2, v1}, Landroid/view/Surface;->setFrameRate(FI)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1, v1}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setFrameRate, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGameUnityActivity"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method protected updateUnityCommandLineArguments(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->appendCommandLineArgument(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

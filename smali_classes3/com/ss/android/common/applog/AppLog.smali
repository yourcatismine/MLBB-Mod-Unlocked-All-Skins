.class public Lcom/ss/android/common/applog/AppLog;
.super Ljava/lang/Object;
.source "AppLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/AppLog$IAbSdkVersion;,
        Lcom/ss/android/common/applog/AppLog$ActionReaper;,
        Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;,
        Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;,
        Lcom/ss/android/common/applog/AppLog$FreeSpaceCollector;,
        Lcom/ss/android/common/applog/AppLog$ImageSample;,
        Lcom/ss/android/common/applog/AppLog$ActionQueueItem;,
        Lcom/ss/android/common/applog/AppLog$ActionQueueType;,
        Lcom/ss/android/common/applog/AppLog$ActivityRecord;,
        Lcom/ss/android/common/applog/AppLog$ILogSessionHook;,
        Lcom/ss/android/common/applog/AppLog$ICustomInfo;,
        Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final ACTIVE_RETRY_TIME:J = 0xdbba0L

.field public static final ALIYUN_PUSH:I = 0x9

.field public static final ALLOW_PUSH_SERVICE:I = 0x1

.field public static final BASE_HEADER_KEYS:[Ljava/lang/String;

.field static final BATCH_EVENT_INTERVAL_DEFAULT:J = 0xea60L

.field static final BLOCK_LIST_KEY:Ljava/lang/String; = "blocklist"

.field static final BLOCK_LIST_V1:Ljava/lang/String; = "v1"

.field static final BLOCK_LIST_V3:Ljava/lang/String; = "v3"

.field static final CONTENT_TYPE:Ljava/lang/String; = "application/octet-stream;tt-data=b"

.field private static final DENSITY_XHIGH:I = 0x140

.field static final EVENT_TIMELY:Ljava/lang/String; = "real_time_events"

.field public static final EVENT_V1_CATEGORY:Ljava/lang/String; = "event_v1"

.field private static final FORBID_REPORT_PHONE_DETAIL_INFO:Ljava/lang/String; = "forbid_report_phone_detail_info"

.field public static final GCM_PUSH:I = 0x5

.field public static final GETUI_PUSH:I = 0x4

.field private static final GLOBAL_EVENT_INDEX_INTERVAL:I = 0x3e8

.field public static final HW_PUSH:I = 0x7

.field private static final INTERVAL_LOG_SETTING_DEFAULT:J = 0x5460L

.field public static final IXINTUI_PUSH:I = 0x3

.field public static final KEY_AB_SDK_VERSION:Ljava/lang/String; = "ab_sdk_version"

.field static final KEY_ACCESS:Ljava/lang/String; = "access"

.field public static final KEY_ACTIVITES:Ljava/lang/String; = "activites"

.field public static final KEY_AID:Ljava/lang/String; = "aid"

.field private static final KEY_ALLOW_KEEP_ALIVE:Ljava/lang/String; = "allow_keep_alive"

.field private static final KEY_ALLOW_OLD_IMAGE_SAMPLE:Ljava/lang/String; = "allow_old_image_sample"

.field private static final KEY_ALLOW_PUSH_LIST:Ljava/lang/String; = "allow_push_list"

.field static final KEY_APPKEY:Ljava/lang/String; = "appkey"

.field private static final KEY_APP_LOG_CONFIG_LAST_CONFIG_TIME:Ljava/lang/String; = "app_log_last_config_time"

.field private static final KEY_APP_LOG_CONFIG_LAST_CONFIG_VERSION:Ljava/lang/String; = "app_log_last_config_version"

.field static final KEY_APP_TRACK:Ljava/lang/String; = "app_track"

.field static final KEY_APP_VERSION:Ljava/lang/String; = "app_version"

.field static final KEY_APP_VERSION_MINOR:Ljava/lang/String; = "app_version_minor"

.field static final KEY_BATCH_EVENT_INTERVAL:Ljava/lang/String; = "batch_event_interval"

.field static final KEY_BG_SESSION:Ljava/lang/String; = "bg_session"

.field static final KEY_CARRIER:Ljava/lang/String; = "carrier"

.field public static final KEY_CATEGORY:Ljava/lang/String; = "category"

.field static final KEY_CHANNEL:Ljava/lang/String; = "channel"

.field public static final KEY_CLIENTUDID:Ljava/lang/String; = "clientudid"

.field static final KEY_CNT_FAILURE:Ljava/lang/String; = "cnt_failure"

.field static final KEY_CNT_SUCCESS:Ljava/lang/String; = "cnt_success"

.field static final KEY_CPU_ABI:Ljava/lang/String; = "cpu_abi"

.field static final KEY_CRASH_SESSION_ID:Ljava/lang/String; = "session_id"

.field static final KEY_CUSTOM:Ljava/lang/String; = "custom"

.field static final KEY_DATA:Ljava/lang/String; = "data"

.field public static final KEY_DATETIME:Ljava/lang/String; = "datetime"

.field static final KEY_DENSITY_DPI:Ljava/lang/String; = "density_dpi"

.field static final KEY_DEVICE_BRAND:Ljava/lang/String; = "device_brand"

.field public static final KEY_DEVICE_ID:Ljava/lang/String; = "device_id"

.field static final KEY_DEVICE_MANUFACTURER:Ljava/lang/String; = "device_manufacturer"

.field static final KEY_DEVICE_MODEL:Ljava/lang/String; = "device_model"

.field private static final KEY_DEVICE_REGISTER_THROTTLE:Ljava/lang/String; = "device_register_throttle"

.field static final KEY_DISPLAY_DENSITY:Ljava/lang/String; = "display_density"

.field static final KEY_DISPLAY_NAME:Ljava/lang/String; = "display_name"

.field private static final KEY_DNS_REPORT_TIME:Ljava/lang/String; = "dns_report_time"

.field public static final KEY_DURATION:Ljava/lang/String; = "duration"

.field private static final KEY_ENABLE_EVENT_FILTER:Ljava/lang/String; = "event_filter"

.field public static final KEY_ENCRYPT_RESP_IV:Ljava/lang/String; = "iv"

.field public static final KEY_ENCRYPT_RESP_KEY:Ljava/lang/String; = "key"

.field static final KEY_EVENT:Ljava/lang/String; = "event"

.field public static final KEY_EVENT_INDEX:Ljava/lang/String; = "tea_event_index"

.field public static final KEY_EVENT_UID_ENABLE:Ljava/lang/String; = "uid_enable"

.field static final KEY_EVENT_V3:Ljava/lang/String; = "event_v3"

.field public static final KEY_EXT_JSON:Ljava/lang/String; = "ext_json"

.field public static final KEY_EXT_VALUE:Ljava/lang/String; = "ext_value"

.field static final KEY_FROM_SESSION:Ljava/lang/String; = "from_session"

.field static final KEY_GEN_TIME:Ljava/lang/String; = "_gen_time"

.field private static final KEY_GLOBAL_EVENT_INDEX_MATRIX:Ljava/lang/String; = "key_global_event_index_matrix"

.field private static final KEY_HARMONY_OS_API:Ljava/lang/String; = "harmony_os_api"

.field private static final KEY_HARMONY_OS_VERSION:Ljava/lang/String; = "harmony_os_version"

.field private static final KEY_HARMONY_RELEASE_TYPE:Ljava/lang/String; = "harmony_release_type"

.field static final KEY_HEADER:Ljava/lang/String; = "header"

.field private static final KEY_HP_STAT_SAMPLE:Ljava/lang/String; = "hp_stat_sampling_ratio"

.field private static final KEY_HTTP_MONITOR_PORT:Ljava/lang/String; = "http_monitor_port"

.field private static final KEY_IMAGE_ERROR_CODES:Ljava/lang/String; = "image_error_codes"

.field private static final KEY_IMAGE_ERROR_REPORT:Ljava/lang/String; = "image_error_report"

.field private static final KEY_IMAGE_SAMPLE:Ljava/lang/String; = "image_sampling_ratio"

.field public static final KEY_INSTALL_ID:Ljava/lang/String; = "install_id"

.field static final KEY_IS_BACKGROUND:Ljava/lang/String; = "is_background"

.field private static final KEY_IS_RETRY_INTERVAL:J = 0x927c0L

.field static final KEY_ITEM_IMPRESSION:Ljava/lang/String; = "item_impression"

.field public static final KEY_LABEL:Ljava/lang/String; = "label"

.field static final KEY_LANGUAGE:Ljava/lang/String; = "language"

.field private static final KEY_LAST_ANR_TAG:Ljava/lang/String; = "last_anr_tag"

.field static final KEY_LATEST_FORGROUND_SESSION_TIME:Ljava/lang/String; = "latest_forground_session_time"

.field static final KEY_LAUNCH:Ljava/lang/String; = "launch"

.field public static final KEY_LAUNCH_FROM:Ljava/lang/String; = "launch_from"

.field static final KEY_LOCAL_TIME:Ljava/lang/String; = "local_time"

.field public static final KEY_LOCAL_TIME_MS:Ljava/lang/String; = "local_time_ms"

.field static final KEY_LOG_DATA:Ljava/lang/String; = "log_data"

.field private static final KEY_LOG_SETTING_INTERVAL:Ljava/lang/String; = "fetch_interval"

.field static final KEY_MAGIC_TAG:Ljava/lang/String; = "magic_tag"

.field static final KEY_MANIFEST_VERSION_CODE:Ljava/lang/String; = "manifest_version_code"

.field static final KEY_MCC_MNC:Ljava/lang/String; = "mcc_mnc"

.field static final KEY_MESSAGE:Ljava/lang/String; = "message"

.field static final KEY_MONITOR_SWITCH:Ljava/lang/String; = "monitor_switch"

.field static final KEY_NETWORKTYPE:Ljava/lang/String; = "networktype"

.field public static final KEY_NOT_REQUEST_SENDER:Ljava/lang/String; = "not_request_sender"

.field public static final KEY_OPENUDID:Ljava/lang/String; = "openudid"

.field static final KEY_OS:Ljava/lang/String; = "os"

.field static final KEY_OS_API:Ljava/lang/String; = "os_api"

.field static final KEY_OS_VERSION:Ljava/lang/String; = "os_version"

.field static final KEY_PACKAGE:Ljava/lang/String; = "package"

.field private static final KEY_PLATFORM:Ljava/lang/String; = "platform"

.field static final KEY_PUSH_SDK:Ljava/lang/String; = "push_sdk"

.field static final KEY_RELEASE_BUILD:Ljava/lang/String; = "release_build"

.field static final KEY_RESOLUTION:Ljava/lang/String; = "resolution"

.field static final KEY_ROM:Ljava/lang/String; = "rom"

.field static final KEY_ROM_VERSION:Ljava/lang/String; = "rom_version"

.field static final KEY_SAMPLES:Ljava/lang/String; = "samples"

.field static final KEY_SDK_VERSION:Ljava/lang/String; = "sdk_version"

.field private static final KEY_SEND_ANR_LOG:Ljava/lang/String; = "send_anr_log"

.field private static final KEY_SEND_LAUNCH_TIMELY:Ljava/lang/String; = "send_launch_timely"

.field private static final KEY_SEND_POLICY:Ljava/lang/String; = "send_policy"

.field static final KEY_SERVER_TIME:Ljava/lang/String; = "server_time"

.field public static final KEY_SESSION_ID:Ljava/lang/String; = "session_id"

.field private static final KEY_SESSION_INTERVAL:Ljava/lang/String; = "session_interval"

.field static final KEY_SESSION_TYPE:Ljava/lang/String; = "session_type"

.field static final KEY_SIG_HASH:Ljava/lang/String; = "sig_hash"

.field public static final KEY_TAG:Ljava/lang/String; = "tag"

.field static final KEY_TERMINATE:Ljava/lang/String; = "terminate"

.field static final KEY_TIME:Ljava/lang/String; = "time"

.field static final KEY_TIMESTAMP:Ljava/lang/String; = "timestamp"

.field static final KEY_TIMEZONE:Ljava/lang/String; = "timezone"

.field static final KEY_TIME_SYNC:Ljava/lang/String; = "time_sync"

.field static final KEY_TO_SESSION:Ljava/lang/String; = "to_session"

.field static final KEY_UPDATE_VERSION_CODE:Ljava/lang/String; = "update_version_code"

.field static final KEY_URL:Ljava/lang/String; = "url"

.field public static final KEY_USER_ID:Ljava/lang/String; = "user_id"

.field public static final KEY_USER_IS_AUTH:Ljava/lang/String; = "user_is_auth"

.field public static final KEY_USER_IS_LOGIN:Ljava/lang/String; = "user_is_login"

.field public static final KEY_USER_TYPE:Ljava/lang/String; = "user_type"

.field public static final KEY_USER_UNIQUE_ID:Ljava/lang/String; = "user_unique_id"

.field public static final KEY_VALUE:Ljava/lang/String; = "value"

.field static final KEY_VERSION_CODE:Ljava/lang/String; = "version_code"

.field static final LIMIT_EVENT_SIZE:I = 0xc350

.field static final LIMIT_LOG_SIZE:I = 0xe7ef0

.field private static final LOG_EXPIRE_TIME:J = 0x19bfcc00L

.field private static final LOG_MAX_RETRY:I = 0xa

.field static final MAGIC_TAG:Ljava/lang/String; = "ss_app_log"

.field private static final MAX_BATCH_EVENT_INTERVAL:J = 0x493e0L

.field private static final MAX_QUEUE_SIZE:I = 0x7d0

.field public static final MAX_UDID_LENGTH:I = 0xa0

.field private static final MIN_BATCH_EVENT_INTERVAL:J = 0x2710L

.field public static final MIN_UDID_LENGTH:I = 0xd

.field public static final MI_PUSH:I = 0x1

.field public static final MYSELF_PUSH:I = 0x2

.field public static final MZ_PUSH:I = 0x8

.field public static final NOT_ALLOW_PUSH_SERVICE:I = 0x0

.field public static final SC_BIND_EXCEPTION:I = 0x7

.field public static final SC_CLIENT_PROTOCOL_EXCEPTION:I = 0x13

.field public static final SC_CONNECT_EXCEPTION:I = 0x8

.field public static final SC_CONNECT_TIMEOUT:I = 0x2

.field public static final SC_EACCES:I = 0x24

.field public static final SC_EADDRINUSE:I = 0x11

.field public static final SC_EADDRNOTAVAIL:I = 0x10

.field public static final SC_ECONNREFUSED:I = 0xd

.field public static final SC_ECONNRESET:I = 0xc

.field public static final SC_EDQUOT:I = 0x22

.field public static final SC_EHOSTUNREACH:I = 0xe

.field public static final SC_EIO:I = 0x25

.field public static final SC_ENETUNREACH:I = 0xf

.field public static final SC_ENOENT:I = 0x21

.field public static final SC_EROFS:I = 0x23

.field public static final SC_FILE_TOO_LARGE:I = 0x14

.field public static final SC_IO_EXCEPTION:I = 0x4

.field public static final SC_JSON_EXCEPTION:I = 0x26

.field public static final SC_NO_HTTP_RESPONSE:I = 0x12

.field public static final SC_NO_REOUTE_TO_HOST:I = 0x9

.field public static final SC_NO_SPACE:I = 0x20

.field public static final SC_PORT_UNREACHABLE:I = 0xa

.field public static final SC_RESET_BY_PEER:I = 0x6

.field public static final SC_SECURITY_EXCEPTION:I = 0x27

.field public static final SC_SOCKET_EXCEPTION:I = 0x5

.field public static final SC_SOCKET_TIMEOUT:I = 0x3

.field public static final SC_TOO_MANY_REDIRECT:I = 0x15

.field public static final SC_UNKNOWN:I = 0x1

.field public static final SC_UNKNOWN_CLIENT_ERROR:I = 0x1f

.field public static final SC_UNKNOWN_HOST:I = 0xb

.field private static final SDK_VERSION:Ljava/lang/String; = "2.15.0"

.field private static final SP_KEY_STATS_VALUE:Ljava/lang/String; = "stats_value"

.field static final STATUS_OK:Ljava/lang/String; = "success"

.field private static final STOP_EVENT_SEND_TIMELY_INTERVAL:J = 0xdbba0L

.field public static final THREAD_NAME_ACTIONREAPER:Ljava/lang/String; = "ActionReaper"

.field private static volatile mCollectFreeSpace:Z = false

.field private static volatile mFreeSpaceCollector:Lcom/ss/android/common/applog/AppLog$FreeSpaceCollector; = null

.field private static mHasHandledCache:Z = false

.field private static volatile mLastGetAppConfigTime:J = 0x0L

.field public static mLaunchFrom:I = 0x0

.field private static volatile sAbSDKVersion:Ljava/lang/String; = null

.field private static volatile sAbortPackMiscIfException:Z = false

.field private static sActiveOnce:Z = false

.field private static volatile sAdjustTerminate:Z = false

.field private static sAliyunPushInclude:Z = true

.field private static sAnonymous:Z = false

.field private static sAppContext:Lcom/ss/android/common/a; = null

.field static sAppCount:I = 0x0

.field private static sBatchEventInterval:J = 0x0L

.field private static volatile sChildMode:Z = false

.field private static volatile sConfigStartTime:J = 0x0L

.field private static sConfigUpdateListener:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final sCustomBundle:Landroid/os/Bundle;

.field static sCustomInfo:Lcom/ss/android/common/applog/AppLog$ICustomInfo; = null

.field static final sDateFormat:Ljava/text/SimpleDateFormat;

.field private static volatile sEnableEventInTouristMode:Z = true

.field private static volatile sEnableEventUserId:Z = false

.field private static volatile sEventFilter:Lcom/ss/android/common/applog/filter/a; = null

.field private static volatile sEventFilterEnable:I = 0x0

.field private static volatile sEventFilterFromClient:Lcom/ss/android/common/applog/filter/a; = null

.field private static volatile sExtendCursorWindowIfOverflow:Z = false

.field private static sFetchActiveTime:J = 0x0L

.field private static sGlobalEventCallback:Lcom/ss/android/common/applog/GlobalEventCallback; = null

.field private static volatile sHasLoadDid:Z = false

.field private static sHasManualInvokeActiveUser:Z = false

.field private static volatile sHeaderCopy:Lorg/json/JSONObject; = null

.field private static sHwPushInclude:Z = true

.field private static volatile sIAbSdkVersion:Lcom/ss/android/common/applog/AppLog$IAbSdkVersion; = null

.field private static volatile sIHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b; = null

.field private static volatile sIgnoreMigration:Z = false

.field private static volatile sInitGuard:Z = false

.field private static sInitWithActivity:Z = false

.field private static volatile sInstance:Lcom/ss/android/common/applog/AppLog; = null

.field static volatile sInterceptAppLog:Z = false

.field private static volatile sInterceptLogSetting:Z = false

.field private static final sIsConfigThread:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sIsNotRequestSender:Z = false

.field private static volatile sIsTouristMode:Z = false

.field static sLastCreateActivityName:Ljava/lang/String; = null

.field static sLastCreateActivityNameAndTime:Ljava/lang/String; = null

.field static sLastResumeActivityName:Ljava/lang/String; = null

.field static sLastResumeActivityNameAndTime:Ljava/lang/String; = null

.field private static final sLock:Ljava/lang/Object;

.field private static final sLogConfigLock:Ljava/lang/Object;

.field static volatile sLogDbSizeLimit:J = 0x0L

.field static sLogEncryptCfg:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig; = null

.field static volatile sLogExpireTime:J = 0x19bfcc00L

.field private static final sLogHttpHeader:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile sLogRetryMaxCount:I = 0xa

.field private static sMiPushInclude:Z = true

.field private static sMyPushInclude:Z = true

.field private static sMzPushInclude:Z = true

.field private static volatile sPendingActiveUser:Z = false

.field private static sRetryCount:I = -0x1

.field static sRomInfo:Ljava/lang/String; = null

.field static final sSessionHookList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/AppLog$ILogSessionHook;",
            ">;"
        }
    .end annotation
.end field

.field static sSessionKey:Ljava/lang/String; = null

.field static volatile sStopped:Z = false

.field static sUserId:Ljava/util/concurrent/atomic/AtomicLong; = null

.field static volatile sUserIdFromResp:J = 0x0L

.field static volatile sUserIsAuthFromResp:I = 0x0

.field static volatile sUserIsLoginFromResp:I = 0x0

.field static volatile sUserTypeFromResp:I = 0x0

.field private static sUserUniqueId:Ljava/lang/String; = null

.field private static sWaitDid:J = -0x1L

.field private static urlConfig:Lcom/ss/android/common/applog/UrlConfig;


# instance fields
.field mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

.field private mActivityTime:J

.field private volatile mAllowOldImageSample:Z

.field private mAllowPushListJsonStr:Ljava/lang/String;

.field private final mAllowPushSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mBatchEventInterval:J

.field private final mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mForbidReportPhoneDetailInfo:Z

.field private final mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

.field private final mGlobalEventIndexMatrixV1:Ljava/util/concurrent/atomic/AtomicLong;

.field private mGlobalEventIndexSavePoint:J

.field private mHasSetup:Z

.field private mHasTryResendConfig:Z

.field private mHasUpdateConfig:Z

.field private final mHeader:Lorg/json/JSONObject;

.field private mHeartbeatTime:J

.field private mHttpMonitorPort:I

.field private mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field volatile mInitOk:Z

.field private mLastConfigVersion:I

.field private volatile mLoadingOnlineConfig:Z

.field final mLogQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/LogQueueItem;",
            ">;"
        }
    .end annotation
.end field

.field volatile mLogReaper:Lcom/ss/android/common/applog/LogReaper;

.field private volatile mLogSettingInterval:J

.field private final mNetWorkMonitor:Lcom/bytedance/common/utility/a;

.field final mQueue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/AppLog$ActionQueueItem;",
            ">;"
        }
    .end annotation
.end field

.field private mRandom:Ljava/util/Random;

.field private mSamples:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ss/android/common/applog/AppLog$ImageSample;",
            ">;"
        }
    .end annotation
.end field

.field private mSendLaunchTimely:I

.field private mSession:Lcom/ss/android/common/applog/LogSession;

.field private mSessionInterval:J

.field private mSetupOk:Z

.field private volatile mStartWaitSendTimely:J

.field private final mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mTimeSync:Lorg/json/JSONObject;

.field private volatile mTryUpdateConfigTime:J

.field private volatile mUpdateConfigTime:J

.field private mVersionCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const-string v0, "appkey"

    const-string v1, "openudid"

    const-string/jumbo v2, "sdk_version"

    const-string v3, "package"

    const-string v4, "channel"

    const-string v5, "display_name"

    const-string v6, "app_version"

    const-string/jumbo v7, "version_code"

    const-string/jumbo v8, "timezone"

    const-string v9, "access"

    const-string v10, "os"

    const-string v11, "os_version"

    const-string v12, "os_api"

    const-string v13, "device_model"

    const-string v14, "device_brand"

    const-string v15, "device_manufacturer"

    const-string v16, "language"

    const-string/jumbo v17, "resolution"

    const-string v18, "display_density"

    const-string v19, "density_dpi"

    const-string v20, "carrier"

    const-string v21, "mcc_mnc"

    const-string v22, "clientudid"

    const-string v23, "install_id"

    const-string v24, "device_id"

    const-string/jumbo v25, "sig_hash"

    const-string v26, "aid"

    const-string v27, "push_sdk"

    const-string/jumbo v28, "rom"

    const-string v29, "release_build"

    const-string/jumbo v30, "update_version_code"

    const-string v31, "manifest_version_code"

    const-string v32, "app_version_minor"

    const-string v33, "cpu_abi"

    const-string v34, "app_track"

    const-string v35, "not_request_sender"

    const-string/jumbo v36, "rom_version"

    const-string v37, "region"

    const-string/jumbo v38, "tz_name"

    const-string/jumbo v39, "tz_offset"

    const-string/jumbo v40, "sim_region"

    const-string v41, "custom"

    const-string v42, "google_aid"

    const-string v43, "app_language"

    const-string v44, "app_region"

    const-string v45, "ab_sdk_version"

    const-string/jumbo v46, "user_unique_id"

    const-string v47, "platform"

    const-string v48, "harmony_os_api"

    const-string v49, "harmony_os_version"

    const-string v50, "harmony_release_type"

    const-string v51, "cdid"

    filled-new-array/range {v0 .. v51}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->BASE_HEADER_KEYS:[Ljava/lang/String;

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sDateFormat:Ljava/text/SimpleDateFormat;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v1, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/ss/android/common/applog/AppLog;->sUserIdFromResp:J

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserTypeFromResp:I

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserIsLoginFromResp:I

    sput v0, Lcom/ss/android/common/applog/AppLog;->sUserIsAuthFromResp:I

    const-string v3, ""

    sput-object v3, Lcom/ss/android/common/applog/AppLog;->sSessionKey:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v3, Lcom/ss/android/common/applog/AppLog;->sSessionHookList:Ljava/util/List;

    const/4 v3, 0x0

    sput-object v3, Lcom/ss/android/common/applog/AppLog;->sRomInfo:Ljava/lang/String;

    sput-object v3, Lcom/ss/android/common/applog/AppLog;->sHeaderCopy:Lorg/json/JSONObject;

    sput v0, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitWithActivity:Z

    sput v0, Lcom/ss/android/common/applog/AppLog;->sAppCount:I

    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v4, Lcom/ss/android/common/applog/AppLog;->sLogHttpHeader:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    sput-object v4, Lcom/ss/android/common/applog/AppLog;->sCustomBundle:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    sput-object v4, Lcom/ss/android/common/applog/AppLog;->sLogConfigLock:Ljava/lang/Object;

    new-instance v4, Ljava/lang/ThreadLocal;

    invoke-direct {v4}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v4, Lcom/ss/android/common/applog/AppLog;->sIsConfigThread:Ljava/lang/ThreadLocal;

    sput-object v3, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sHasLoadDid:Z

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sPendingActiveUser:Z

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sIsNotRequestSender:Z

    sput-wide v1, Lcom/ss/android/common/applog/AppLog;->sFetchActiveTime:J

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInterceptLogSetting:Z

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInterceptAppLog:Z

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sEnableEventUserId:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mForbidReportPhoneDetailInfo:Z

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mHasUpdateConfig:Z

    const/4 v1, 0x1

    iput v1, p0, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mSetupOk:Z

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mHasSetup:Z

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mHasTryResendConfig:Z

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iput-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    const-string v5, ""

    iput-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushListJsonStr:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v5, 0x7530

    iput-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    const-wide/32 v5, 0xea60

    iput-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    const-wide/32 v5, 0x1499700

    iput-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    iput v1, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    iput v0, p0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mTimeSync:Lorg/json/JSONObject;

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mRandom:Ljava/util/Random;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mHeartbeatTime:J

    iput-wide v3, p0, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    iput-wide v3, p0, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    iput-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mLoadingOnlineConfig:Z

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrixV1:Ljava/util/concurrent/atomic/AtomicLong;

    const-string v0, "2.15.0"

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setSDKVersion(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setContext(Landroid/content/Context;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->initDataFromSp(Landroid/content/Context;)V

    iput-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionReaper;

    invoke-direct {p1, p0}, Lcom/ss/android/common/applog/AppLog$ActionReaper;-><init>(Lcom/ss/android/common/applog/AppLog;)V

    invoke-virtual {p1}, Lcom/ss/android/common/applog/AppLog$ActionReaper;->start()V

    new-instance p1, Lcom/bytedance/common/utility/a;

    invoke-direct {p1, v0}, Lcom/bytedance/common/utility/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mNetWorkMonitor:Lcom/bytedance/common/utility/a;

    return-void
.end method

.method static ACTIVE_USER_URL()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mAppActiveUrl:[Ljava/lang/String;

    return-object v0
.end method

.method static APPLOG_CONFIG_URL()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsUrl:Ljava/lang/String;

    return-object v0
.end method

.method static APPLOG_CONFIG_URL_FALLBACK()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mApplogSettingsFallbackUrl:Ljava/lang/String;

    return-object v0
.end method

.method static APPLOG_TIMELY_URL()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mApplogTimelyUrl:[Ljava/lang/String;

    return-object v0
.end method

.method static APPLOG_URL()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mApplogURL:[Ljava/lang/String;

    return-object v0
.end method

.method static USER_PROFILE_URL()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v0, v0, Lcom/ss/android/common/applog/UrlConfig;->mUserProfileUrl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$000(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->sendTimelyEvent(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/ss/android/common/applog/AppLog;)Z
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->setupLogReaper()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/ss/android/common/applog/AppLog;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->ensureHeaderCopy()V

    return-void
.end method

.method static synthetic access$300(Lcom/ss/android/common/applog/AppLog;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/ss/android/common/applog/AppLog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/common/applog/AppLog;->mHasUpdateConfig:Z

    return p0
.end method

.method static synthetic access$402(Lcom/ss/android/common/applog/AppLog;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/AppLog;->mHasUpdateConfig:Z

    return p1
.end method

.method static synthetic access$500(Lcom/ss/android/common/applog/AppLog;ZZZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZZ)V

    return-void
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sHasLoadDid:Z

    return p0
.end method

.method static synthetic access$700()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sPendingActiveUser:Z

    return v0
.end method

.method static synthetic access$800(Lcom/ss/android/common/applog/AppLog;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$900(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->activeUserInvokeInternal(Landroid/content/Context;)V

    return-void
.end method

.method public static activeUser(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sHasManualInvokeActiveUser:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->activeUserInvokeInternal(Landroid/content/Context;)V

    return-void
.end method

.method private static activeUserInvokeInternal(Landroid/content/Context;)V
    .locals 7

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sHasLoadDid:Z

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/AppLog;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sHasLoadDid:Z

    if-nez v1, :cond_0

    const/4 p0, 0x1

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sPendingActiveUser:Z

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/common/applog/AppLog;->sPendingActiveUser:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ss/android/common/applog/AppLog;->sFetchActiveTime:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xdbba0

    cmp-long v6, v2, v4

    if-ltz v6, :cond_3

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    sput-wide v0, Lcom/ss/android/common/applog/AppLog;->sFetchActiveTime:J

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->ACTIVE_USER_URL()[Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    sget-boolean v2, Lcom/ss/android/common/applog/AppLog;->sActiveOnce:Z

    invoke-static {p0, v0, v1, v2}, Lcom/ss/android/common/active/a;->requestActive(Landroid/content/Context;[Ljava/lang/String;ZZ)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static addAppCount()V
    .locals 1

    sget v0, Lcom/ss/android/common/applog/AppLog;->sAppCount:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/ss/android/common/applog/AppLog;->sAppCount:I

    return-void
.end method

.method public static addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/NetUtil;->addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addLogHttpHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/ss/android/common/applog/AppLog;->sLogHttpHeader:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLogHttpHeader:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static addSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sSessionHookList:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static appendCommonParams(Ljava/lang/StringBuilder;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParams(Ljava/lang/StringBuilder;Z)V

    return-void
.end method

.method private static appendParamsToEvent(Lorg/json/JSONObject;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "ab_sdk_version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sAbSDKVersion:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sAbSDKVersion:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static checkHttpRequestException(Ljava/lang/Throwable;[Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/NetUtil;->checkHttpRequestException(Ljava/lang/Throwable;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static checkValidInterval(J)Z
    .locals 3

    const-wide/16 v0, 0x2710

    cmp-long v2, p0, v0

    if-ltz v2, :cond_0

    const-wide/32 v0, 0x493e0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static clearOrResetWhenSwitchChildMode(ZLcom/ss/android/common/applog/AppLog$ActionQueueType;JLcom/ss/android/deviceregister/n;)V
    .locals 3

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v2, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    invoke-direct {v2, p1}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    if-eqz p0, :cond_0

    const-wide/16 p0, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    iput-wide p0, v2, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    new-instance p0, Landroid/util/Pair;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {p0, p4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p0, v2, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    iput-object v1, v2, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, v2}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "clearOrResetWhenSwitchChildMode"

    invoke-static {p1, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public static clearValue(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->clearValue(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static clearWhenSwitchChildMode(Z)V
    .locals 4

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CLEAR_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lcom/ss/android/common/applog/AppLog;->clearOrResetWhenSwitchChildMode(ZLcom/ss/android/common/applog/AppLog$ActionQueueType;JLcom/ss/android/deviceregister/n;)V

    return-void
.end method

.method private doClearWhenSwitchChildMode(Z)V
    .locals 2

    invoke-static {p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->clearWhenSwitchChildMode(Z)Z

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "openudid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "google_aid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "install_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lcom/ss/android/common/applog/AppLog;->updateHeader(Landroid/content/Context;Z)V

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ss/android/common/applog/DBHelper;->clearAllEvents()V

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz p1, :cond_1

    iget-boolean p1, p1, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLog;->tryExtendSession(JZ)V

    return-void
.end method

.method private doGetLastActivteTime()J
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    return-wide v0
.end method

.method private doResetWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->ACTIVE_USER_URL()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/ss/android/common/active/a;->requestActive(Landroid/content/Context;[Ljava/lang/String;ZZ)V

    invoke-static {p1, p2, p3, p4}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->resetDidWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V

    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-direct {p0, p2, p1}, Lcom/ss/android/common/applog/AppLog;->updateHeader(Landroid/content/Context;Z)V

    return-void
.end method

.method private declared-synchronized ensureHeaderCopy()V
    .locals 3

    monitor-enter p0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v2, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sHeaderCopy:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method static fillKeyIvForEncryptResp(Lorg/json/JSONObject;Z)[Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    sget-boolean p1, Lcom/ss/android/common/applog/AppLog;->sEnableEventUserId:Z

    if-eqz p1, :cond_1

    const-string/jumbo p1, "uid_enable"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    sget p1, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    if-lez p1, :cond_1

    const-string p1, "event_filter"

    sget v3, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    invoke-virtual {p0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogEncryptSwitch()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/ss/android/deviceregister/core/cache/internal/c;->genRandomKeyAndIv()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/deviceregister/core/cache/internal/c;->isValidKeyIv([Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "key"

    aget-object v2, v1, v2

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "iv"

    aget-object v0, v1, v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "fillKeyIvForEncryptResp"

    invoke-static {p1, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    return-object v1
.end method

.method public static flush()V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->FLUSH_EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_0
    return-void
.end method

.method private forceFlushEvent()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    invoke-direct {v0}, Lcom/ss/android/common/applog/LogQueueSwitchSession;-><init>()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iput-object v1, v0, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ss/android/common/applog/LogQueueSwitchSession;->isFlush:Z

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V

    :cond_0
    return-void
.end method

.method static formatDate(J)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sDateFormat:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static genEventIndex()J
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    return-wide v0
.end method

.method public static genSession()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAbSDKVersion()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sIAbSdkVersion:Lcom/ss/android/common/applog/AppLog$IAbSdkVersion;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/ss/android/common/applog/AppLog$IAbSdkVersion;->getAbSdkVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sAbSDKVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static getAbortPackMiscIfException()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sAbortPackMiscIfException:Z

    return v0
.end method

.method static getAdjustTerminate()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sAdjustTerminate:Z

    return v0
.end method

.method public static getAllowPushListJsonStr()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushListJsonStr:Ljava/lang/String;

    return-object v0
.end method

.method public static getAllowPushService(I)I
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit v1

    return v2

    :cond_1
    monitor-exit v1

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getAppId()I
    .locals 1

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getAppId()I

    move-result v0

    return v0
.end method

.method public static getAppVersionMinor()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getAppVersionMinor()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getClientId()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getCurrentSessionId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-object v0, v0, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getCustomVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getCustomVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDebugNetError()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static getEnableEventUserId()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sEnableEventUserId:Z

    return v0
.end method

.method static getEventV3Switch()Z
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLogEncryptCfg:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;->getEventV3Switch()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static getExtendCursorWindowIfOverflow()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sExtendCursorWindowIfOverflow:Z

    return v0
.end method

.method public static getHeaderCopy()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sHeaderCopy:Lorg/json/JSONObject;

    return-object v0
.end method

.method public static getHttpMonitorPort()I
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static getIHeaderCustomTimelyCallback()Lcom/service/middleware/applog/b;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sIHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

    return-object v0
.end method

.method public static getInstallId()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getInstallId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/AppLog;
    .locals 3

    const-string v0, " AppLog = "

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v2, :cond_0

    monitor-exit v1

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v2, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-nez v2, :cond_1

    new-instance v2, Lcom/ss/android/common/applog/AppLog;

    invoke-direct {v2, p0}, Lcom/ss/android/common/applog/AppLog;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " pid = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getLastActiveTime()J
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/ss/android/common/applog/AppLog;->doGetLastActivteTime()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static getLogEncryptSwitch()Z
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLogEncryptCfg:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;->getEncryptSwitch()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static getLogHttpHeader()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLogHttpHeader:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static getLogRecoverySwitch()Z
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLogEncryptCfg:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;->getRecoverySwitch()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static getRetryCount()I
    .locals 1

    sget v0, Lcom/ss/android/common/applog/AppLog;->sRetryCount:I

    return v0
.end method

.method public static getRomInfo()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sRomInfo:Ljava/lang/String;

    return-object v0
.end method

.method public static getSSIDs(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-nez v1, :cond_0

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getSSIDs(Ljava/util/Map;)V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string/jumbo v1, "user_id"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getServerDeviceId()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getSessionKey()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sSessionKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getSigHash(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getSigHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getUserAgent()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/e;->getUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserId()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserUniqueId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserUniqueId:Ljava/lang/String;

    return-object v0
.end method

.method public static getVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_1
    :goto_1
    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    return-object v0
.end method

.method public static getWaitDid()J
    .locals 2

    sget-wide v0, Lcom/ss/android/common/applog/AppLog;->sWaitDid:J

    return-wide v0
.end method

.method private handleConfigUpdate(Lorg/json/JSONObject;)V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;

    instance-of v1, v0, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;

    if-eqz v1, :cond_0

    :try_start_0
    check-cast v0, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;

    invoke-interface {v0, p1}, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;->handleConfigUpdate(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private handleEventTimely(Lcom/ss/android/common/applog/LogEvent;)Z
    .locals 13

    const-string v0, "_event_v3"

    const-string v1, "event_v3"

    const-string v2, "nt"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    if-eqz p1, :cond_4

    iget-boolean v6, p1, Lcom/ss/android/common/applog/LogEvent;->mHasTimelySend:Z

    if-nez v6, :cond_4

    iget-wide v6, p0, Lcom/ss/android/common/applog/AppLog;->mStartWaitSendTimely:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xdbba0

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v4, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v4

    if-lez v4, :cond_4

    iget-object v4, p1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v5, p1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    new-instance v4, Lorg/json/JSONObject;

    iget-object v5, p1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_4

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_1
    iget-wide v8, p1, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    const-wide/16 v10, 0x0

    cmp-long v12, v8, v10

    if-lez v12, :cond_2

    const-string/jumbo v8, "user_id"

    iget-wide v9, p1, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v8, "user_is_login"

    iget v9, p1, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v8, "user_type"

    iget v9, p1, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v8, "user_is_auth"

    iget v9, p1, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "event"

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "params"

    invoke-virtual {v7, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "session_id"

    iget-wide v8, p1, Lcom/ss/android/common/applog/LogEvent;->session_id:J

    invoke-virtual {v7, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "datetime"

    iget-wide v8, p1, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    invoke-static {v8, v9}, Lcom/ss/android/common/applog/AppLog;->formatDate(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mTimeSync:Lorg/json/JSONObject;

    if-eqz v0, :cond_3

    const-string/jumbo v1, "time_sync"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string v0, "magic_tag"

    const-string/jumbo v1, "ss_app_log"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/ApplogHeaderUtils;->updateEventTimelyHeader(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "header"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "_gen_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v5, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/ss/android/common/applog/AppLog$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/ss/android/common/applog/AppLog$1;-><init>(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;Lcom/ss/android/common/applog/LogEvent;)V

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$1;->start()V

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->real_event:Lcom/bytedance/applog/monitor/c$a;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v6

    :catchall_0
    :cond_4
    :goto_0
    return v3
.end method

.method public static init(Landroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;)V
    .locals 1

    if-eqz p2, :cond_2

    sput-object p2, Lcom/ss/android/common/applog/AppLog;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object p2, p2, Lcom/ss/android/common/applog/UrlConfig;->mDeviceRegisterUrl:[Ljava/lang/String;

    invoke-static {p2}, Lcom/ss/android/common/applog/AppLog;->setDeviceRegisterURL([Ljava/lang/String;)V

    const/4 p2, 0x1

    sput-boolean p2, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    sput-boolean p2, Lcom/ss/android/common/applog/AppLog;->sInitWithActivity:Z

    :cond_0
    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/AppLog;

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->mHasHandledCache:Z

    if-nez v0, :cond_1

    sput-boolean p2, Lcom/ss/android/common/applog/AppLog;->mHasHandledCache:Z

    invoke-static {}, Lcom/ss/android/common/applog/AppLogCache;->getCacheInstance()Lcom/ss/android/common/applog/AppLogCache;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/ss/android/common/applog/AppLogCache;->handleCacheEvent(Landroid/content/Context;)V

    :cond_1
    xor-int/lit8 p0, p1, 0x1

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sHasManualInvokeActiveUser:Z

    sput p2, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    sput-boolean p2, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    invoke-static {}, Lcom/ss/android/common/applog/ApplogServiceImpl;->handleCachedData()V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "urlConfig must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private initDataFromSp(Landroid/content/Context;)V
    .locals 2

    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->loadSSIDs()V

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->loadGlobalEventIndex()V

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "forbid_report_phone_detail_info"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-lez p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mForbidReportPhoneDetailInfo:Z

    return-void
.end method

.method private initHeader(Lorg/json/JSONObject;Landroid/content/Context;)Z
    .locals 2

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sMiPushInclude:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sMyPushInclude:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_1
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sHwPushInclude:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_2
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sMzPushInclude:Z

    if-eqz v1, :cond_3

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_3
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sAliyunPushInclude:Z

    if-eqz v1, :cond_4

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_4
    const-string v1, "push_sdk"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getUserUniqueId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string/jumbo v1, "user_unique_id"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->loadHarmonyInfo(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    invoke-static {p2, p1, v0}, Lcom/ss/android/deviceregister/base/e;->getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z

    move-result p1

    return p1
.end method

.method private static isApiSuccess(Lorg/json/JSONObject;)Z
    .locals 1

    const-string v0, "message"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "success"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isBadDeviceId(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isEnableEventInTouristMode()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sEnableEventInTouristMode:Z

    return v0
.end method

.method static isInForeground()Z
    .locals 4

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static isTouristMode()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sIsTouristMode:Z

    return v0
.end method

.method public static isValidUDID(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xd

    if-lt v1, v2, :cond_7

    const/16 v2, 0xa0

    if-le v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_2

    const/16 v4, 0x39

    if-le v3, v4, :cond_5

    :cond_2
    const/16 v4, 0x61

    if-lt v3, v4, :cond_3

    const/16 v4, 0x66

    if-le v3, v4, :cond_5

    :cond_3
    const/16 v4, 0x41

    if-lt v3, v4, :cond_4

    const/16 v4, 0x46

    if-le v3, v4, :cond_5

    :cond_4
    const/16 v4, 0x2d

    if-eq v3, v4, :cond_5

    return v0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_1
    return v0
.end method

.method private loadGlobalEventIndex()V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrixV1:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method private loadHarmonyInfo(Lorg/json/JSONObject;)V
    .locals 4

    const-string v0, "loadHarmonyInfo "

    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->isHarmonyUI()Z

    move-result v1

    :try_start_0
    const-string v2, "platform"

    if-eqz v1, :cond_0

    const-string v3, "Harmony"

    goto :goto_0

    :cond_0
    const-string v3, "Android"

    :goto_0
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    invoke-static {v0, v2}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    if-nez v1, :cond_1

    return-void

    :cond_1
    :try_start_1
    const-string v1, "harmony_os_api"

    const-string v2, "hw_sc.build.os.apiversion"

    invoke-static {v2}, Lcom/ss/android/deviceregister/utils/h;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "harmony_os_version"

    const-string v2, "hw_sc.build.platform.version"

    invoke-static {v2}, Lcom/ss/android/deviceregister/utils/h;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "harmony_release_type"

    const-string v2, "hw_sc.build.os.releasetype"

    invoke-static {v2}, Lcom/ss/android/deviceregister/utils/h;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-static {v0, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method private monitorActionQueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 2

    if-eqz p1, :cond_4

    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 p1, 0x2

    if-eq v0, p1, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    const/4 p1, 0x4

    if-eq v0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->terminate:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_3
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/LogEvent;

    if-eqz v0, :cond_4

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ss/android/common/applog/LogEvent;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private notifyConfigUpdate()V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;->onConfigUpdate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private notifyOnEvent(Lcom/ss/android/common/applog/LogEvent;)V
    .locals 10

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sGlobalEventCallback:Lcom/ss/android/common/applog/GlobalEventCallback;

    if-eqz v0, :cond_0

    iget-object v1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    iget-object v2, p1, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    iget-object v3, p1, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    iget-wide v4, p1, Lcom/ss/android/common/applog/LogEvent;->value:J

    iget-wide v6, p1, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    iget-boolean v8, p1, Lcom/ss/android/common/applog/LogEvent;->instant_only:Z

    iget-object v9, p1, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-interface/range {v0 .. v9}, Lcom/ss/android/common/applog/GlobalEventCallback;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private notifyRemoteConfigUpdate(Z)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;->onRemoteConfigUpdate(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private notifySessionStart(J)V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sSessionHookList:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    :cond_0
    monitor-enter v0

    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;

    invoke-interface {v2, p1, p2}, Lcom/ss/android/common/applog/AppLog$ILogSessionHook;->onLogSessionStart(J)V

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public static onActivityCreate(Landroid/content/Context;)V
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityName:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityNameAndTime:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static onActivityCreate(Ljava/lang/String;)V
    .locals 2

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityName:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sLastCreateActivityNameAndTime:Ljava/lang/String;

    return-void
.end method

.method public static onAppQuit()V
    .locals 2

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/ss/android/common/applog/AppLog;->sFetchActiveTime:J

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10

    const-string v1, "event_v1"

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    const-string v1, "event_v1"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 10

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 10

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 10

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 10

    move-object v1, p1

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    invoke-static/range {p9 .. p9}, Lcom/ss/android/common/applog/AppLog;->appendParamsToEvent(Lorg/json/JSONObject;)V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AppLogCache;->getCacheInstance()Lcom/ss/android/common/applog/AppLogCache;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLogCache;->cacheEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onEvent before init, event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    move-object v2, p2

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {p2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v3, v0, v2}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_block:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void
.end method

.method public static onImageFailure()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ss/android/common/applog/AppLog;->incImageFailureCount()V

    :cond_1
    return-void
.end method

.method public static onImageFailure(Ljava/lang/String;II)V
    .locals 11
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v1, :cond_1

    iget-boolean v0, v1, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    if-eqz v0, :cond_1

    const-string v2, "image"

    const-string v3, "fail"

    int-to-long v5, p1

    int-to-long v7, p2

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v4, p0

    invoke-virtual/range {v1 .. v10}, Lcom/ss/android/common/applog/AppLog;->onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method public static onImageSample(Ljava/lang/String;IJ)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/ss/android/common/applog/AppLog;->doOnImageSample(Ljava/lang/String;IJ)V

    :cond_1
    return-void
.end method

.method public static onImageSuccess()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ss/android/common/applog/AppLog;->incImageSuccessCount()V

    :cond_1
    return-void
.end method

.method public static onNetConfigUpdate(Lorg/json/JSONObject;Z)V
    .locals 0

    return-void
.end method

.method public static onPause(Landroid/content/Context;)V
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ss/android/common/applog/AppLog;->onPause(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public static onPause(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    invoke-direct {v0, p1, p2}, Lcom/ss/android/common/applog/AppLog$ActivityRecord;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/AppLog;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/AppLog;->onActivityPause(Lcom/ss/android/common/applog/AppLog$ActivityRecord;)V

    :cond_1
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->onPause()V

    return-void
.end method

.method public static onQuit()V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog;->stop()V

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static onResume(Landroid/content/Context;)V
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ss/android/common/applog/AppLog;->onResume(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sHasManualInvokeActiveUser:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->activeUserInvokeInternal(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method public static onResume(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sput-object p1, Lcom/ss/android/common/applog/AppLog;->sLastResumeActivityName:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sLastResumeActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sLastResumeActivityNameAndTime:Ljava/lang/String;

    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    invoke-direct {v0, p1, p2}, Lcom/ss/android/common/applog/AppLog$ActivityRecord;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/AppLog;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/AppLog;->onActivityResume(Lcom/ss/android/common/applog/AppLog$ActivityRecord;)V

    :cond_1
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->onResume()V

    return-void
.end method

.method private static optBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .locals 2

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    return v1

    :cond_1
    if-nez v0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return p2
.end method

.method public static packJsonObject(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->packString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static packString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-byte v2, p0, v1

    xor-int/lit8 v2, v2, -0x63

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static recordMiscLog(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3

    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p0, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    sget-boolean p0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-nez p0, :cond_3

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I

    move-result p0

    if-gtz p0, :cond_0

    goto :goto_1

    :cond_0
    sget-object p0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz p0, :cond_2

    :try_start_0
    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/EventVerify;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "log_type"

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v1

    const-string v2, "log_data"

    invoke-virtual {v1, v2, v0}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Lorg/json/JSONArray;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_MISC_LOG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v0, v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object p1, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->strArg:Ljava/lang/String;

    iput-object p2, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p1, Lcom/bytedance/applog/monitor/c$c;->f_not_init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :goto_0
    return-void

    :cond_3
    :goto_1
    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p1, Lcom/bytedance/applog/monitor/c$c;->f_block:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return-void
.end method

.method public static registerAbSdkVersionCallback(Lcom/ss/android/common/applog/AppLog$IAbSdkVersion;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sIAbSdkVersion:Lcom/ss/android/common/applog/AppLog$IAbSdkVersion;

    return-void
.end method

.method public static registerGlobalEventCallback(Lcom/ss/android/common/applog/GlobalEventCallback;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sGlobalEventCallback:Lcom/ss/android/common/applog/GlobalEventCallback;

    return-void
.end method

.method public static registerHeaderCustomCallback(Lcom/service/middleware/applog/b;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sIHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

    return-void
.end method

.method public static registerLogRequestCallback(Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/LogTrace;->registerLogRequestCallback(Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;)V

    return-void
.end method

.method public static removeSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sSessionHookList:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static reportNetError(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static resetDidWhenSwitchChildMode(Landroid/content/Context;ZJLcom/ss/android/deviceregister/n;)V
    .locals 0

    sget-object p0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->RESET_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-static {p1, p0, p2, p3, p4}, Lcom/ss/android/common/applog/AppLog;->clearOrResetWhenSwitchChildMode(ZLcom/ss/android/common/applog/AppLog$ActionQueueType;JLcom/ss/android/deviceregister/n;)V

    return-void
.end method

.method static resetEventIndex()V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrixV1:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_0
    return-void
.end method

.method private saveAppTrack(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static saveDnsReportTime(J)V
    .locals 4

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_DNS_REPORT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-wide p0, v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_0
    return-void
.end method

.method private sendTimelyEvent(Ljava/lang/String;)Z
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string/jumbo v2, "send realtime event: "

    const/4 v11, 0x0

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v12

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_TIMELY_URL()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_TIMELY_URL()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_TIMELY_URL()[Ljava/lang/String;

    move-result-object v13

    array-length v14, v13

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v14, :cond_5

    aget-object v2, v13, v15

    const/4 v10, 0x1

    invoke-static {v2, v10}, Lcom/ss/android/common/applog/NetUtil;->addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/ss/android/common/applog/NetUtil;->KEYS_REPORT_QUERY:[Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/NetUtil;->filterQuery(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v12}, [B->clone()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, [B

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogHttpHeader()Ljava/util/Map;

    move-result-object v17

    iget-object v2, v1, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogEncryptSwitch()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    :try_start_1
    iget-object v4, v1, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/16 v18, 0x1

    move-object/from16 v2, v16

    move-object/from16 v7, p1

    move-object/from16 v8, v17

    const/16 v19, 0x1

    move/from16 v10, v18

    :try_start_2
    invoke-static/range {v2 .. v10}, Lcom/ss/android/common/applog/NetUtil;->sendEncryptLog(Ljava/lang/String;[BLandroid/content/Context;Z[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    const/16 v19, 0x1

    :catch_1
    :try_start_3
    sget-object v2, Lcom/bytedance/applog/monitor/c$a;->real_event:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v2, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const/4 v5, 0x1

    const-string v6, "application/octet-stream;tt-data=b"

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object/from16 v3, v16

    move-object v4, v12

    move-object/from16 v8, v17

    invoke-static/range {v3 .. v10}, Lcom/ss/android/common/applog/NetUtil;->sendRawLog(Ljava/lang/String;[BZLjava/lang/String;ZLjava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/16 v19, 0x1

    const/4 v5, 0x1

    const-string v6, "application/octet-stream;tt-data=b"

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object/from16 v3, v16

    move-object v4, v12

    move-object/from16 v8, v17

    invoke-static/range {v3 .. v10}, Lcom/ss/android/common/applog/NetUtil;->sendRawLog(Ljava/lang/String;[BZLjava/lang/String;ZLjava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v2, "ss_app_log"

    const-string v3, "magic_tag"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string/jumbo v2, "success"

    const-string v3, "message"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_2

    const/4 v11, 0x1

    :cond_2
    return v11

    :cond_3
    :goto_2
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    instance-of v2, v0, Lcom/bytedance/common/utility/d;

    if-eqz v2, :cond_4

    move-object v2, v0

    check-cast v2, Lcom/bytedance/common/utility/d;

    invoke-virtual {v2}, Lcom/bytedance/common/utility/d;->getResponseCode()I

    move-result v2

    const/16 v3, 0x1f4

    if-lt v2, v3, :cond_4

    const/16 v3, 0x258

    if-ge v2, v3, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/ss/android/common/applog/AppLog;->mStartWaitSendTimely:J

    :cond_4
    const-string/jumbo v2, "send realtime event exception: "

    invoke-static {v2, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v11
.end method

.method public static setAbSDKVersion(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sAbSDKVersion:Ljava/lang/String;

    return-void
.end method

.method public static setAbortPackMiscIfException(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sAbortPackMiscIfException:Z

    return-void
.end method

.method public static setAccount(Landroid/content/Context;Landroid/accounts/Account;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAccount(Landroid/content/Context;Landroid/accounts/Account;)V

    return-void
.end method

.method public static setActiveOnce(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sActiveOnce:Z

    return-void
.end method

.method public static setAdjustTerminate(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sAdjustTerminate:Z

    return-void
.end method

.method public static setAliYunHanlder(Lcom/ss/android/common/applog/IAliYunHandler;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->setAliYunHanlder(Lcom/ss/android/common/applog/IAliYunHandler;)V

    return-void
.end method

.method public static setAllowPushService(II)V
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    if-eqz p1, :cond_0

    return-void

    :cond_0
    sget-object v2, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    iget-object v3, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    if-ne p1, v1, :cond_4

    :cond_2
    if-ne p1, v1, :cond_3

    iget-object p1, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object p1, v0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :goto_0
    invoke-direct {v0}, Lcom/ss/android/common/applog/AppLog;->notifyConfigUpdate()V

    :cond_4
    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_5
    :goto_1
    return-void
.end method

.method public static setAnonymous(Z)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    if-nez v0, :cond_0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sAnonymous:Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "please call before init"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setAppContext(Lcom/ss/android/common/a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sAppContext:Lcom/ss/android/common/a;

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAppContext(Lcom/ss/android/common/a;)V

    return-void
.end method

.method public static setAppId(I)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAppId(I)V

    return-void
.end method

.method public static setAppLanguageAndRegion(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/ss/android/c;->setAppLanguage(Ljava/lang/String;)V

    :try_start_0
    const-string v1, "app_language"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {p1}, Lcom/ss/android/c;->setAppRegion(Ljava/lang/String;)V

    :try_start_1
    const-string p0, "app_region"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_2
    :goto_1
    sget-object p0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz p0, :cond_3

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_APP_LANGUAGE_REGION:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {p1, v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_3
    return-void
.end method

.method public static setAppTrack(Lorg/json/JSONObject;)V
    .locals 4

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez p0, :cond_0

    :try_start_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v2, v0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    const-string v3, "app_track"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/ss/android/common/applog/AppLog;->saveAppTrack(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    monitor-exit v1

    goto :goto_1

    :goto_0
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method public static setAppVersionMinor(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAppVersionMinor(Ljava/lang/String;)V

    return-void
.end method

.method public static setBatchEventInterval(J)V
    .locals 0

    sput-wide p0, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    return-void
.end method

.method public static setChannel(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setChannel(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "please call before init"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setChildModeBeforeInit(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setChildModeBeforeInit(Z)V

    return-void
.end method

.method public static setCollectFreeSpace(ZLcom/ss/android/common/applog/AppLog$FreeSpaceCollector;)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->mCollectFreeSpace:Z

    sput-object p1, Lcom/ss/android/common/applog/AppLog;->mFreeSpaceCollector:Lcom/ss/android/common/applog/AppLog$FreeSpaceCollector;

    return-void
.end method

.method public static setConfigUpdateListener(Lcom/ss/android/common/applog/AppLog$ConfigUpdateListener;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    :goto_0
    return-void
.end method

.method public static setConfigUpdateListener(Lcom/ss/android/common/applog/AppLog$ConfigUpdateListenerEnhanced;)V
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sConfigUpdateListener:Ljava/lang/ref/WeakReference;

    :goto_0
    return-void
.end method

.method public static setCustomInfo(Lcom/ss/android/common/applog/AppLog$ICustomInfo;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sCustomInfo:Lcom/ss/android/common/applog/AppLog$ICustomInfo;

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setCustomMonitor(Lcom/ss/android/deviceregister/base/c;)V

    return-void
.end method

.method public static setCustomVersion(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setCustomVersion(Ljava/lang/String;)V

    return-void
.end method

.method public static setCustomerHeader(Landroid/os/Bundle;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/ss/android/common/applog/AppLog;->addCustomerHeader(Landroid/os/Bundle;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sCustomBundle:Landroid/os/Bundle;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v0, p0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    :try_start_2
    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->addCustomerHeaser(Landroid/os/Bundle;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_2
    :goto_1
    return-void
.end method

.method public static setDBNamme(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/common/applog/DBHelper;->setDBName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setDefaultUserAgent(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    invoke-direct {v1}, Lcom/ss/android/common/applog/AppLog;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UA_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object p0, v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_0
    return-void
.end method

.method private static setDeviceRegisterURL([Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setDeviceRegisterURL([Ljava/lang/String;)V

    return-void
.end method

.method public static setEnableEventInTouristMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sEnableEventInTouristMode:Z

    return-void
.end method

.method public static setEnableEventUserId(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sEnableEventUserId:Z

    return-void
.end method

.method public static setEncryptCountSPName(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->setEncryptSPName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setEventFilterByClient(Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/filter/a;->parseFilterFromClient(Ljava/util/List;Z)Lcom/ss/android/common/applog/filter/a;

    move-result-object p0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sEventFilterFromClient:Lcom/ss/android/common/applog/filter/a;

    return-void
.end method

.method public static setEventFilterEnable(Landroid/content/Context;I)V
    .locals 1

    sput p1, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "event_filter"

    sget v0, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static setExtendCursorWindowIfOverflow(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sExtendCursorWindowIfOverflow:Z

    return-void
.end method

.method public static setFakePackage(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setFakePackage(Ljava/lang/String;)V

    return-void
.end method

.method public static setGoogleAId(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/c;->setGoogleAID(Ljava/lang/String;)V

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_GOOGLE_AID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object p0, v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_1
    return-void
.end method

.method public static setHttpMonitorPort(I)V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget v2, v0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    if-eq v2, p0, :cond_0

    iput p0, v0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    invoke-direct {v0}, Lcom/ss/android/common/applog/AppLog;->notifyConfigUpdate()V

    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public static setIgnoreMigration(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sIgnoreMigration:Z

    return-void
.end method

.method public static setInterceptAppLog(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sInterceptAppLog:Z

    return-void
.end method

.method public static setInterceptLogSetting(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sInterceptLogSetting:Z

    return-void
.end method

.method public static setIsNotRequestSender(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sIsNotRequestSender:Z

    return-void
.end method

.method public static setLogDbSizeLimit(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_0

    sput-wide p0, Lcom/ss/android/common/applog/AppLog;->sLogDbSizeLimit:J

    :cond_0
    return-void
.end method

.method public static setLogEncryptConfig(Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sLogEncryptCfg:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    return-void
.end method

.method public static setLogExpireTime(J)V
    .locals 3

    const-wide/32 v0, 0x19bfcc00

    cmp-long v2, p0, v0

    if-lez v2, :cond_0

    sput-wide p0, Lcom/ss/android/common/applog/AppLog;->sLogExpireTime:J

    :cond_0
    return-void
.end method

.method public static setLogRetryMaxCount(I)V
    .locals 1

    const/16 v0, 0xa

    if-le p0, v0, :cond_0

    sput p0, Lcom/ss/android/common/applog/AppLog;->sLogRetryMaxCount:I

    :cond_0
    return-void
.end method

.method public static setLogger(Lcom/ss/android/common/util/a;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->setLogger(Lcom/ss/android/common/util/a;)V

    return-void
.end method

.method public static setMyPushIncludeValues(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sMyPushInclude:Z

    return-void
.end method

.method public static setNeedAntiCheating(Z)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAntiCheatingSwitch(Z)V

    return-void
.end method

.method public static setParamsFilter(Lcom/bytedance/bdinstall/intf/b;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->setParamsFilter(Lcom/bytedance/bdinstall/intf/b;)V

    return-void
.end method

.method public static setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "please call before init"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setPushCustomValues(ZZZZ)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sMiPushInclude:Z

    sput-boolean p1, Lcom/ss/android/common/applog/AppLog;->sHwPushInclude:Z

    sput-boolean p2, Lcom/ss/android/common/applog/AppLog;->sMzPushInclude:Z

    sput-boolean p3, Lcom/ss/android/common/applog/AppLog;->sAliyunPushInclude:Z

    return-void
.end method

.method public static setReleaseBuild(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setReleaseBuild(Ljava/lang/String;)V

    return-void
.end method

.method public static setRetryCount(I)V
    .locals 0

    sput p0, Lcom/ss/android/common/applog/AppLog;->sRetryCount:I

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setRetryCount(I)V

    return-void
.end method

.method public static setSPName(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/a;->setSPName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->addSessionHook(Lcom/ss/android/common/applog/AppLog$ILogSessionHook;)V

    return-void
.end method

.method public static setSessionKey(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sSessionKey:Ljava/lang/String;

    return-void
.end method

.method public static setTouristMode(Z)V
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/applog/AppLog;->sIsTouristMode:Z

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setTouristMode(Z)V

    return-void
.end method

.method public static setUseGoogleAdId(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sInitGuard:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setUseGoogleAdId(Z)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "please call before init"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setUserId(J)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    sget-object p0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz p0, :cond_0

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->notifyConfigUpdate()V

    :cond_0
    return-void
.end method

.method public static setUserUniqueId(Ljava/lang/String;)V
    .locals 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserUniqueId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserUniqueId:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    sput-object p0, Lcom/ss/android/common/applog/AppLog;->sUserUniqueId:Ljava/lang/String;

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_2

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_USER_UNIQUE_ID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object p0, v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_2
    return-void
.end method

.method public static setWaitDid(J)V
    .locals 0

    sput-wide p0, Lcom/ss/android/common/applog/AppLog;->sWaitDid:J

    return-void
.end method

.method public static setsGaidTimeOut(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setGaidTimeOut(J)V

    return-void
.end method

.method private setupLogReaper()Z
    .locals 13

    const-string/jumbo v0, "start with last session "

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    iget-boolean v2, p0, Lcom/ss/android/common/applog/AppLog;->mForbidReportPhoneDetailInfo:Z

    new-instance v3, Lcom/ss/android/common/applog/AppLog$3;

    invoke-direct {v3, p0}, Lcom/ss/android/common/applog/AppLog$3;-><init>(Lcom/ss/android/common/applog/AppLog;)V

    sget-boolean v4, Lcom/ss/android/common/applog/AppLog;->sAnonymous:Z

    sget-boolean v5, Lcom/ss/android/common/applog/AppLog;->sInitWithActivity:Z

    sget-boolean v6, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    sget-boolean v7, Lcom/ss/android/common/applog/AppLog;->sIgnoreMigration:Z

    invoke-static/range {v1 .. v7}, Lcom/ss/android/deviceregister/DeviceRegisterInitiator;->init(Landroid/content/Context;ZLcom/ss/android/deviceregister/base/d;ZZZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1, v2}, Lcom/ss/android/common/applog/AppLog;->initHeader(Lorg/json/JSONObject;Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/ss/android/common/applog/DBHelper;->getSession(J)Lcom/ss/android/common/applog/LogSession;

    move-result-object v4

    iput-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    invoke-virtual {p0, v4}, Lcom/ss/android/common/applog/AppLog;->loadStats(Lcom/ss/android/common/applog/LogSession;)V

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->notifyConfigUpdate()V

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-object v0, v0, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    new-instance v0, Lcom/ss/android/common/applog/LogQueueCleanSession;

    invoke-direct {v0}, Lcom/ss/android/common/applog/LogQueueCleanSession;-><init>()V

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-wide v4, v4, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v4, v0, Lcom/ss/android/common/applog/LogQueueCleanSession;->max_session:J

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    :try_start_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sget-object v4, Lcom/ss/android/common/applog/AppLog;->sCustomBundle:Landroid/os/Bundle;

    monitor-enter v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v0}, Landroid/os/Bundle;->size()I

    move-result v4

    if-lez v4, :cond_2

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v5, "custom"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    new-instance v6, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v4, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v6, v0, v4}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    new-instance v0, Lcom/ss/android/common/applog/LogReaper;

    iget-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    iget-object v8, p0, Lcom/ss/android/common/applog/AppLog;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    sget-object v9, Lcom/ss/android/common/applog/AppLog;->sSessionHookList:Ljava/util/List;

    iget-object v10, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-object v11, p0, Lcom/ss/android/common/applog/AppLog;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v12, p0, Lcom/ss/android/common/applog/AppLog;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    move-object v4, v0

    invoke-direct/range {v4 .. v12}, Lcom/ss/android/common/applog/LogReaper;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/LinkedList;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/List;Lcom/ss/android/common/applog/LogSession;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    iget-wide v4, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    invoke-virtual {v0, v4, v5}, Lcom/ss/android/common/applog/LogReaper;->setBatchEventInterval(J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    iget v4, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    invoke-virtual {v0, v4}, Lcom/ss/android/common/applog/LogReaper;->setSendLaunchTimely(I)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v0}, Lcom/ss/android/common/applog/LogReaper;->start()V

    sget v0, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    if-lez v0, :cond_4

    iget v0, p0, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    iget v4, p0, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    if-ne v0, v4, :cond_3

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/filter/a;->parseFilterFromLocal(Landroid/content/Context;)Lcom/ss/android/common/applog/filter/a;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sEventFilter:Lcom/ss/android/common/applog/filter/a;

    goto :goto_3

    :cond_3
    iput-wide v2, p0, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/ss/android/common/applog/filter/a;->parseFilterFromServer(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/ss/android/common/applog/filter/a;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/AppLog;->sEventFilter:Lcom/ss/android/common/applog/filter/a;

    :cond_4
    :goto_3
    invoke-virtual {v1}, Lcom/ss/android/common/applog/DBHelper;->recordDbSize()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    const/4 v0, 0x1

    return v0

    :catch_1
    move-exception v0

    instance-of v1, v0, Landroid/database/sqlite/SQLiteException;

    if-eqz v1, :cond_5

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->database:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v1, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_5
    const-string v1, "failed to start LogReaper: "

    invoke-static {v1, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return v0
.end method

.method static tryPutEventIndex(Lorg/json/JSONObject;)V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    :try_start_0
    const-string/jumbo v2, "tea_event_index"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private tryUpdateConfig(ZZZ)V
    .locals 13

    move-object v6, p0

    iget-boolean v0, v6, Lcom/ss/android/common/applog/AppLog;->mLoadingOnlineConfig:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v6, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "device_id"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->isBadDeviceId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-object v0, v6, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "install_id"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, v6, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    iget v4, v6, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    iget v5, v6, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    const/4 v7, 0x1

    if-ne v4, v5, :cond_4

    const/4 v4, 0x1

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    :goto_0
    sget-boolean v5, Lcom/ss/android/common/applog/AppLog;->sInitWithActivity:Z

    const-wide/16 v8, 0x0

    if-nez v5, :cond_5

    iget-wide v10, v6, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    cmp-long v5, v10, v8

    if-gez v5, :cond_5

    if-eqz v4, :cond_5

    const-wide/16 v2, 0x2

    iget-wide v10, v6, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    mul-long v2, v2, v10

    :cond_5
    if-eqz v4, :cond_6

    const-wide/32 v4, 0x2bf20

    goto :goto_1

    :cond_6
    const-wide/32 v4, 0xea60

    :goto_1
    if-nez p2, :cond_8

    iget-wide v10, v6, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    sub-long v10, v0, v10

    cmp-long v12, v10, v2

    if-gez v12, :cond_7

    return-void

    :cond_7
    iget-wide v2, v6, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    sub-long v2, v0, v2

    cmp-long v10, v2, v4

    if-gez v10, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "next query time : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    iget-wide v7, v6, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    add-long/2addr v7, v4

    invoke-direct {v2, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void

    :cond_8
    iget-wide v2, v6, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    iget-wide v10, v6, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    cmp-long v12, v2, v10

    if-lez v12, :cond_9

    iget-wide v2, v6, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    sub-long v2, v0, v2

    cmp-long v10, v2, v4

    if-gez v10, :cond_9

    return-void

    :cond_9
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v2, Lcom/ss/android/common/applog/AppLog;->sConfigStartTime:J

    cmp-long v10, v2, v8

    if-gtz v10, :cond_a

    sput-wide v4, Lcom/ss/android/common/applog/AppLog;->sConfigStartTime:J

    :cond_a
    sget-boolean v2, Lcom/ss/android/common/applog/AppLog;->sInterceptLogSetting:Z

    if-eqz v2, :cond_b

    return-void

    :cond_b
    iget-object v2, v6, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_c

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->f_no_network:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_c
    iput-wide v0, v6, Lcom/ss/android/common/applog/AppLog;->mTryUpdateConfigTime:J

    iput-boolean v7, v6, Lcom/ss/android/common/applog/AppLog;->mLoadingOnlineConfig:Z

    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, v6, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v2, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v1, v6, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/deviceregister/base/e;->getUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string/jumbo v2, "user_agent"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "magic_tag"

    const-string/jumbo v3, "ss_app_log"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "header"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "_gen_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->mCollectFreeSpace:Z

    if-eqz v0, :cond_e

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->mFreeSpaceCollector:Lcom/ss/android/common/applog/AppLog$FreeSpaceCollector;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/ss/android/common/applog/AppLog$FreeSpaceCollector;->getFreeSpace()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_e

    const-string v2, "photoinfo"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_e
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_f

    new-instance v7, Lcom/ss/android/common/applog/AppLog$2;

    move-object v0, v7

    move-object v1, p0

    move/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/ss/android/common/applog/AppLog$2;-><init>(Lcom/ss/android/common/applog/AppLog;Ljava/lang/String;ZJ)V

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    goto :goto_2

    :cond_f
    move/from16 v0, p3

    invoke-virtual {p0, v2, v0, v4, v5}, Lcom/ss/android/common/applog/AppLog;->updateConfig(Ljava/lang/String;ZJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    return-void
.end method

.method public static tryWaitDeviceInit()V
    .locals 0

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->tryWaitDeviceIdInit()V

    return-void
.end method

.method private updateAppLanguage(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "app_language"

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v4, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v3, v1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    :cond_2
    return v2
.end method

.method private updateAppLanguageAndRegion(Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "app_language"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "app_region"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0}, Lcom/ss/android/common/applog/AppLog;->updateAppLanguage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateAppRegion(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->updateDeviceInfo()V

    const-string/jumbo p1, "updateDeviceInfo call device_register"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private updateAppRegion(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "app_region"

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v4, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v3, v1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    :cond_2
    return v2
.end method

.method private updateCustomerHeader(Landroid/os/Bundle;)V
    .locals 5

    const-string v0, "custom"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v1, :cond_4

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :cond_1
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz p1, :cond_3

    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v1, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V

    :cond_3
    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->ensureHeaderCopy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_1
    return-void
.end method

.method private updateDid(Lorg/json/JSONObject;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const-string v1, "device_id"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->isBadDeviceId(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "install_id"

    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    :try_start_0
    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :try_start_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v1, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz p1, :cond_3

    :try_start_2
    new-instance p1, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v2, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {p1, v1, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v1, p1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    :goto_2
    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->ensureHeaderCopy()V

    const/4 p1, 0x1

    invoke-direct {p0, p1, p1, v0}, Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZZ)V

    return-void
.end method

.method private updateGoogleAID(Ljava/lang/String;)V
    .locals 4

    const-string v0, "google_aid"

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v1, :cond_2

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sChildMode:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v3, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v2, v1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method private updateHeader(Landroid/content/Context;Z)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-static {p1, v0, p2}, Lcom/ss/android/deviceregister/base/e;->getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz p1, :cond_0

    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v0, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {p2, p1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string/jumbo p2, "updateHeader"

    invoke-static {p2, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private updateUserUniqueId(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v1, "user_unique_id"

    if-eqz v0, :cond_0

    :try_start_1
    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    sget-object v1, Lcom/ss/android/common/applog/ApplogHeaderUtils;->HEADER_KEYS:[Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/LogReaper;->updateHeader(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public static userProfileCheck(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;)V
    .locals 5

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sInstance:Lcom/ss/android/common/applog/AppLog;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getServerDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAppId()I

    move-result v2

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->USER_PROFILE_URL()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz v2, :cond_1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz p0, :cond_0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2, v0, v1, v3}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;->onCheckSuccess(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz p0, :cond_2

    invoke-interface {p0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;->onCheckFail()V

    :cond_2
    return-void
.end method


# virtual methods
.method addCustomerHeader(Landroid/os/Bundle;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CUSTOMER_HEADER_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {p1, v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method checkSessionEnd()V
    .locals 5

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz v0, :cond_2

    iget-boolean v0, v0, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-boolean v2, v2, Lcom/ss/android/common/applog/LogSession;->active:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-wide v2, v2, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->onSessionEnd()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    new-instance v1, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    invoke-direct {v1}, Lcom/ss/android/common/applog/LogQueueSwitchSession;-><init>()V

    iput-object v0, v1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    invoke-virtual {p0, v1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V

    :cond_2
    :goto_0
    return-void
.end method

.method doOnImageSample(Ljava/lang/String;IJ)V
    .locals 8

    iget-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/ss/android/common/applog/AppLog$ImageSample;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/ss/android/common/applog/AppLog$ImageSample;-><init>(Ljava/lang/String;IJJ)V

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object p2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->IMAGE_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {p1, p2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    return-void
.end method

.method doRecordMiscLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    iget-wide v3, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    goto :goto_0

    :cond_0
    move-wide v3, v1

    :goto_0
    iget-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    if-eqz v0, :cond_2

    cmp-long v0, v3, v1

    if-lez v0, :cond_2

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0, v3, v4, p1, p2}, Lcom/ss/android/common/applog/DBHelper;->insertMiscLog(JLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v3

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const v5, 0xc350

    if-le v0, v5, :cond_1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const-string v5, "misc"

    const/4 v6, 0x0

    aput-object v5, v0, v6

    const/4 v5, 0x1

    aput-object p1, v0, v5

    const-string p1, ""

    const/4 v5, 0x2

    aput-object p1, v0, v5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v0, p2

    const/4 p1, 0x5

    invoke-static {p1, v6, v0}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_log_size_limit:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_1
    cmp-long p1, v3, v1

    if-gez p1, :cond_4

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_db_insert:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_1

    :cond_2
    iget-boolean p1, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    if-nez p1, :cond_3

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_not_init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_1

    :cond_3
    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_block:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_1
    return-void
.end method

.method doSaveDnsReportTime(J)V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dns_report_time"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method doUpdateConfig(Ljava/lang/String;Z)Z
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "app_log_config: "

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v2}, Lcom/ss/android/common/applog/AppLog;->fillKeyIvForEncryptResp(Lorg/json/JSONObject;Z)[Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const-string v0, "UTF-8"

    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/ss/android/common/applog/AppLog;->mLastGetAppConfigTime:J

    sub-long v6, v4, v6

    const-wide/32 v8, 0x927c0

    const/4 v14, 0x1

    cmp-long v0, v6, v8

    if-gez v0, :cond_0

    const/4 v15, 0x1

    goto :goto_0

    :cond_0
    const/4 v15, 0x0

    :goto_0
    sput-wide v4, Lcom/ss/android/common/applog/AppLog;->mLastGetAppConfigTime:J

    const/4 v0, 0x0

    const/4 v12, 0x0

    :goto_1
    const/4 v4, 0x2

    if-ge v12, v4, :cond_9

    invoke-virtual {v3}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, [B

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_CONFIG_URL()Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->APPLOG_CONFIG_URL_FALLBACK()Ljava/lang/String;

    move-result-object v4

    :cond_1
    invoke-static {v4, v14}, Lcom/ss/android/common/applog/NetUtil;->addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Lcom/ss/android/common/applog/NetUtil;->KEYS_CONFIG_QUERY:[Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/NetUtil;->filterQuery(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v4, v1, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v11, "&config_retry=b"

    if-eqz v4, :cond_3

    :try_start_2
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogEncryptSwitch()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v4, :cond_3

    :try_start_3
    iget-object v6, v1, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v4, v0

    move v7, v15

    move-object v8, v13

    move-object v14, v11

    move/from16 v11, v16

    move/from16 v16, v12

    move/from16 v12, v17

    :try_start_4
    invoke-static/range {v4 .. v12}, Lcom/ss/android/common/applog/NetUtil;->sendEncryptLog(Ljava/lang/String;[BLandroid/content/Context;Z[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZ)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_4

    :catch_0
    move-object v14, v11

    move/from16 v16, v12

    :catch_1
    :try_start_5
    sget-object v4, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v4, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    if-eqz v15, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    move-object v4, v0

    const/4 v6, 0x1

    const-string v7, "application/octet-stream;tt-data=b"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v3

    invoke-static/range {v4 .. v10}, Lcom/ss/android/common/applog/NetUtil;->doPost(Ljava/lang/String;[BZLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_3
    move-object v14, v11

    move/from16 v16, v12

    if-eqz v15, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object v4, v0

    const/4 v6, 0x1

    const-string v7, "application/octet-stream;tt-data=b"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v3

    invoke-static/range {v4 .. v10}, Lcom/ss/android/common/applog/NetUtil;->doPost(Ljava/lang/String;[BZLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move/from16 v16, v12

    :goto_2
    if-nez v16, :cond_5

    :try_start_6
    sget-object v4, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->f_net:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v4, v5}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_5
    instance-of v4, v0, Lcom/bytedance/common/utility/d;

    if-eqz v4, :cond_7

    move-object v4, v0

    check-cast v4, Lcom/bytedance/common/utility/d;

    invoke-virtual {v4}, Lcom/bytedance/common/utility/d;->getResponseCode()I

    move-result v4

    const/16 v5, 0x1f4

    if-lt v4, v5, :cond_7

    const/16 v5, 0x258

    if-lt v4, v5, :cond_6

    goto :goto_3

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    iget v3, v1, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    iput v3, v1, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    iget-object v3, v1, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "app_log_last_config_time"

    iget-wide v5, v1, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v4, "app_log_last_config_version"

    iget v5, v1, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    throw v0

    :cond_7
    :goto_3
    if-gtz v16, :cond_8

    add-int/lit8 v12, v16, 0x1

    const/4 v0, 0x1

    const/4 v14, 0x1

    goto/16 :goto_1

    :cond_8
    throw v0

    :cond_9
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_a

    goto :goto_5

    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "app_log_config response: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/b;->v(Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "ss_app_log"

    const-string v4, "magic_tag"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_resp_error:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return v2

    :cond_b
    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v4, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CONFIG_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v0, v4}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v3, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->strArg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    const/4 v2, 0x1

    return v2

    :cond_c
    :goto_5
    sget-object v0, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->f_resp_error:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v0, v3}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    return v2

    :catchall_2
    move-exception v0

    sget-object v3, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v4, Lcom/bytedance/applog/monitor/c$c;->f_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v4}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string/jumbo v3, "updateConfig exception: "

    invoke-static {v3, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v2
.end method

.method enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/applog/monitor/c$c;->f_stop:Lcom/bytedance/applog/monitor/c$c;

    invoke-direct {p0, p1, v1}, Lcom/ss/android/common/applog/AppLog;->monitorActionQueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;Lcom/bytedance/applog/monitor/c$c;)V

    monitor-exit v0

    return-void

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/16 v2, 0x7d0

    if-lt v1, v2, :cond_2

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_overflow:Lcom/bytedance/applog/monitor/c$c;

    invoke-direct {p0, v1, v2}, Lcom/ss/android/common/applog/AppLog;->monitorActionQueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_2
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeartbeatTime:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/16 v2, 0x7d0

    if-lt v1, v2, :cond_1

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/LogQueueItem;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->pack:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_log_overflow:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v1, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_1
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getTimeSync()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mTimeSync:Lorg/json/JSONObject;

    return-object v0
.end method

.method handleConfigUpdate(Lorg/json/JSONObject;Z)V
    .locals 13

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    iget v0, p0, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    iput v0, p0, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x3e8

    :try_start_0
    const-string/jumbo v4, "server_time"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_1

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v7, "server_time"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    div-long/2addr v4, v2

    const-string v7, "local_time"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iput-object v6, p0, Lcom/ss/android/common/applog/AppLog;->mTimeSync:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    iget-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mTimeSync:Lorg/json/JSONObject;

    invoke-virtual {v4, v5}, Lcom/ss/android/common/applog/LogReaper;->setTimeSync(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_1
    :goto_0
    const-string v4, "config"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_2
    const/4 v4, 0x0

    :try_start_1
    const-string v5, "allow_push_list"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_3

    sget-object v6, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    invoke-virtual {p0, v7, v5}, Lcom/ss/android/common/applog/AppLog;->parseIntSet(Ljava/util/HashSet;Lorg/json/JSONArray;)V

    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushListJsonStr:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catchall_0
    move-exception v5

    :try_start_4
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    nop

    :cond_3
    :goto_1
    const-string v5, "allow_old_image_sample"

    const/4 v6, 0x0

    invoke-static {p1, v5, v6}, Lcom/ss/android/common/applog/AppLog;->optBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v5

    iget-boolean v7, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    const/4 v8, 0x1

    if-eq v5, v7, :cond_4

    iput-boolean v5, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    const-string/jumbo v7, "session_interval"

    invoke-virtual {p1, v7, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v9, 0xf

    cmp-long v7, v0, v9

    if-ltz v7, :cond_5

    const-wide/16 v9, 0x12c

    cmp-long v7, v0, v9

    if-gtz v7, :cond_5

    mul-long v0, v0, v2

    iget-wide v9, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    cmp-long v7, v0, v9

    if-eqz v7, :cond_5

    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    const/4 v0, 0x1

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    const-string v1, "batch_event_interval"

    const-wide/16 v9, 0x3c

    invoke-virtual {p1, v1, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    mul-long v9, v9, v2

    invoke-static {v9, v10}, Lcom/ss/android/common/applog/AppLog;->checkValidInterval(J)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-wide v11, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    cmp-long v1, v9, v11

    if-eqz v1, :cond_8

    iput-wide v9, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    sget-wide v9, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    invoke-static {v9, v10}, Lcom/ss/android/common/applog/AppLog;->checkValidInterval(J)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-wide v9, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    goto :goto_4

    :cond_6
    iget-wide v9, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    :goto_4
    invoke-virtual {v0, v9, v10}, Lcom/ss/android/common/applog/LogReaper;->setBatchEventInterval(J)V

    :cond_7
    const/4 v0, 0x1

    :cond_8
    const-string v1, "fetch_interval"

    const-wide/16 v9, 0x5460

    invoke-virtual {p1, v1, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    mul-long v9, v9, v2

    const-wide/32 v1, 0x1b7740

    cmp-long v3, v9, v1

    if-ltz v3, :cond_9

    const-wide/32 v1, 0xa4cb800

    cmp-long v3, v9, v1

    if-lez v3, :cond_a

    :cond_9
    const-wide/32 v9, 0x1499700

    :cond_a
    iget-wide v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    cmp-long v3, v9, v1

    if-eqz v3, :cond_b

    iput-wide v9, p0, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    const/4 v0, 0x1

    :cond_b
    const-string/jumbo v1, "send_launch_timely"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iget v2, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    if-eq v1, v2, :cond_d

    iput v1, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    iget v1, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/LogReaper;->setSendLaunchTimely(I)V

    :cond_c
    const/4 v0, 0x1

    :cond_d
    const-string v1, "http_monitor_port"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_e

    iget v2, p0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    if-eq v1, v2, :cond_e

    iput v1, p0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    const/4 v1, 0x1

    goto :goto_5

    :cond_e
    const/4 v1, 0x0

    :goto_5
    const-string v2, "device_register_throttle"

    invoke-virtual {p1, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_f

    const/4 v2, 0x1

    goto :goto_6

    :cond_f
    const/4 v2, 0x0

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "get_deviceRegisterThrottle: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    sget-boolean v3, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    if-eq v2, v3, :cond_10

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "change_deviceRegisterThrottle: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v7, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    sput-boolean v2, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    const/4 v3, 0x1

    goto :goto_7

    :cond_10
    const/4 v3, 0x0

    :goto_7
    sget v7, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    if-lez v7, :cond_11

    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v7, p1}, Lcom/ss/android/common/applog/filter/a;->parseFilterFromServer(Landroid/content/Context;Lorg/json/JSONObject;)Lcom/ss/android/common/applog/filter/a;

    move-result-object v7

    sput-object v7, Lcom/ss/android/common/applog/AppLog;->sEventFilter:Lcom/ss/android/common/applog/filter/a;

    :cond_11
    const-string v7, "forbid_report_phone_detail_info"

    const/4 v9, -0x1

    invoke-virtual {p1, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v9, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    if-ltz v7, :cond_13

    const-string v10, "forbid_report_phone_detail_info"

    invoke-interface {v9, v10, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    if-lez v7, :cond_12

    const/4 v7, 0x1

    goto :goto_8

    :cond_12
    const/4 v7, 0x0

    :goto_8
    iput-boolean v7, p0, Lcom/ss/android/common/applog/AppLog;->mForbidReportPhoneDetailInfo:Z

    invoke-static {v7}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setForbidReportPhoneDetailInfo(Z)V

    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    invoke-static {v7}, Lcom/ss/android/deviceregister/base/e;->filterHeader(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->ensureHeaderCopy()V

    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    if-eqz v7, :cond_13

    iget-object v7, p0, Lcom/ss/android/common/applog/AppLog;->mLogReaper:Lcom/ss/android/common/applog/LogReaper;

    invoke-virtual {v7}, Lcom/ss/android/common/applog/LogReaper;->filterHeader()V

    :cond_13
    if-eqz v0, :cond_14

    const-string/jumbo v0, "session_interval"

    iget-wide v10, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    invoke-interface {v9, v0, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "batch_event_interval"

    iget-wide v10, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    invoke-interface {v9, v0, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "fetch_interval"

    iget-wide v10, p0, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    invoke-interface {v9, v0, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v0, "send_launch_timely"

    iget v7, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    invoke-interface {v9, v0, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_14
    if-eqz v4, :cond_15

    const-string v0, "allow_push_list"

    invoke-interface {v9, v0, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_15
    if-eqz v5, :cond_16

    const-string v0, "allow_old_image_sample"

    iget-boolean v4, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    invoke-interface {v9, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_16
    if-eqz v1, :cond_17

    const-string v0, "http_monitor_port"

    iget v1, p0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    invoke-interface {v9, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_17
    if-eqz v3, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "save_deviceRegisterThrottle: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const-string v0, "device_register_throttle"

    invoke-interface {v9, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_18
    const-string v0, "app_log_last_config_time"

    iget-wide v1, p0, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J

    invoke-interface {v9, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "app_log_last_config_version"

    iget v1, p0, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    invoke-interface {v9, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :try_start_6
    const-string v0, "real_time_events"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_1a

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    const-string/jumbo v5, "timely"

    invoke-virtual {v4, v3, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1a
    const-string v1, "real_time_events"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_a

    :cond_1b
    const-string v0, "real_time_events"

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_a
    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->handleConfigUpdate(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->notifyConfigUpdate()V

    if-eqz p2, :cond_1c

    iget-boolean p1, p0, Lcom/ss/android/common/applog/AppLog;->mHasTryResendConfig:Z

    if-nez p1, :cond_1c

    iput-boolean v8, p0, Lcom/ss/android/common/applog/AppLog;->mHasTryResendConfig:Z

    invoke-direct {p0, v8, v8, v6}, Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZZ)V

    :cond_1c
    return-void
.end method

.method handleEvent(Lcom/ss/android/common/applog/LogEvent;)V
    .locals 5

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->notifyOnEvent(Lcom/ss/android/common/applog/LogEvent;)V

    iget-wide v0, p1, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/ss/android/common/applog/AppLog;->tryExtendSession(JZ)V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-nez v0, :cond_0

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {v2, v0, v1}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    iget-object p1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_no_session:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_0
    const-string v0, "event_v3"

    iget-object v1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/ss/android/common/applog/LogEvent;->teaEventIndex:J

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrixV1:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/ss/android/common/applog/LogEvent;->teaEventIndex:J

    :goto_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-wide v0, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v0, p1, Lcom/ss/android/common/applog/LogEvent;->session_id:J

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->handleEventTimely(Lcom/ss/android/common/applog/LogEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/DBHelper;->insertEvent(Lcom/ss/android/common/applog/LogEvent;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    iput-wide v0, p1, Lcom/ss/android/common/applog/LogEvent;->id:J

    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->sendHeartbeat()V

    :cond_3
    cmp-long v4, v0, v2

    if-gez v4, :cond_4

    iget-object p1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_db_insert:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_4
    return-void
.end method

.method handleImageSample(Lcom/ss/android/common/applog/AppLog$ImageSample;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method handlePageEnd(Lcom/ss/android/common/applog/LogPage;J)V
    .locals 6

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-nez v0, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "no session when onPause: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ss/android/common/applog/LogPage;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, v0, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-eqz v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "non-page session when onPause: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ss/android/common/applog/LogPage;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/ss/android/common/applog/LogSession;->active:Z

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iput-wide p2, v0, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-wide v2, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v2, p1, Lcom/ss/android/common/applog/LogPage;->session_id:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/ss/android/common/applog/DBHelper;->insertPage(Lcom/ss/android/common/applog/LogPage;J)J

    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    iget-object p3, p0, Lcom/ss/android/common/applog/AppLog;->mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    const-string/jumbo v0, "session_id"

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-object v2, v2, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "cnt_success"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "cnt_failure"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    iget-object p3, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/AppLog$ImageSample;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v3, "url"

    iget-object v4, v0, Lcom/ss/android/common/applog/AppLog$ImageSample;->url:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "networktype"

    iget v4, v0, Lcom/ss/android/common/applog/AppLog$ImageSample;->networktype:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v3, "time"

    iget-wide v4, v0, Lcom/ss/android/common/applog/AppLog$ImageSample;->time:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v3, "timestamp"

    iget-wide v4, v0, Lcom/ss/android/common/applog/AppLog$ImageSample;->timestamp:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p3

    if-lez p3, :cond_3

    const-string/jumbo p3, "samples"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string/jumbo p3, "stats_value"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method incImageFailureCount()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method incImageSuccessCount()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public isNewUserMode()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNewUserMode(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method loadSSIDs()V
    .locals 7

    :try_start_0
    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sAppContext:Lcom/ss/android/common/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/a;->getVersionCode()I

    move-result v0

    iput v0, p0, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "app_log_last_config_version"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/ss/android/common/applog/AppLog;->mLastConfigVersion:I

    iget v5, p0, Lcom/ss/android/common/applog/AppLog;->mVersionCode:I

    if-ne v3, v5, :cond_2

    const-string v3, "app_log_last_config_time"

    const-wide/16 v5, 0x0

    invoke-interface {v2, v3, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v3, v5, v0

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    move-wide v0, v5

    :goto_0
    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mUpdateConfigTime:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_2
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "allow_push_list"

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushListJsonStr:Ljava/lang/String;

    if-eqz v1, :cond_3

    sget-object v3, Lcom/ss/android/common/applog/AppLog;->sLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mAllowPushSet:Ljava/util/HashSet;

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5, v6}, Lcom/ss/android/common/applog/AppLog;->parseIntSet(Ljava/util/HashSet;Lorg/json/JSONArray;)V

    monitor-exit v3

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v1

    :try_start_4
    const-string v3, "load allow_push_list exception: "

    invoke-static {v3, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    const-string v1, "allow_old_image_sample"

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :try_start_5
    const-string v1, "real_time_events"

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_2
    if-ge v4, v0, :cond_5

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mEventTimely:Ljava/util/concurrent/ConcurrentHashMap;

    const-string/jumbo v5, "timely"

    invoke-virtual {v3, v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    :cond_5
    return-void
.end method

.method loadStats(Lcom/ss/android/common/applog/LogSession;)V
    .locals 12

    const-string/jumbo v0, "samples"

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string/jumbo v2, "session_interval"

    const-wide/16 v4, 0x7530

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x3a98

    cmp-long v2, v4, v6

    if-ltz v2, :cond_0

    const-wide/32 v6, 0x493e0

    cmp-long v2, v4, v6

    if-gtz v2, :cond_0

    iput-wide v4, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    :cond_0
    const-string v2, "batch_event_interval"

    const-wide/32 v4, 0xea60

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    sget-wide v4, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    invoke-static {v4, v5}, Lcom/ss/android/common/applog/AppLog;->checkValidInterval(J)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-wide v4, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    sget-wide v6, Lcom/ss/android/common/applog/AppLog;->sBatchEventInterval:J

    cmp-long v2, v4, v6

    if-eqz v2, :cond_1

    iput-wide v6, p0, Lcom/ss/android/common/applog/AppLog;->mBatchEventInterval:J

    :cond_1
    const-string/jumbo v2, "send_launch_timely"

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/ss/android/common/applog/AppLog;->mSendLaunchTimely:I

    const-string v2, "event_filter"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    const-string v2, "fetch_interval"

    const-wide/32 v4, 0x1499700

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/ss/android/common/applog/AppLog;->mLogSettingInterval:J

    const-string v2, "http_monitor_port"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/ss/android/common/applog/AppLog;->mHttpMonitorPort:I

    const-string v2, "device_register_throttle"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    if-nez p1, :cond_2

    return-void

    :cond_2
    const-string/jumbo v2, "stats_value"

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    :cond_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "session_id"

    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object p1, p1, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const-string p1, "cnt_success"

    invoke-virtual {v2, p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const-string v1, "cnt_failure"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-lez p1, :cond_5

    iget-object v5, p0, Lcom/ss/android/common/applog/AppLog;->mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    :cond_5
    if-lez v1, :cond_6

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    :cond_6
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x5

    if-le v0, v1, :cond_8

    const/4 v0, 0x5

    :cond_8
    :goto_0
    if-ge v3, v0, :cond_a

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string/jumbo v2, "url"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "networktype"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string/jumbo v2, "time"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string/jumbo v2, "timestamp"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v6}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_1

    :cond_9
    new-instance v1, Lcom/ss/android/common/applog/AppLog$ImageSample;

    move-object v5, v1

    invoke-direct/range {v5 .. v11}, Lcom/ss/android/common/applog/AppLog$ImageSample;-><init>(Ljava/lang/String;IJJ)V

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_a
    :goto_2
    return-void
.end method

.method public newUserMode()Lcom/ss/android/deviceregister/newusermode/b;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object v0

    return-object v0
.end method

.method onActivityPause(Lcom/ss/android/common/applog/AppLog$ActivityRecord;)V
    .locals 9

    iget-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    if-eqz v0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mActivityClassName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    const-string v4, " "

    if-eqz v3, :cond_1

    if-eqz v3, :cond_3

    iget v5, v3, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mHashcode:I

    iget p1, p1, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mHashcode:I

    if-eq v5, p1, :cond_3

    :cond_1
    if-eqz v3, :cond_2

    iget-object p1, v3, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mActivityClassName:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string p1, "(null)"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "unmatched onPause: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    const-wide/16 v5, 0x3f2

    sub-long v5, v1, v5

    iput-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    :cond_3
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    iget-wide v5, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    sub-long v5, v1, v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    long-to-int p1, v5

    if-gtz p1, :cond_4

    const/4 p1, 0x1

    :cond_4
    iput-wide v1, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "onPause "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/b;->v(Ljava/lang/String;)V

    new-instance v3, Lcom/ss/android/common/applog/LogPage;

    invoke-direct {v3}, Lcom/ss/android/common/applog/LogPage;-><init>()V

    iput-object v0, v3, Lcom/ss/android/common/applog/LogPage;->name:Ljava/lang/String;

    iput p1, v3, Lcom/ss/android/common/applog/LogPage;->duration:I

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_END:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {p1, v0}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v3, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    iput-wide v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_5
    :goto_1
    return-void
.end method

.method onActivityResume(Lcom/ss/android/common/applog/AppLog$ActivityRecord;)V
    .locals 4

    iget-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPause not call on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    iget-object v1, v1, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mActivityClassName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mActivityTime:J

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mActivityRecord:Lcom/ss/android/common/applog/AppLog$ActivityRecord;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onResume "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActivityRecord;->mActivityClassName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    new-instance p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_START:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {p1, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-wide v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    :cond_2
    :goto_0
    return-void
.end method

.method onEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v0, p9

    const-string v2, "hit block event v1: "

    iget-boolean v6, v1, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v6, :cond_0

    invoke-static {v9, v7, v8}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_not_init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_0
    const/4 v6, 0x2

    :try_start_0
    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getLogRecoverySwitch()Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, "event_v3"

    if-eqz v10, :cond_3

    :try_start_1
    invoke-virtual {v11, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    iget-object v2, v1, Lcom/ss/android/common/applog/AppLog;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    if-lez v2, :cond_3

    invoke-static/range {p2 .. p2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v1, Lcom/ss/android/common/applog/AppLog;->mBlockV3:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {v9, v6, v8}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_filter:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_1
    iget-object v10, v1, Lcom/ss/android/common/applog/AppLog;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v10

    if-lez v10, :cond_3

    invoke-static/range {p3 .. p3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_0

    :cond_2
    move-object v10, v4

    :goto_0
    iget-object v12, v1, Lcom/ss/android/common/applog/AppLog;->mBlockV1:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v12, v10}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    invoke-static {v9, v6, v8}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_filter:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_3
    sget v2, Lcom/ss/android/common/applog/AppLog;->sEventFilterEnable:I

    if-lez v2, :cond_4

    invoke-virtual {v11, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/ss/android/common/applog/AppLog;->sEventFilter:Lcom/ss/android/common/applog/filter/a;

    if-eqz v2, :cond_4

    invoke-virtual {v2, v4, v0}, Lcom/ss/android/common/applog/filter/a;->filter(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->f_filter:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v2}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-void

    :cond_4
    sget-object v2, Lcom/ss/android/common/applog/AppLog;->sEventFilterFromClient:Lcom/ss/android/common/applog/filter/a;

    if-eqz v2, :cond_5

    invoke-virtual {v2, v4, v0}, Lcom/ss/android/common/applog/filter/a;->filter(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_5

    return-void

    :catchall_0
    nop

    :cond_5
    new-instance v15, Lcom/ss/android/common/applog/LogEvent;

    invoke-direct {v15}, Lcom/ss/android/common/applog/LogEvent;-><init>()V

    iput-object v3, v15, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    iput-object v4, v15, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    iput-object v5, v15, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    move-wide/from16 v10, p4

    iput-wide v10, v15, Lcom/ss/android/common/applog/LogEvent;->value:J

    move-wide/from16 v12, p6

    iput-wide v12, v15, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    iget-object v2, v1, Lcom/ss/android/common/applog/AppLog;->mNetWorkMonitor:Lcom/bytedance/common/utility/a;

    invoke-virtual {v2}, Lcom/bytedance/common/utility/a;->getNetworkType()Lcom/bytedance/common/utility/l$b;

    move-result-object v2

    if-eqz v2, :cond_7

    if-nez v0, :cond_6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :cond_6
    :try_start_2
    const-string v8, "nt"

    invoke-virtual {v2}, Lcom/bytedance/common/utility/l$b;->getValue()I

    move-result v2

    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_7
    :goto_1
    move-object v14, v0

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sUserId:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sEnableEventUserId:Z

    if-eqz v0, :cond_9

    const-wide/16 v16, 0x0

    cmp-long v0, v7, v16

    if-lez v0, :cond_8

    iput v9, v15, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    iput v9, v15, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    const/16 v0, 0xc

    iput v0, v15, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    iput-wide v7, v15, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    goto :goto_2

    :cond_8
    sget v0, Lcom/ss/android/common/applog/AppLog;->sUserIsLoginFromResp:I

    if-nez v0, :cond_a

    sget v0, Lcom/ss/android/common/applog/AppLog;->sUserIsLoginFromResp:I

    iput v0, v15, Lcom/ss/android/common/applog/LogEvent;->user_is_login:I

    sget v0, Lcom/ss/android/common/applog/AppLog;->sUserIsAuthFromResp:I

    iput v0, v15, Lcom/ss/android/common/applog/LogEvent;->user_is_auth:I

    sget v0, Lcom/ss/android/common/applog/AppLog;->sUserTypeFromResp:I

    iput v0, v15, Lcom/ss/android/common/applog/LogEvent;->user_type:I

    sget-wide v7, Lcom/ss/android/common/applog/AppLog;->sUserIdFromResp:J

    iput-wide v7, v15, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    goto :goto_2

    :cond_9
    iput-wide v7, v15, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    :cond_a
    :goto_2
    if-eqz v14, :cond_b

    const-string v7, "event_v3_reserved_field_time_stamp"

    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    :try_start_3
    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v15, Lcom/ss/android/common/applog/LogEvent;->timestamp:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, v15, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    :goto_3
    invoke-virtual {v14, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_4

    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, v15, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    :goto_4
    if-eqz v14, :cond_c

    :try_start_4
    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;
    :try_end_4
    .catch Ljava/util/ConcurrentModificationException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_5

    :catch_1
    :try_start_5
    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "ext json exception tag: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", label: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_c
    :goto_5
    iget-object v0, v15, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    const/4 v7, 0x0

    if-eqz v0, :cond_d

    iget-object v0, v15, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v9, 0xc350

    if-le v0, v9, :cond_d

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v3, v0, v7

    const/4 v8, 0x1

    aput-object v4, v0, v8

    aput-object v5, v0, v6

    iget-object v6, v15, Lcom/ss/android/common/applog/LogEvent;->ext_json:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v2, 0x3

    aput-object v6, v0, v2

    const/4 v2, 0x5

    invoke-static {v2, v7, v0}, Lcom/ss/android/common/applog/LogTrace;->notifyLogTrace(II[Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_log_size_limit:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {v3, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_d
    move/from16 v2, p8

    iput-boolean v2, v15, Lcom/ss/android/common/applog/LogEvent;->instant_only:Z

    iput-boolean v7, v15, Lcom/ss/android/common/applog/LogEvent;->mHasTimelySend:Z

    :try_start_6
    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/EventVerify;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/ss/android/common/applog/EventVerify;->inst()Lcom/ss/android/common/applog/EventVerify;

    move-result-object v2

    iget-wide v10, v15, Lcom/ss/android/common/applog/LogEvent;->user_id:J

    iget-wide v8, v15, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move-wide/from16 v16, v8

    move-wide/from16 v8, p6

    move-wide/from16 v12, v16

    invoke-virtual/range {v2 .. v14}, Lcom/ss/android/common/applog/EventVerify;->putEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJLorg/json/JSONObject;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    :cond_e
    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;

    sget-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-direct {v0, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;-><init>(Lcom/ss/android/common/applog/AppLog$ActionQueueType;)V

    iput-object v15, v0, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V

    return-void
.end method

.method onSessionEnd()V
    .locals 10

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mImageSuccessCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v2

    iget-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mImageFailureCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v4

    if-eqz v0, :cond_5

    iget-wide v5, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_5

    const-string v5, "image"

    if-gtz v2, :cond_1

    if-lez v4, :cond_2

    :cond_1
    new-instance v6, Lcom/ss/android/common/applog/LogEvent;

    invoke-direct {v6}, Lcom/ss/android/common/applog/LogEvent;-><init>()V

    iput-object v5, v6, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    const-string/jumbo v7, "stats"

    iput-object v7, v6, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    int-to-long v7, v2

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->value:J

    int-to-long v7, v4

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    iget-wide v7, v0, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    iget-wide v7, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->session_id:J

    invoke-virtual {v1, v6}, Lcom/ss/android/common/applog/DBHelper;->insertEvent(Lcom/ss/android/common/applog/LogEvent;)J

    :cond_2
    iget-boolean v2, p0, Lcom/ss/android/common/applog/AppLog;->mAllowOldImageSample:Z

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    :cond_3
    iget-object v2, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ss/android/common/applog/AppLog$ImageSample;

    new-instance v6, Lcom/ss/android/common/applog/LogEvent;

    invoke-direct {v6}, Lcom/ss/android/common/applog/LogEvent;-><init>()V

    iput-object v5, v6, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    const-string/jumbo v7, "sample"

    iput-object v7, v6, Lcom/ss/android/common/applog/LogEvent;->tag:Ljava/lang/String;

    iget-object v7, v4, Lcom/ss/android/common/applog/AppLog$ImageSample;->url:Ljava/lang/String;

    iput-object v7, v6, Lcom/ss/android/common/applog/LogEvent;->label:Ljava/lang/String;

    iget v7, v4, Lcom/ss/android/common/applog/AppLog$ImageSample;->networktype:I

    int-to-long v7, v7

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->value:J

    iget-wide v7, v4, Lcom/ss/android/common/applog/AppLog$ImageSample;->time:J

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->ext_value:J

    iget-wide v7, v4, Lcom/ss/android/common/applog/AppLog$ImageSample;->timestamp:J

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->timestamp:J

    iget-wide v7, v0, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-wide v7, v6, Lcom/ss/android/common/applog/LogEvent;->session_id:J

    invoke-virtual {v1, v6}, Lcom/ss/android/common/applog/DBHelper;->insertEvent(Lcom/ss/android/common/applog/LogEvent;)J

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x5

    if-lt v3, v4, :cond_4

    :cond_5
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSamples:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method parseIntSet(Lorg/json/JSONArray;)Ljava/util/HashSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    if-lez v3, :cond_0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method parseIntSet(Ljava/util/HashSet;Lorg/json/JSONArray;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;",
            "Lorg/json/JSONArray;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    if-lez v2, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method processItem(Lcom/ss/android/common/applog/AppLog$ActionQueueItem;)V
    .locals 10

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sIsTouristMode:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sEnableEventInTouristMode:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_START:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_END:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_MISC_LOG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    if-ne v0, v1, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/ss/android/common/applog/AppLog;->mInitOk:Z

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/LogEvent;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ss/android/common/applog/LogEvent;

    if-eqz p1, :cond_2

    iget-object p1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_not_init:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_2
    return-void

    :cond_3
    sget-boolean v0, Lcom/ss/android/common/applog/AppLog;->sStopped:Z

    if-eqz v0, :cond_5

    if-eqz p1, :cond_4

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/LogEvent;

    if-eqz v0, :cond_4

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ss/android/common/applog/LogEvent;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lcom/ss/android/common/applog/LogEvent;->category:Ljava/lang/String;

    sget-object v0, Lcom/bytedance/applog/monitor/c$c;->f_stop:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_4
    return-void

    :cond_5
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->type:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, ""

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    :pswitch_1
    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateUserUniqueId(Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_2
    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->forceFlushEvent()V

    goto/16 :goto_6

    :pswitch_3
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Landroid/util/Pair;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/ss/android/deviceregister/n;

    iget-object v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    move-wide v6, v3

    :goto_0
    iget-wide v8, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    cmp-long v1, v8, v3

    if-lez v1, :cond_7

    goto :goto_1

    :cond_7
    const/4 v2, 0x0

    :goto_1
    invoke-direct {p0, v2, v6, v7, v0}, Lcom/ss/android/common/applog/AppLog;->doResetWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto/16 :goto_6

    :pswitch_4
    iget-wide v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    cmp-long v6, v0, v3

    if-lez v6, :cond_8

    goto :goto_2

    :cond_8
    const/4 v2, 0x0

    :goto_2
    invoke-direct {p0, v2}, Lcom/ss/android/common/applog/AppLog;->doClearWhenSwitchChildMode(Z)V

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto/16 :goto_6

    :pswitch_5
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateAppLanguageAndRegion(Lorg/json/JSONObject;)V

    goto/16 :goto_6

    :pswitch_6
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateGoogleAID(Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_7
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateDid(Lorg/json/JSONObject;)V

    goto/16 :goto_6

    :pswitch_8
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Landroid/os/Bundle;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/Bundle;

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateCustomerHeader(Landroid/os/Bundle;)V

    goto/16 :goto_6

    :pswitch_9
    iget-wide v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    cmp-long v2, v0, v3

    if-lez v2, :cond_d

    iget-wide v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {p0, v0, v1}, Lcom/ss/android/common/applog/AppLog;->doSaveDnsReportTime(J)V

    goto/16 :goto_6

    :pswitch_a
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->updateUserAgentString(Ljava/lang/String;)V

    goto/16 :goto_6

    :pswitch_b
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_9

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->strArg:Ljava/lang/String;

    :try_start_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, v5}, Lcom/ss/android/common/applog/AppLog;->handleConfigUpdate(Lorg/json/JSONObject;Z)V

    :cond_9
    invoke-direct {p0, v2}, Lcom/ss/android/common/applog/AppLog;->notifyRemoteConfigUpdate(Z)V

    goto/16 :goto_6

    :pswitch_c
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/AppLog$ImageSample;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ss/android/common/applog/AppLog$ImageSample;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->handleImageSample(Lcom/ss/android/common/applog/AppLog$ImageSample;)V

    goto :goto_6

    :pswitch_d
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->strArg:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_d

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->strArg:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/ss/android/common/applog/AppLog;->doRecordMiscLog(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_6

    :pswitch_e
    iget-wide v2, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-nez v0, :cond_a

    goto :goto_4

    :cond_a
    iget-object v1, v0, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    :goto_4
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;

    move-result-object v0

    invoke-virtual {v0, v2, v3, v1}, Lcom/ss/android/common/applog/task/c;->onEnterBg(JLjava/lang/String;)V

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/LogPage;

    if-eqz v0, :cond_b

    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/ss/android/common/applog/LogPage;

    move-object v1, v0

    check-cast v1, Lcom/ss/android/common/applog/LogPage;

    iget-wide v1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {p0, v0, v1, v2}, Lcom/ss/android/common/applog/AppLog;->handlePageEnd(Lcom/ss/android/common/applog/LogPage;J)V

    :cond_b
    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->sendHeartbeat()V

    goto :goto_6

    :pswitch_f
    iget-wide v2, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    invoke-virtual {p0, v2, v3, v5}, Lcom/ss/android/common/applog/AppLog;->tryExtendSession(JZ)V

    iget-wide v2, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->arg:J

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-nez p1, :cond_c

    goto :goto_5

    :cond_c
    iget-object v1, p1, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    :goto_5
    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/common/applog/task/c;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;

    move-result-object p1

    invoke-virtual {p1, v2, v3, v1}, Lcom/ss/android/common/applog/task/c;->onExitBg(JLjava/lang/String;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->sendHeartbeat()V

    goto :goto_6

    :pswitch_10
    iget-object v0, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/ss/android/common/applog/LogEvent;

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ss/android/common/applog/AppLog$ActionQueueItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/ss/android/common/applog/LogEvent;

    move-object v0, p1

    check-cast v0, Lcom/ss/android/common/applog/LogEvent;

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->handleEvent(Lcom/ss/android/common/applog/LogEvent;)V

    :cond_d
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_0
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method sendHeartbeat()V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ss/android/common/applog/AppLog;->mHeartbeatTime:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    iput-wide v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeartbeatTime:J

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public setNewUserMode(Z)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setNewUserMode(Landroid/content/Context;Z)V

    return-void
.end method

.method stop()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mNetWorkMonitor:Lcom/bytedance/common/utility/a;

    invoke-virtual {v0}, Lcom/bytedance/common/utility/a;->onDestroy()V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mQueue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mStopFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    monitor-enter v1

    :try_start_1
    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mLogQueue:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Lcom/ss/android/common/applog/DBHelper;->closeDB()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method tryExtendSession(JZ)V
    .locals 8

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/DBHelper;->getInstance(Landroid/content/Context;)Lcom/ss/android/common/applog/DBHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    iget-boolean v1, v1, Lcom/ss/android/common/applog/LogSession;->active:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-wide v4, v1, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    sub-long v4, p1, v4

    iget-wide v6, p0, Lcom/ss/android/common/applog/AppLog;->mSessionInterval:J

    cmp-long v1, v4, v6

    if-gez v1, :cond_2

    :cond_0
    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iget-boolean v1, v1, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-eqz v1, :cond_1

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_4

    if-nez p3, :cond_3

    iget-object p3, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iput-boolean v3, p3, Lcom/ss/android/common/applog/LogSession;->active:Z

    iget-object p3, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iput-wide p1, p3, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    :cond_3
    return-void

    :cond_4
    invoke-virtual {p0}, Lcom/ss/android/common/applog/AppLog;->onSessionEnd()V

    iget-object v1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    new-instance v4, Lcom/ss/android/common/applog/LogSession;

    invoke-direct {v4}, Lcom/ss/android/common/applog/LogSession;-><init>()V

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->genSession()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    iput-wide p1, v4, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->resetEventIndex()V

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mGlobalEventIndexMatrix:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide p1

    iput-wide p1, v4, Lcom/ss/android/common/applog/LogSession;->eventIndex:J

    iget-wide p1, v4, Lcom/ss/android/common/applog/LogSession;->timestamp:J

    iput-wide p1, v4, Lcom/ss/android/common/applog/LogSession;->pausetime:J

    iput v2, v4, Lcom/ss/android/common/applog/LogSession;->duration:I

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lcom/ss/android/common/applog/LogSession;->app_version:Ljava/lang/String;

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionCode()I

    move-result p1

    iput p1, v4, Lcom/ss/android/common/applog/LogSession;->version_code:I

    iput-boolean p3, v4, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez p3, :cond_5

    iput-boolean v3, v4, Lcom/ss/android/common/applog/LogSession;->active:Z

    :cond_5
    invoke-virtual {v0, v4}, Lcom/ss/android/common/applog/DBHelper;->insertSession(Lcom/ss/android/common/applog/LogSession;)J

    move-result-wide p1

    const-wide/16 v2, 0x0

    cmp-long p3, p1, v2

    if-lez p3, :cond_6

    iput-wide p1, v4, Lcom/ss/android/common/applog/LogSession;->id:J

    iput-object v4, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "start new session "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v4, Lcom/ss/android/common/applog/LogSession;->value:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->notifySessionStart(J)V

    goto :goto_2

    :cond_6
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    :goto_2
    if-nez v1, :cond_7

    iget-object p1, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz p1, :cond_a

    :cond_7
    new-instance p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;

    invoke-direct {p1}, Lcom/ss/android/common/applog/LogQueueSwitchSession;-><init>()V

    iput-object v1, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->old:Lcom/ss/android/common/applog/LogSession;

    sget p2, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    if-gtz p2, :cond_8

    const/4 p2, 0x6

    sput p2, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    :cond_8
    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    if-eqz p2, :cond_9

    iget-boolean p2, p2, Lcom/ss/android/common/applog/LogSession;->non_page:Z

    if-nez p2, :cond_9

    iget-object p2, p0, Lcom/ss/android/common/applog/AppLog;->mSession:Lcom/ss/android/common/applog/LogSession;

    iput-object p2, p1, Lcom/ss/android/common/applog/LogQueueSwitchSession;->launch_session:Lcom/ss/android/common/applog/LogSession;

    :cond_9
    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/AppLog;->enqueue(Lcom/ss/android/common/applog/LogQueueItem;)V

    :cond_a
    return-void
.end method

.method trySetupLogReaper()Z
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mHeader:Lorg/json/JSONObject;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mHasSetup:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mSetupOk:Z

    monitor-exit v0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/ss/android/common/applog/AppLog;->setupLogReaper()Z

    move-result v1

    iput-boolean v1, p0, Lcom/ss/android/common/applog/AppLog;->mSetupOk:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/ss/android/common/applog/AppLog;->mHasSetup:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method tryUpdateConfig(ZZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/ss/android/common/applog/AppLog;->tryUpdateConfig(ZZZ)V

    return-void
.end method

.method updateConfig(Ljava/lang/String;ZJ)Z
    .locals 8

    sget-object v0, Lcom/ss/android/common/applog/AppLog;->sIsConfigThread:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->doUpdateConfig(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ss/android/common/applog/AppLog;->sConfigStartTime:J

    const-wide/16 v4, 0x0

    cmp-long p2, v2, v4

    if-lez p2, :cond_0

    sget-object p2, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->total_success:Lcom/bytedance/applog/monitor/c$c;

    sget-wide v6, Lcom/ss/android/common/applog/AppLog;->sConfigStartTime:J

    sub-long v6, v0, v6

    invoke-static {p2, v2, v6, v7}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    sput-wide v4, Lcom/ss/android/common/applog/AppLog;->sConfigStartTime:J

    :cond_0
    sget-object p2, Lcom/bytedance/applog/monitor/c$a;->config:Lcom/bytedance/applog/monitor/c$a;

    sget-object v2, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    sub-long/2addr v0, p3

    invoke-static {p2, v2, v0, v1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    :cond_1
    sget-object p2, Lcom/ss/android/common/applog/AppLog;->sLogConfigLock:Ljava/lang/Object;

    monitor-enter p2

    const/4 p3, 0x0

    :try_start_0
    iput-boolean p3, p0, Lcom/ss/android/common/applog/AppLog;->mLoadingOnlineConfig:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sget-object p2, Lcom/ss/android/common/applog/AppLog;->sIsConfigThread:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    if-nez p1, :cond_2

    invoke-direct {p0, p3}, Lcom/ss/android/common/applog/AppLog;->notifyRemoteConfigUpdate(Z)V

    :cond_2
    return p1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method updateUserAgentString(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AppLog;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/ss/android/deviceregister/base/e;->setUserAgent(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

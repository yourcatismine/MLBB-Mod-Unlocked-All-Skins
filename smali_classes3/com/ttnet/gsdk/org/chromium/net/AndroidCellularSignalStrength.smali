.class public Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;
.super Ljava/lang/Object;
.source "AndroidCellularSignalStrength.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "net::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "AndroidCellularSignalStrength"

.field private static sInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;


# instance fields
.field private mCellStateListener:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;

.field private volatile mSignalLevel:I

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mSignalLevel:I

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;-><init>(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$1;)V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mCellStateListener:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ThreadUtils;->assertOnBackgroundThread()V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mCellStateListener:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;

    invoke-direct {p0, v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->register(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;)V

    :cond_1
    return-void
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;)I
    .locals 0

    iget p0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mSignalLevel:I

    return p0
.end method

.method static synthetic access$102(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;I)I
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mSignalLevel:I

    return p1
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    return-object v0
.end method

.method private static getSignalStrengthLevel()I
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    move-result-object v0

    iget v0, v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mSignalLevel:I

    return v0
.end method

.method public static init()Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    :cond_0
    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    return-object v0
.end method

.method private register(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;)V
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/16 v1, 0x100

    invoke-virtual {v0, p1, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    return-void
.end method

.method private unregister(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;)V
    .locals 2

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mSignalLevel:I

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    return-void
.end method

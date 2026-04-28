.class final Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;
.super Ljava/lang/Object;
.source "AndroidNetworkLibraryJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;


# static fields
.field public static final TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
            "Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;",
            ">;"
        }
    .end annotation
.end field

.field private static testInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni$1;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;->TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;)Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;

    return-object p0
.end method

.method public static get()Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibrary$Natives;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->REQUIRE_MOCK:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No mock found for the native implementation for com.ttnet.gsdk.org.chromium.net.AndroidNetworkLibrary.Natives. The current configuration requires all native implementations to have a mock instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/NativeLibraryLoadedStatus;->checkLoaded(Z)V

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidNetworkLibraryJni;-><init>()V

    return-object v0
.end method


# virtual methods
.method public onCellularAlwaysUp(Z)V
    .locals 0

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_AndroidNetworkLibrary_onCellularAlwaysUp(Z)V

    return-void
.end method

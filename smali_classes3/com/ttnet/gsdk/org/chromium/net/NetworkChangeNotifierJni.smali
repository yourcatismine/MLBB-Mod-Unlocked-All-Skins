.class final Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;


# static fields
.field public static final TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
            "Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;",
            ">;"
        }
    .end annotation
.end field

.field private static testInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni$1;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;)Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    return-object p0
.end method

.method public static get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->REQUIRE_MOCK:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No mock found for the native implementation for com.ttnet.gsdk.org.chromium.net.NetworkChangeNotifier.Natives. The current configuration requires all native implementations to have a mock instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/NativeLibraryLoadedStatus;->checkLoaded(Z)V

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;-><init>()V

    return-object v0
.end method


# virtual methods
.method public notifyConnectionTypeChanged(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;IJ)V
    .locals 0

    invoke-static/range {p1 .. p6}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyConnectionTypeChanged(JLjava/lang/Object;IJ)V

    return-void
.end method

.method public notifyMaxBandwidthChanged(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;I)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyMaxBandwidthChanged(JLjava/lang/Object;I)V

    return-void
.end method

.method public notifyOfNetworkConnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;JIZ)V
    .locals 0

    invoke-static/range {p1 .. p7}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkConnect(JLjava/lang/Object;JIZ)V

    return-void
.end method

.method public notifyOfNetworkDisconnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;JZ)V
    .locals 0

    invoke-static/range {p1 .. p6}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkDisconnect(JLjava/lang/Object;JZ)V

    return-void
.end method

.method public notifyOfNetworkSoonToDisconnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;J)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p5}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyOfNetworkSoonToDisconnect(JLjava/lang/Object;J)V

    return-void
.end method

.method public notifyPurgeActiveNetworkList(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;[J)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_net_NetworkChangeNotifier_notifyPurgeActiveNetworkList(JLjava/lang/Object;[J)V

    return-void
.end method

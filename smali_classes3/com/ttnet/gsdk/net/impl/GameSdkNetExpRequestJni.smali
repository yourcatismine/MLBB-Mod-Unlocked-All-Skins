.class final Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;
.super Ljava/lang/Object;
.source "GameSdkNetExpRequestJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;


# static fields
.field public static final TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
            "Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;",
            ">;"
        }
    .end annotation
.end field

.field private static testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni$1;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;)Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    return-object p0
.end method

.method public static get()Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->REQUIRE_MOCK:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No mock found for the native implementation for com.ttnet.gsdk.net.impl.GameSdkNetExpRequest.Natives. The current configuration requires all native implementations to have a mock instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/NativeLibraryLoadedStatus;->checkLoaded(Z)V

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;

    invoke-direct {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;-><init>()V

    return-object v0
.end method


# virtual methods
.method public createRequestAdapter(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;JI[Ljava/lang/String;III)J
    .locals 0

    invoke-static/range {p1 .. p8}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_createRequestAdapter(Ljava/lang/Object;JI[Ljava/lang/String;III)J

    move-result-wide p1

    return-wide p1
.end method

.method public destroy(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_destroy(JLjava/lang/Object;)V

    return-void
.end method

.method public doExtraCommand(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p5}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_doExtraCommand(JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public start(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkNetExpRequest_start(JLjava/lang/Object;)V

    return-void
.end method

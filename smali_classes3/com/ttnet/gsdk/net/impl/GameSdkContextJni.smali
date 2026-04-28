.class final Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;
.super Ljava/lang/Object;
.source "GameSdkContextJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;


# static fields
.field public static final TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
            "Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;",
            ">;"
        }
    .end annotation
.end field

.field private static testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni$1;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;)Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    return-object p0
.end method

.method public static get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->testInstance:Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->REQUIRE_MOCK:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No mock found for the native implementation for com.ttnet.gsdk.net.impl.GameSdkContext.Natives. The current configuration requires all native implementations to have a mock instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/NativeLibraryLoadedStatus;->checkLoaded(Z)V

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;

    invoke-direct {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;-><init>()V

    return-object v0
.end method


# virtual methods
.method public createGameSdkContextAdapter(J)J
    .locals 0

    invoke-static {p1, p2}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_createGameSdkContextAdapter(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public createGameSdkContextConfig(ZLjava/lang/String;I)J
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_createGameSdkContextConfig(ZLjava/lang/String;I)J

    move-result-wide p1

    return-wide p1
.end method

.method public destroy(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_destroy(JLjava/lang/Object;)V

    return-void
.end method

.method public initRequestContextOnInitThread(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_initRequestContextOnInitThread(JLjava/lang/Object;)V

    return-void
.end method

.method public reportNetDiagnosisUserLog(JLcom/ttnet/gsdk/net/impl/GameSdkContext;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_reportNetDiagnosisUserLog(JLjava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public setGetDomainDefaultJSON(JLjava/lang/String;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_setGetDomainDefaultJSON(JLjava/lang/String;)V

    return-void
.end method

.method public setMinLogLevel(I)I
    .locals 0

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_net_impl_GameSdkContext_setMinLogLevel(I)I

    move-result p1

    return p1
.end method

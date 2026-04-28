.class Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni$1;
.super Ljava/lang/Object;
.source "NetworkChangeNotifierJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
        "Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setInstanceForTesting(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;)V
    .locals 1

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->access$002(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;)Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Tried to set a JNI mock when mocks aren\'t enabled!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic setInstanceForTesting(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni$1;->setInstanceForTesting(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;)V

    return-void
.end method

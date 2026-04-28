.class final Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;
.super Ljava/lang/Object;
.source "PostTaskJni.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;


# static fields
.field public static final TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker<",
            "Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;",
            ">;"
        }
    .end annotation
.end field

.field private static testInstance:Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni$1;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni$1;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;->TEST_HOOKS:Lcom/ttnet/gsdk/org/chromium/base/JniStaticTestMocker;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;)Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;

    return-object p0
.end method

.method public static get()Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->TESTING_ENABLED:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;->testInstance:Lcom/ttnet/gsdk/org/chromium/base/task/PostTask$Natives;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->REQUIRE_MOCK:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No mock found for the native implementation for com.ttnet.gsdk.org.chromium.base.task.PostTask.Natives. The current configuration requires all native implementations to have a mock instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/NativeLibraryLoadedStatus;->checkLoaded(Z)V

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/task/PostTaskJni;-><init>()V

    return-object v0
.end method


# virtual methods
.method public postDelayedTask(IZZB[BLjava/lang/Runnable;J)V
    .locals 0

    invoke-static/range {p1 .. p8}, Lcom/ttnet/gsdk/org/chromium/base/natives/GEN_JNI;->com_ttnet_gsdk_org_chromium_base_task_PostTask_postDelayedTask(IZZB[BLjava/lang/Object;J)V

    return-void
.end method

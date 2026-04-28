.class public final Lperfsight/pp/h$a;
.super Ljava/lang/Object;
.source "MessageLoop.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lperfsight/pp/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/MessageLoop$Companion;",
        "",
        "()V",
        "scheduler",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "getScheduler",
        "()Ljava/util/concurrent/ScheduledExecutorService;",
        "setScheduler",
        "(Ljava/util/concurrent/ScheduledExecutorService;)V",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lperfsight/pp/h$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/concurrent/ScheduledExecutorService;
    .locals 1

    invoke-static {}, Lperfsight/pp/h;->a()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    return-object v0
.end method

.method public final a(Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    invoke-static {p1}, Lperfsight/pp/h;->a(Ljava/util/concurrent/ScheduledExecutorService;)V

    return-void
.end method

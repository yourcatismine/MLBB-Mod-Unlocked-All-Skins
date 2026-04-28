.class public final Lperfsight/pp/h$b;
.super Ljava/lang/Object;
.source "MessageLoop.kt"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lperfsight/pp/h;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/bytedance/ttgame/perfsight/core/MessageLoop$start$1",
        "Landroid/os/Handler$Callback;",
        "handleMessage",
        "",
        "msg",
        "Landroid/os/Message;",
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
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/4 p1, 0x5

    if-eq v0, p1, :cond_1

    const/16 p1, 0x64

    if-eq v0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {p1}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object p1

    invoke-virtual {p1}, Lperfsight/pp/i;->h()V

    return v1

    :cond_1
    sget-object p1, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {p1}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object p1

    invoke-virtual {p1}, Lperfsight/pp/i;->g()V

    return v1

    :cond_2
    sget-object v0, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {v0}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object v0

    invoke-virtual {v0, p1}, Lperfsight/pp/i;->c(Landroid/os/Message;)V

    return v1

    :cond_3
    sget-object v0, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {v0}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object v0

    invoke-virtual {v0, p1}, Lperfsight/pp/i;->b(Landroid/os/Message;)V

    return v1

    :cond_4
    sget-object v0, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {v0}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object v0

    invoke-virtual {v0, p1}, Lperfsight/pp/i;->a(Landroid/os/Message;)V

    return v1

    :cond_5
    sget-object p1, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {p1}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object p1

    invoke-virtual {p1}, Lperfsight/pp/i;->f()V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

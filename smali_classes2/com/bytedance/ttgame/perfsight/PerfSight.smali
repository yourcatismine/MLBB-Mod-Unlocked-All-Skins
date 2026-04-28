.class public abstract Lcom/bytedance/ttgame/perfsight/PerfSight;
.super Ljava/lang/Object;
.source "PerfSight.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/IPerfSight;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\'\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/PerfSight;",
        "Lcom/bytedance/ttgame/perfsight/IPerfSight;",
        "()V",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final instance()Lcom/bytedance/ttgame/perfsight/PerfSight;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    return-object v0
.end method

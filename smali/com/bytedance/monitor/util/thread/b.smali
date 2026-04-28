.class public final enum Lcom/bytedance/monitor/util/thread/b;
.super Ljava/lang/Enum;
.source "AsyncTaskType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/monitor/util/thread/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum IO:Lcom/bytedance/monitor/util/thread/b;

.field public static final enum LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

.field public static final enum TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

.field private static final synthetic a:[Lcom/bytedance/monitor/util/thread/b;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/bytedance/monitor/util/thread/b;

    const-string v1, "IO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/monitor/util/thread/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/monitor/util/thread/b;->IO:Lcom/bytedance/monitor/util/thread/b;

    new-instance v1, Lcom/bytedance/monitor/util/thread/b;

    const-string v3, "TIME_SENSITIVE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/monitor/util/thread/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    new-instance v3, Lcom/bytedance/monitor/util/thread/b;

    const-string v5, "LIGHT_WEIGHT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/monitor/util/thread/b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/monitor/util/thread/b;->LIGHT_WEIGHT:Lcom/bytedance/monitor/util/thread/b;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/bytedance/monitor/util/thread/b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/bytedance/monitor/util/thread/b;->a:[Lcom/bytedance/monitor/util/thread/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    const-class v0, Lcom/bytedance/monitor/util/thread/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/monitor/util/thread/b;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->a:[Lcom/bytedance/monitor/util/thread/b;

    invoke-virtual {v0}, [Lcom/bytedance/monitor/util/thread/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.class final enum Lcom/bytedance/apm/launch/evil/d$a;
.super Ljava/lang/Enum;
.source "LaunchSleepDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/launch/evil/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/apm/launch/evil/d$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DISK_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

.field public static final enum NONE:Lcom/bytedance/apm/launch/evil/d$a;

.field public static final enum NOT_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

.field public static final enum SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

.field private static final synthetic a:[Lcom/bytedance/apm/launch/evil/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/bytedance/apm/launch/evil/d$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/launch/evil/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/apm/launch/evil/d$a;->NONE:Lcom/bytedance/apm/launch/evil/d$a;

    new-instance v1, Lcom/bytedance/apm/launch/evil/d$a;

    const-string v3, "SLEEP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/apm/launch/evil/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/apm/launch/evil/d$a;->SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    new-instance v3, Lcom/bytedance/apm/launch/evil/d$a;

    const-string v5, "NOT_SLEEP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/apm/launch/evil/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/apm/launch/evil/d$a;->NOT_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    new-instance v5, Lcom/bytedance/apm/launch/evil/d$a;

    const-string v7, "DISK_SLEEP"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/apm/launch/evil/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/apm/launch/evil/d$a;->DISK_SLEEP:Lcom/bytedance/apm/launch/evil/d$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/bytedance/apm/launch/evil/d$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/bytedance/apm/launch/evil/d$a;->a:[Lcom/bytedance/apm/launch/evil/d$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/apm/launch/evil/d$a;
    .locals 1

    const-class v0, Lcom/bytedance/apm/launch/evil/d$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/launch/evil/d$a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/apm/launch/evil/d$a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/launch/evil/d$a;->a:[Lcom/bytedance/apm/launch/evil/d$a;

    invoke-virtual {v0}, [Lcom/bytedance/apm/launch/evil/d$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/apm/launch/evil/d$a;

    return-object v0
.end method

.class public final enum Lcom/bytedance/apm/launch/a;
.super Ljava/lang/Enum;
.source "DefaultLaunchMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/apm/launch/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CLOD_LAUNCH:Lcom/bytedance/apm/launch/a;

.field public static final enum HOT_LAUNCH:Lcom/bytedance/apm/launch/a;

.field public static final enum UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

.field public static final enum WARM_LAUNCH:Lcom/bytedance/apm/launch/a;

.field private static final synthetic a:[Lcom/bytedance/apm/launch/a;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/bytedance/apm/launch/a;

    const-string v1, "UNKNOWN_LAUNCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/launch/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    new-instance v1, Lcom/bytedance/apm/launch/a;

    const-string v3, "CLOD_LAUNCH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/apm/launch/a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/apm/launch/a;->CLOD_LAUNCH:Lcom/bytedance/apm/launch/a;

    new-instance v3, Lcom/bytedance/apm/launch/a;

    const-string v5, "WARM_LAUNCH"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/apm/launch/a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/apm/launch/a;->WARM_LAUNCH:Lcom/bytedance/apm/launch/a;

    new-instance v5, Lcom/bytedance/apm/launch/a;

    const-string v7, "HOT_LAUNCH"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/apm/launch/a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/apm/launch/a;->HOT_LAUNCH:Lcom/bytedance/apm/launch/a;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/bytedance/apm/launch/a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/bytedance/apm/launch/a;->a:[Lcom/bytedance/apm/launch/a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/apm/launch/a;
    .locals 1

    const-class v0, Lcom/bytedance/apm/launch/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/launch/a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/apm/launch/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/launch/a;->a:[Lcom/bytedance/apm/launch/a;

    invoke-virtual {v0}, [Lcom/bytedance/apm/launch/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/apm/launch/a;

    return-object v0
.end method

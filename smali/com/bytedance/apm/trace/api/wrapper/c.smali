.class public final enum Lcom/bytedance/apm/trace/api/wrapper/c;
.super Ljava/lang/Enum;
.source "TracingWrapperMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/apm/trace/api/wrapper/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum PARALLEL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

.field public static final enum SERIAL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

.field private static final synthetic a:[Lcom/bytedance/apm/trace/api/wrapper/c;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/bytedance/apm/trace/api/wrapper/c;

    const-string v1, "PARALLEL_WRAPPER_MODE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/trace/api/wrapper/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/apm/trace/api/wrapper/c;->PARALLEL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

    new-instance v1, Lcom/bytedance/apm/trace/api/wrapper/c;

    const-string v3, "SERIAL_WRAPPER_MODE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/apm/trace/api/wrapper/c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/apm/trace/api/wrapper/c;->SERIAL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/bytedance/apm/trace/api/wrapper/c;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/bytedance/apm/trace/api/wrapper/c;->a:[Lcom/bytedance/apm/trace/api/wrapper/c;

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

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/apm/trace/api/wrapper/c;
    .locals 1

    const-class v0, Lcom/bytedance/apm/trace/api/wrapper/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm/trace/api/wrapper/c;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/apm/trace/api/wrapper/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/api/wrapper/c;->a:[Lcom/bytedance/apm/trace/api/wrapper/c;

    invoke-virtual {v0}, [Lcom/bytedance/apm/trace/api/wrapper/c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/apm/trace/api/wrapper/c;

    return-object v0
.end method

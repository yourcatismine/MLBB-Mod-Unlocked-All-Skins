.class synthetic Lcom/bytedance/apm/trace/api/wrapper/b$1;
.super Ljava/lang/Object;
.source "TracingWrapperFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/trace/api/wrapper/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/trace/api/wrapper/c;->values()[Lcom/bytedance/apm/trace/api/wrapper/c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/bytedance/apm/trace/api/wrapper/b$1;->a:[I

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/trace/api/wrapper/c;->PARALLEL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/api/wrapper/c;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/bytedance/apm/trace/api/wrapper/b$1;->a:[I

    sget-object v1, Lcom/bytedance/apm/trace/api/wrapper/c;->SERIAL_WRAPPER_MODE:Lcom/bytedance/apm/trace/api/wrapper/c;

    invoke-virtual {v1}, Lcom/bytedance/apm/trace/api/wrapper/c;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

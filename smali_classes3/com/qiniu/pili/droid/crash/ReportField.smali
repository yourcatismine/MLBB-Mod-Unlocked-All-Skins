.class public final enum Lcom/qiniu/pili/droid/crash/ReportField;
.super Ljava/lang/Enum;
.source "ReportField.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/crash/ReportField;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum app_name:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum app_version:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum build_id:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum bundle_id:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum code:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum crash_time:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum crash_version:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum device_id:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum dropbox:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum exception_location:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum exception_name:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum fault_addr:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum gl_version:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum java_stacktrace:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum logcat:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum native_backtrace:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum native_stack:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum os_platform:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum os_version:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum phone_model:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum sdk_version:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum signal:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum so_name:Lcom/qiniu/pili/droid/crash/ReportField;

.field public static final enum thread_name:Lcom/qiniu/pili/droid/crash/ReportField;


# direct methods
.method static constructor <clinit>()V
    .locals 27

    new-instance v0, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v1, "crash_time"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->crash_time:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v1, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v3, "phone_model"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/crash/ReportField;->phone_model:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v3, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v5, "os_platform"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/pili/droid/crash/ReportField;->os_platform:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v5, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v7, "os_version"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/qiniu/pili/droid/crash/ReportField;->os_version:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v7, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string/jumbo v9, "sdk_version"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/qiniu/pili/droid/crash/ReportField;->sdk_version:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v9, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v11, "bundle_id"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/qiniu/pili/droid/crash/ReportField;->bundle_id:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v11, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v13, "app_name"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/qiniu/pili/droid/crash/ReportField;->app_name:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v13, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v15, "app_version"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/qiniu/pili/droid/crash/ReportField;->app_version:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v15, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v14, "device_id"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/qiniu/pili/droid/crash/ReportField;->device_id:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v14, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v12, "gl_version"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/qiniu/pili/droid/crash/ReportField;->gl_version:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v12, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v10, "crash_version"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/qiniu/pili/droid/crash/ReportField;->crash_version:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v10, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v8, "crash_type"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/qiniu/pili/droid/crash/ReportField;->crash_type:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v8, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v6, "exception_name"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/qiniu/pili/droid/crash/ReportField;->exception_name:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v6, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v4, "exception_location"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/qiniu/pili/droid/crash/ReportField;->exception_location:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v4, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string/jumbo v2, "so_name"

    move-object/from16 v16, v6

    const/16 v6, 0xe

    invoke-direct {v4, v2, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/qiniu/pili/droid/crash/ReportField;->so_name:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v2, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v6, "build_id"

    move-object/from16 v17, v4

    const/16 v4, 0xf

    invoke-direct {v2, v6, v4}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->build_id:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v6, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v4, "java_stacktrace"

    move-object/from16 v18, v2

    const/16 v2, 0x10

    invoke-direct {v6, v4, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/qiniu/pili/droid/crash/ReportField;->java_stacktrace:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v4, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v2, "native_stack"

    move-object/from16 v19, v6

    const/16 v6, 0x11

    invoke-direct {v4, v2, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/qiniu/pili/droid/crash/ReportField;->native_stack:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v2, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v6, "native_backtrace"

    move-object/from16 v20, v4

    const/16 v4, 0x12

    invoke-direct {v2, v6, v4}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->native_backtrace:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v6, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v4, "logcat"

    move-object/from16 v21, v2

    const/16 v2, 0x13

    invoke-direct {v6, v4, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/qiniu/pili/droid/crash/ReportField;->logcat:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v4, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v2, "dropbox"

    move-object/from16 v22, v6

    const/16 v6, 0x14

    invoke-direct {v4, v2, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/qiniu/pili/droid/crash/ReportField;->dropbox:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v2, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string/jumbo v6, "thread_name"

    move-object/from16 v23, v4

    const/16 v4, 0x15

    invoke-direct {v2, v6, v4}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->thread_name:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v6, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string/jumbo v4, "signal"

    move-object/from16 v24, v2

    const/16 v2, 0x16

    invoke-direct {v6, v4, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/qiniu/pili/droid/crash/ReportField;->signal:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v2, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v4, "code"

    move-object/from16 v25, v6

    const/16 v6, 0x17

    invoke-direct {v2, v4, v6}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->code:Lcom/qiniu/pili/droid/crash/ReportField;

    new-instance v4, Lcom/qiniu/pili/droid/crash/ReportField;

    const-string v6, "fault_addr"

    move-object/from16 v26, v2

    const/16 v2, 0x18

    invoke-direct {v4, v6, v2}, Lcom/qiniu/pili/droid/crash/ReportField;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/qiniu/pili/droid/crash/ReportField;->fault_addr:Lcom/qiniu/pili/droid/crash/ReportField;

    const/16 v2, 0x19

    new-array v2, v2, [Lcom/qiniu/pili/droid/crash/ReportField;

    const/4 v6, 0x0

    aput-object v0, v2, v6

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v5, v2, v0

    const/4 v0, 0x4

    aput-object v7, v2, v0

    const/4 v0, 0x5

    aput-object v9, v2, v0

    const/4 v0, 0x6

    aput-object v11, v2, v0

    const/4 v0, 0x7

    aput-object v13, v2, v0

    const/16 v0, 0x8

    aput-object v15, v2, v0

    const/16 v0, 0x9

    aput-object v14, v2, v0

    const/16 v0, 0xa

    aput-object v12, v2, v0

    const/16 v0, 0xb

    aput-object v10, v2, v0

    const/16 v0, 0xc

    aput-object v8, v2, v0

    const/16 v0, 0xd

    aput-object v16, v2, v0

    const/16 v0, 0xe

    aput-object v17, v2, v0

    const/16 v0, 0xf

    aput-object v18, v2, v0

    const/16 v0, 0x10

    aput-object v19, v2, v0

    const/16 v0, 0x11

    aput-object v20, v2, v0

    const/16 v0, 0x12

    aput-object v21, v2, v0

    const/16 v0, 0x13

    aput-object v22, v2, v0

    const/16 v0, 0x14

    aput-object v23, v2, v0

    const/16 v0, 0x15

    aput-object v24, v2, v0

    const/16 v0, 0x16

    aput-object v25, v2, v0

    const/16 v0, 0x17

    aput-object v26, v2, v0

    const/16 v0, 0x18

    aput-object v4, v2, v0

    sput-object v2, Lcom/qiniu/pili/droid/crash/ReportField;->$VALUES:[Lcom/qiniu/pili/droid/crash/ReportField;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/ReportField;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/crash/ReportField;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/crash/ReportField;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/crash/ReportField;->$VALUES:[Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/crash/ReportField;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/crash/ReportField;

    return-object v0
.end method

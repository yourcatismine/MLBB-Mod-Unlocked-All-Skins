.class final enum Lcom/ss/android/common/applog/AppLog$ActionQueueType;
.super Ljava/lang/Enum;
.source "AppLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/AppLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ActionQueueType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/android/common/applog/AppLog$ActionQueueType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum API_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum CLEAR_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum CONFIG_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum CUSTOMER_HEADER_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum DEVICE_ID_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum FLUSH_EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum IMAGE_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum PAGE_END:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum PAGE_START:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum RESET_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum SAVE_ANR_TAG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum SAVE_DNS_REPORT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum SAVE_MISC_LOG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum UA_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum UPDATE_APP_LANGUAGE_REGION:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum UPDATE_GOOGLE_AID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

.field public static final enum UPDATE_USER_UNIQUE_ID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;


# instance fields
.field final nativeInt:I


# direct methods
.method static constructor <clinit>()V
    .locals 21

    new-instance v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v1, "PAGE_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_START:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v3, "PAGE_END"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_END:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v3, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v5, "EVENT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v5, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v7, "IMAGE_SAMPLE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->IMAGE_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v7, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v9, "CONFIG_UPDATE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CONFIG_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v9, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v11, "API_SAMPLE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->API_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v11, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v13, "UA_UPDATE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UA_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v13, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v15, "SAVE_ANR_TAG"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_ANR_TAG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v15, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v14, "SAVE_DNS_REPORT"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12, v12}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_DNS_REPORT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v14, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v12, "SAVE_MISC_LOG"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10, v10}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_MISC_LOG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v12, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v10, "DEVICE_ID_UPDATE"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8, v8}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->DEVICE_ID_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v10, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v8, "CUSTOMER_HEADER_UPDATE"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6, v6}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CUSTOMER_HEADER_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v8, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v6, "UPDATE_GOOGLE_AID"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4, v4}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_GOOGLE_AID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v6, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v4, "UPDATE_APP_LANGUAGE_REGION"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_APP_LANGUAGE_REGION:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v4, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v2, "CLEAR_WHEN_SWITCH_CHILD_MODE"

    move-object/from16 v17, v6

    const/16 v6, 0xe

    invoke-direct {v4, v2, v6, v6}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CLEAR_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v6, "RESET_WHEN_SWITCH_CHILD_MODE"

    move-object/from16 v18, v4

    const/16 v4, 0xf

    invoke-direct {v2, v6, v4, v4}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->RESET_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v6, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v4, "FLUSH_EVENT"

    move-object/from16 v19, v2

    const/16 v2, 0x10

    invoke-direct {v6, v4, v2, v2}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->FLUSH_EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    new-instance v4, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const-string v2, "UPDATE_USER_UNIQUE_ID"

    move-object/from16 v20, v6

    const/16 v6, 0x11

    invoke-direct {v4, v2, v6, v6}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_USER_UNIQUE_ID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const/16 v2, 0x12

    new-array v2, v2, [Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    const/16 v16, 0x0

    aput-object v0, v2, v16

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

    aput-object v17, v2, v0

    const/16 v0, 0xe

    aput-object v18, v2, v0

    const/16 v0, 0xf

    aput-object v19, v2, v0

    const/16 v0, 0x10

    aput-object v20, v2, v0

    aput-object v4, v2, v6

    sput-object v2, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->$VALUES:[Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->nativeInt:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/android/common/applog/AppLog$ActionQueueType;
    .locals 1

    const-class v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    return-object p0
.end method

.method public static values()[Lcom/ss/android/common/applog/AppLog$ActionQueueType;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->$VALUES:[Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v0}, [Lcom/ss/android/common/applog/AppLog$ActionQueueType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    return-object v0
.end method

.class synthetic Lcom/ss/android/common/applog/AppLog$4;
.super Ljava/lang/Object;
.source "AppLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/AppLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->values()[Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_START:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->PAGE_END:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_MISC_LOG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->IMAGE_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->API_SAMPLE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CONFIG_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UA_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_ANR_TAG:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->SAVE_DNS_REPORT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CUSTOMER_HEADER_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->DEVICE_ID_UPDATE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_GOOGLE_AID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_APP_LANGUAGE_REGION:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->CLEAR_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->RESET_WHEN_SWITCH_CHILD_MODE:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    :try_start_10
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->FLUSH_EVENT:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    :try_start_11
    sget-object v0, Lcom/ss/android/common/applog/AppLog$4;->$SwitchMap$com$ss$android$common$applog$AppLog$ActionQueueType:[I

    sget-object v1, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->UPDATE_USER_UNIQUE_ID:Lcom/ss/android/common/applog/AppLog$ActionQueueType;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/AppLog$ActionQueueType;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    return-void
.end method

.class synthetic Lcom/ss/bytertc/engine/RTCRoom$1;
.super Ljava/lang/Object;
.source "RTCRoom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCRoom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

.field static final synthetic $SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->values()[Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v2}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    sget-object v3, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$PauseResumeControlMediaType:[I

    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->RTC_PAUSE_RESUME_CONTROL_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$PauseResumeControlMediaType;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->values()[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    :try_start_3
    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_NONE:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const/4 v3, 0x4

    :try_start_6
    sget-object v4, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$SubscribeMediaType:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->values()[Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    :try_start_7
    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->CLIENT_ROLE_SILENT_AUDIENCE:Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v4, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ClientRole:[I

    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->CLIENT_ROLE_BROADCASTER:Lcom/ss/bytertc/engine/RTCEngine$ClientRole;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ClientRole;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->values()[Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    :try_start_9
    sget-object v5, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_GAME:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v5}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v1, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v4, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_CLOUD_GAME:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v4}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v4

    aput v0, v1, v4
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v1, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_COMMUNICATION:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lcom/ss/bytertc/engine/RTCRoom$1;->$SwitchMap$com$ss$bytertc$engine$RTCEngine$ChannelProfile:[I

    sget-object v1, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->CHANNEL_PROFILE_LIVE_BROADCASTING:Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/RTCEngine$ChannelProfile;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method

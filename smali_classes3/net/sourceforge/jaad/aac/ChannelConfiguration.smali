.class public final Lnet/sourceforge/jaad/aac/ChannelConfiguration;
.super Ljava/lang/Object;
.source "ChannelConfiguration.java"


# static fields
.field public static final CHANNEL_CONFIG_FIVE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_FIVE_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_NONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_SEVEN_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_STEREO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_STEREO_PLUS_CENTER:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_STEREO_PLUS_CENTER_PLUS_REAR_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

.field public static final CHANNEL_CONFIG_UNSUPPORTED:Lnet/sourceforge/jaad/aac/ChannelConfiguration;


# instance fields
.field private final chCount:I

.field private final descr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, -0x1

    const-string v2, "invalid"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_UNSUPPORTED:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x0

    const-string v2, "No channel"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_NONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x1

    const-string v2, "Mono"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x2

    const-string v2, "Stereo"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x3

    const-string v2, "Stereo+Center"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x4

    const-string v2, "Stereo+Center+Rear"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER_PLUS_REAR_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x5

    const-string v2, "Five channels"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/4 v1, 0x6

    const-string v2, "Five channels+LF"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    new-instance v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    const/16 v1, 0x8

    const-string v2, "Seven channels+LF"

    invoke-direct {v0, v1, v2}, Lnet/sourceforge/jaad/aac/ChannelConfiguration;-><init>(ILjava/lang/String;)V

    sput-object v0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_SEVEN_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->chCount:I

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->descr:Ljava/lang/String;

    return-void
.end method

.method public static forInt(I)Lnet/sourceforge/jaad/aac/ChannelConfiguration;
    .locals 0

    packed-switch p0, :pswitch_data_0

    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_UNSUPPORTED:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_0
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_SEVEN_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_1
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE_PLUS_ONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_2
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_FIVE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_3
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER_PLUS_REAR_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_4
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO_PLUS_CENTER:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_5
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_6
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_MONO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    goto :goto_0

    :pswitch_7
    sget-object p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_NONE:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getChannelCount()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->chCount:I

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->descr:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->descr:Ljava/lang/String;

    return-object v0
.end method

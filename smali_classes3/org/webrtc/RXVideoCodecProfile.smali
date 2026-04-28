.class final enum Lorg/webrtc/RXVideoCodecProfile;
.super Ljava/lang/Enum;
.source "RXVideoCodecDesc.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/RXVideoCodecProfile;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ByteVC1ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ByteVC1ProfileMain10:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ByteVC1ProfileMain10HDR10:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ByteVC1ProfileMax:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ByteVC1ProfileUnknown:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ProfileBaseline:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ProfileConstrainedBaseline:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ProfileConstrainedHigh:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ProfileHigh:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

.field public static final enum Unknown:Lorg/webrtc/RXVideoCodecProfile;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lorg/webrtc/RXVideoCodecProfile;

    const-string v1, "Unknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/webrtc/RXVideoCodecProfile;->Unknown:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v1, Lorg/webrtc/RXVideoCodecProfile;

    const-string v3, "ProfileConstrainedBaseline"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/webrtc/RXVideoCodecProfile;->ProfileConstrainedBaseline:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v3, Lorg/webrtc/RXVideoCodecProfile;

    const-string v5, "ProfileBaseline"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lorg/webrtc/RXVideoCodecProfile;->ProfileBaseline:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v5, Lorg/webrtc/RXVideoCodecProfile;

    const-string v7, "ProfileMain"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lorg/webrtc/RXVideoCodecProfile;->ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v7, Lorg/webrtc/RXVideoCodecProfile;

    const-string v9, "ProfileConstrainedHigh"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lorg/webrtc/RXVideoCodecProfile;->ProfileConstrainedHigh:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v9, Lorg/webrtc/RXVideoCodecProfile;

    const-string v11, "ProfileHigh"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lorg/webrtc/RXVideoCodecProfile;->ProfileHigh:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v11, Lorg/webrtc/RXVideoCodecProfile;

    const-string v13, "ByteVC1ProfileUnknown"

    const/4 v14, 0x6

    const/16 v15, 0xa

    invoke-direct {v11, v13, v14, v15}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileUnknown:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v13, Lorg/webrtc/RXVideoCodecProfile;

    const-string v14, "ByteVC1ProfileMain"

    const/4 v12, 0x7

    const/16 v10, 0xb

    invoke-direct {v13, v14, v12, v10}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v14, Lorg/webrtc/RXVideoCodecProfile;

    const/16 v12, 0xc

    const-string v8, "ByteVC1ProfileMain10"

    const/16 v6, 0x8

    invoke-direct {v14, v8, v6, v12}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain10:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v8, Lorg/webrtc/RXVideoCodecProfile;

    const/16 v12, 0x64

    const-string v6, "ByteVC1ProfileMain10HDR10"

    const/16 v4, 0x9

    invoke-direct {v8, v6, v4, v12}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain10HDR10:Lorg/webrtc/RXVideoCodecProfile;

    new-instance v6, Lorg/webrtc/RXVideoCodecProfile;

    const-string v12, "ByteVC1ProfileMax"

    const/16 v4, 0x80

    invoke-direct {v6, v12, v15, v4}, Lorg/webrtc/RXVideoCodecProfile;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMax:Lorg/webrtc/RXVideoCodecProfile;

    new-array v4, v10, [Lorg/webrtc/RXVideoCodecProfile;

    aput-object v0, v4, v2

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v7, v4, v0

    const/4 v0, 0x5

    aput-object v9, v4, v0

    const/4 v0, 0x6

    aput-object v11, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v14, v4, v0

    const/16 v0, 0x9

    aput-object v8, v4, v0

    aput-object v6, v4, v15

    sput-object v4, Lorg/webrtc/RXVideoCodecProfile;->$VALUES:[Lorg/webrtc/RXVideoCodecProfile;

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

    iput p3, p0, Lorg/webrtc/RXVideoCodecProfile;->value:I

    return-void
.end method

.method static fromValue(I)Lorg/webrtc/RXVideoCodecProfile;
    .locals 1

    if-eqz p0, :cond_7

    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    const/4 v0, 0x2

    if-eq p0, v0, :cond_5

    const/4 v0, 0x3

    if-eq p0, v0, :cond_4

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3

    const/4 v0, 0x5

    if-eq p0, v0, :cond_2

    const/16 v0, 0x64

    if-eq p0, v0, :cond_1

    const/16 v0, 0x80

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->Unknown:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :pswitch_0
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain10:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :pswitch_1
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :pswitch_2
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileUnknown:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_0
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMax:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_1
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ByteVC1ProfileMain10HDR10:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_2
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ProfileHigh:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_3
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ProfileConstrainedHigh:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_4
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ProfileMain:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_5
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ProfileBaseline:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_6
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->ProfileConstrainedBaseline:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :cond_7
    sget-object p0, Lorg/webrtc/RXVideoCodecProfile;->Unknown:Lorg/webrtc/RXVideoCodecProfile;

    return-object p0

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/RXVideoCodecProfile;
    .locals 1

    const-class v0, Lorg/webrtc/RXVideoCodecProfile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/RXVideoCodecProfile;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/RXVideoCodecProfile;
    .locals 1

    sget-object v0, Lorg/webrtc/RXVideoCodecProfile;->$VALUES:[Lorg/webrtc/RXVideoCodecProfile;

    invoke-virtual {v0}, [Lorg/webrtc/RXVideoCodecProfile;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/RXVideoCodecProfile;

    return-object v0
.end method


# virtual methods
.method public toInt()I
    .locals 1

    iget v0, p0, Lorg/webrtc/RXVideoCodecProfile;->value:I

    return v0
.end method

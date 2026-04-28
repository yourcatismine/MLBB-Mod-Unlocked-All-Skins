.class public Lorg/webrtc/RXVideoCodecDesc;
.super Ljava/lang/Object;
.source "RXVideoCodecDesc.java"


# instance fields
.field public final profile:Lorg/webrtc/RXVideoCodecProfile;

.field public final standard:Lorg/webrtc/RXVideoCodecStandard;


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/webrtc/RXVideoCodecStandard;->fromValue(I)Lorg/webrtc/RXVideoCodecStandard;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    invoke-static {p2}, Lorg/webrtc/RXVideoCodecProfile;->fromValue(I)Lorg/webrtc/RXVideoCodecProfile;

    move-result-object p1

    iput-object p1, p0, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    return-void
.end method

.method public constructor <init>(Lorg/webrtc/RXVideoCodecStandard;Lorg/webrtc/RXVideoCodecProfile;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    iput-object p2, p0, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    return-void
.end method


# virtual methods
.method GetProfileInt()I
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    invoke-virtual {v0}, Lorg/webrtc/RXVideoCodecProfile;->toInt()I

    move-result v0

    return v0
.end method

.method GetStandardInt()I
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    invoke-virtual {v0}, Lorg/webrtc/RXVideoCodecStandard;->toInt()I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    instance-of v2, p1, Lorg/webrtc/RXVideoCodecDesc;

    if-nez v2, :cond_2

    return v0

    :cond_2
    check-cast p1, Lorg/webrtc/RXVideoCodecDesc;

    iget-object v2, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    iget-object v3, p1, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    iget-object p1, p1, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    if-ne v2, p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    invoke-virtual {v0}, Lorg/webrtc/RXVideoCodecStandard;->mimeType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getProfile()Lorg/webrtc/RXVideoCodecProfile;
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXVideoCodecDesc;->profile:Lorg/webrtc/RXVideoCodecProfile;

    return-object v0
.end method

.method getStandard()Lorg/webrtc/RXVideoCodecStandard;
    .locals 1

    iget-object v0, p0, Lorg/webrtc/RXVideoCodecDesc;->standard:Lorg/webrtc/RXVideoCodecStandard;

    return-object v0
.end method

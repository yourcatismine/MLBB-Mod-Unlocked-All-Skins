.class public Lcom/moba/unityplugin/wifidetective/NetBios;
.super Lcom/moba/unityplugin/wifidetective/UdpCommunicate;
.source "NetBios.java"


# static fields
.field private static final tag:Ljava/lang/String; = "NetBios"


# instance fields
.field private mIP:Ljava/lang/String;

.field private mPort:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mIP:Ljava/lang/String;

    const/16 p1, 0x89

    iput p1, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mPort:I

    return-void
.end method


# virtual methods
.method public getNbName()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/NetBios;->send()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/NetBios;->receive()Ljava/net/DatagramPacket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    array-length v1, v0

    const/16 v2, 0x38

    if-le v1, v2, :cond_1

    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v2, 0x1

    :goto_0
    const/16 v3, 0x10

    if-lt v2, v3, :cond_0

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/NetBios;->close()V

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    add-int/lit8 v3, v2, 0x38

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPeerIp()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mIP:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mPort:I

    return v0
.end method

.method public getSendContent()[B
    .locals 5

    const/16 v0, 0x32

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    const/4 v3, 0x2

    aput-byte v1, v0, v3

    const/4 v3, 0x3

    const/16 v4, 0x10

    aput-byte v4, v0, v3

    const/4 v3, 0x4

    aput-byte v1, v0, v3

    const/4 v3, 0x5

    aput-byte v2, v0, v3

    const/4 v3, 0x6

    aput-byte v1, v0, v3

    const/4 v3, 0x7

    aput-byte v1, v0, v3

    const/16 v3, 0x8

    aput-byte v1, v0, v3

    const/16 v3, 0x9

    aput-byte v1, v0, v3

    const/16 v3, 0xa

    aput-byte v1, v0, v3

    const/16 v3, 0xb

    aput-byte v1, v0, v3

    const/16 v3, 0xc

    const/16 v4, 0x20

    aput-byte v4, v0, v3

    const/16 v3, 0xd

    const/16 v4, 0x43

    aput-byte v4, v0, v3

    const/16 v3, 0xe

    const/16 v4, 0x4b

    aput-byte v4, v0, v3

    const/16 v3, 0xf

    :goto_0
    const/16 v4, 0x2d

    if-lt v3, v4, :cond_0

    aput-byte v1, v0, v4

    const/16 v3, 0x2e

    aput-byte v1, v0, v3

    const/16 v3, 0x2f

    const/16 v4, 0x21

    aput-byte v4, v0, v3

    const/16 v3, 0x30

    aput-byte v1, v0, v3

    const/16 v1, 0x31

    aput-byte v2, v0, v1

    return-object v0

    :cond_0
    const/16 v4, 0x41

    aput-byte v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public setIp(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mIP:Ljava/lang/String;

    return-void
.end method

.method public setPort(I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/wifidetective/NetBios;->mPort:I

    return-void
.end method

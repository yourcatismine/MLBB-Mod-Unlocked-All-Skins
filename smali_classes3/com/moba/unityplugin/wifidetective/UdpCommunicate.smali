.class public abstract Lcom/moba/unityplugin/wifidetective/UdpCommunicate;
.super Ljava/lang/Object;
.source "UdpCommunicate.java"


# instance fields
.field private mBuffer:[B

.field private mBytes:[B

.field private mUdpSocket:Ljava/net/DatagramSocket;


# direct methods
.method protected constructor <init>()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mBuffer:[B

    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mUdpSocket:Ljava/net/DatagramSocket;

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    return-void
.end method


# virtual methods
.method protected close()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mUdpSocket:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    return-void
.end method

.method public abstract getPeerIp()Ljava/lang/String;
.end method

.method public abstract getPort()I
.end method

.method public abstract getSendContent()[B
.end method

.method protected receive()Ljava/net/DatagramPacket;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mBuffer:[B

    array-length v2, v1

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mUdpSocket:Ljava/net/DatagramSocket;

    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    return-object v0
.end method

.method protected send()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->getSendContent()[B

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mBytes:[B

    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mBytes:[B

    array-length v2, v1

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->getPeerIp()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {p0}, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->getPort()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/UdpCommunicate;->mUdpSocket:Ljava/net/DatagramSocket;

    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    return-void
.end method

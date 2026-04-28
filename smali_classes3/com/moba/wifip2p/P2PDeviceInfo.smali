.class public Lcom/moba/wifip2p/P2PDeviceInfo;
.super Ljava/lang/Object;
.source "P2PDeviceInfo.java"


# instance fields
.field public bufferSize:I

.field public deviceAddress:Ljava/lang/String;

.field public deviceData:Ljava/lang/String;

.field public deviceName:Ljava/lang/String;

.field public devicePort:I

.field public isOpen5G:Z

.field public isSupport5G:Z

.field public resVersion:Ljava/lang/String;

.field public roleName:Ljava/lang/String;

.field public savePath:Ljava/lang/String;

.field public serviceIntent:Landroid/content/Intent;

.field public threadCount:I

.field public transferId:I

.field public useNewGroup:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    iput v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->roleName:Ljava/lang/String;

    iput v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->bufferSize:I

    iput v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->transferId:I

    return-void
.end method

.method public constructor <init>(ZILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->roleName:Ljava/lang/String;

    iput p2, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->threadCount:I

    iput-object p3, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    iput-boolean p6, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    iput-object p7, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    iput-object p8, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    iput p9, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->bufferSize:I

    iput p10, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->transferId:I

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1d

    if-lt p2, p3, :cond_0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "threadCount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->threadCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", resVersion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", savePath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isSupport5G: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isOpen5G: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", useNewGroup: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", deviceData: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceAddress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", devicePort: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deviceName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

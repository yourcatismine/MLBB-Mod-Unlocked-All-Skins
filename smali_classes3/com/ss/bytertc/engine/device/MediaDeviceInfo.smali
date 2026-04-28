.class public Lcom/ss/bytertc/engine/device/MediaDeviceInfo;
.super Ljava/lang/Object;
.source "MediaDeviceInfo.java"


# instance fields
.field public error:Lcom/ss/bytertc/engine/device/DeviceError;

.field public message:Ljava/lang/String;

.field public state:Lcom/ss/bytertc/engine/device/DeviceState;

.field public type:Lcom/ss/bytertc/engine/device/DeviceType;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/device/DeviceType;Lcom/ss/bytertc/engine/device/DeviceState;Lcom/ss/bytertc/engine/device/DeviceError;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->type:Lcom/ss/bytertc/engine/device/DeviceType;

    iput-object p2, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->state:Lcom/ss/bytertc/engine/device/DeviceState;

    iput-object p3, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->error:Lcom/ss/bytertc/engine/device/DeviceError;

    iput-object p4, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->type:Lcom/ss/bytertc/engine/device/DeviceType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->state:Lcom/ss/bytertc/engine/device/DeviceState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->error:Lcom/ss/bytertc/engine/device/DeviceError;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/device/MediaDeviceInfo;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

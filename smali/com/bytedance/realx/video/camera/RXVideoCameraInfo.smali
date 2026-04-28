.class public Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;
.super Ljava/lang/Object;
.source "RXVideoCameraInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;
    }
.end annotation


# static fields
.field private static final CAMERA_BACK:I = 0x1

.field private static final CAMERA_EXTERNAL:I = 0x2

.field private static final CAMERA_FRONT:I = 0x0

.field private static final CAMERA_INVALID:I = 0x3

.field private static final TAG:Ljava/lang/String; = "RXVideoCameraInfo"


# instance fields
.field private deviceInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "RXVideoCameraInfo Created..."

    const-string v1, "RXVideoCameraInfo"

    invoke-static {v1, v0}, Lcom/bytedance/realx/base/RXLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    :try_start_0
    new-instance v0, Lorg/webrtc/Camera1Enumerator;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v3, v2}, Lorg/webrtc/Camera1Enumerator;-><init>(ZZ)V

    invoke-interface {v0}, Lorg/webrtc/CameraEnumerator;->getDeviceNames()[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    new-instance v8, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;

    invoke-direct {v8, p0}, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;-><init>(Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;)V

    iput-object v7, v8, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->name:Ljava/lang/String;

    invoke-interface {v0, v7}, Lorg/webrtc/CameraEnumerator;->isFrontFacing(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    iput v2, v8, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->cameraId:I

    goto :goto_1

    :cond_0
    invoke-interface {v0, v7}, Lorg/webrtc/CameraEnumerator;->isBackFacing(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    iput v3, v8, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->cameraId:I

    goto :goto_1

    :cond_1
    const/4 v7, 0x2

    iput v7, v8, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->cameraId:I

    :goto_1
    iget-object v7, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Create VideoCapture failed : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/realx/base/RXLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public getCameraId(I)I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x3

    return p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;

    iget p1, p1, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->cameraId:I

    return p1
.end method

.method public getDeviceName(I)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;

    iget-object p1, p1, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->name:Ljava/lang/String;

    return-object p1
.end method

.method public getDeviceNumbers()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;->deviceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

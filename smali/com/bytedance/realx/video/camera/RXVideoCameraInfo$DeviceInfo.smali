.class public Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;
.super Ljava/lang/Object;
.source "RXVideoCameraInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DeviceInfo"
.end annotation


# instance fields
.field cameraId:I

.field name:Ljava/lang/String;

.field final synthetic this$0:Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;


# direct methods
.method public constructor <init>(Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/realx/video/camera/RXVideoCameraInfo$DeviceInfo;->this$0:Lcom/bytedance/realx/video/camera/RXVideoCameraInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.class Lorg/webrtc/Camera1Session$1;
.super Ljava/lang/Object;
.source "Camera1Session.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/Camera1Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/webrtc/Camera1Session;


# direct methods
.method constructor <init>(Lorg/webrtc/Camera1Session;)V
    .locals 0

    iput-object p1, p0, Lorg/webrtc/Camera1Session$1;->this$0:Lorg/webrtc/Camera1Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 9

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x1

    aget p1, p1, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    sub-float v4, v2, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v4, v4

    const-wide/high16 v6, 0x4010000000000000L    # 4.0

    cmpg-double v8, v4, v6

    if-gez v8, :cond_0

    return-void

    :cond_0
    const/4 v4, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_2

    cmpl-float p1, v0, v4

    if-ltz p1, :cond_1

    iget-object p1, p0, Lorg/webrtc/Camera1Session$1;->this$0:Lorg/webrtc/Camera1Session;

    const/16 v0, 0x5a

    invoke-static {p1, v0}, Lorg/webrtc/Camera1Session;->access$002(Lorg/webrtc/Camera1Session;I)I

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lorg/webrtc/Camera1Session$1;->this$0:Lorg/webrtc/Camera1Session;

    const/16 v0, 0x10e

    invoke-static {p1, v0}, Lorg/webrtc/Camera1Session;->access$002(Lorg/webrtc/Camera1Session;I)I

    goto :goto_0

    :cond_2
    cmpl-float p1, p1, v4

    if-ltz p1, :cond_3

    iget-object p1, p0, Lorg/webrtc/Camera1Session$1;->this$0:Lorg/webrtc/Camera1Session;

    invoke-static {p1, v1}, Lorg/webrtc/Camera1Session;->access$002(Lorg/webrtc/Camera1Session;I)I

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lorg/webrtc/Camera1Session$1;->this$0:Lorg/webrtc/Camera1Session;

    const/16 v0, 0xb4

    invoke-static {p1, v0}, Lorg/webrtc/Camera1Session;->access$002(Lorg/webrtc/Camera1Session;I)I

    :goto_0
    return-void
.end method

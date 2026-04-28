.class public Lcom/bytedance/common/utility/android/e;
.super Ljava/lang/Object;
.source "ShakeDetector.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/android/e$b;,
        Lcom/bytedance/common/utility/android/e$a;
    }
.end annotation


# static fields
.field public static final ENABLE_SHAKER:Z = false

.field private static final g:F = 2.0f

.field private static final h:I = 0x64

.field private static final i:I = 0x1f4

.field private static final j:I = 0x320

.field private static final k:I = 0x3e8

.field private static final l:I = 0x3

.field private static final m:I = 0x5dc

.field private static final q:I = 0xa


# instance fields
.field a:Lcom/bytedance/common/utility/android/e$b;

.field b:Landroid/hardware/SensorManager;

.field c:Landroid/hardware/Sensor;

.field private d:F

.field private e:F

.field private f:F

.field private n:J

.field private o:J

.field private p:Lcom/bytedance/common/utility/android/e$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/common/utility/android/e$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 9

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/common/utility/android/e;->o:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x5dc

    cmp-long v0, v4, v6

    if-gez v0, :cond_2

    return-void

    :cond_2
    iget-wide v4, p0, Lcom/bytedance/common/utility/android/e;->n:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x64

    cmp-long v0, v4, v6

    if-lez v0, :cond_3

    iput-wide v2, p0, Lcom/bytedance/common/utility/android/e;->n:J

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x0

    aget v0, v0, v6

    iget-object v6, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v6, v1

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v6, 0x2

    aget p1, p1, v6

    iget v6, p0, Lcom/bytedance/common/utility/android/e;->e:F

    iput v6, p0, Lcom/bytedance/common/utility/android/e;->f:F

    mul-float v6, v0, v0

    mul-float v7, v1, v1

    add-float/2addr v6, v7

    mul-float v7, p1, p1

    add-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v6, v6

    iput v6, p0, Lcom/bytedance/common/utility/android/e;->e:F

    iget v7, p0, Lcom/bytedance/common/utility/android/e;->f:F

    sub-float/2addr v6, v7

    iget v7, p0, Lcom/bytedance/common/utility/android/e;->d:F

    const v8, 0x3f666666    # 0.9f

    mul-float v7, v7, v8

    add-float/2addr v7, v6

    iput v7, p0, Lcom/bytedance/common/utility/android/e;->d:F

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/bytedance/common/utility/android/e;->d:F

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Shaker"

    invoke-static {v0, p1}, Lcom/bytedance/common/utility/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/common/utility/android/e;->a:Lcom/bytedance/common/utility/android/e$b;

    iget v0, p0, Lcom/bytedance/common/utility/android/e;->d:F

    invoke-virtual {p1, v0, v2, v3}, Lcom/bytedance/common/utility/android/e$b;->a(FJ)V

    iget p1, p0, Lcom/bytedance/common/utility/android/e;->d:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/common/utility/android/e;->a:Lcom/bytedance/common/utility/android/e$b;

    invoke-virtual {p1, v2, v3}, Lcom/bytedance/common/utility/android/e$b;->a(J)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/common/utility/android/e;->a:Lcom/bytedance/common/utility/android/e$b;

    invoke-virtual {p1}, Lcom/bytedance/common/utility/android/e$b;->a()V

    iput-wide v2, p0, Lcom/bytedance/common/utility/android/e;->o:J

    iget-object p1, p0, Lcom/bytedance/common/utility/android/e;->p:Lcom/bytedance/common/utility/android/e$a;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/bytedance/common/utility/android/e$a;->onShake()V

    :cond_3
    return-void
.end method

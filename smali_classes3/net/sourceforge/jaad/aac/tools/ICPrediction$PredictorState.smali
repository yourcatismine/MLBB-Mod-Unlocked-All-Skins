.class final Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;
.super Ljava/lang/Object;
.source "ICPrediction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/tools/ICPrediction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PredictorState"
.end annotation


# instance fields
.field cor0:F

.field cor1:F

.field r0:F

.field r1:F

.field var0:F

.field var1:F


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor0:F

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor1:F

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var0:F

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var1:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r0:F

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r1:F

    return-void
.end method

.method synthetic constructor <init>(Lnet/sourceforge/jaad/aac/tools/ICPrediction$1;)V
    .locals 0

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;-><init>()V

    return-void
.end method

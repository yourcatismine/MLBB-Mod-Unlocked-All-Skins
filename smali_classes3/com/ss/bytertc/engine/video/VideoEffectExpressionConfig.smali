.class public Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;
.super Ljava/lang/Object;
.source "VideoEffectExpressionConfig.java"


# instance fields
.field public enableAgeDetect:Z

.field public enableAttractivenessDetect:Z

.field public enableEmotionDetect:Z

.field public enableGenderDetect:Z

.field public enableHappinessDetect:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;->enableAgeDetect:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;->enableGenderDetect:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;->enableEmotionDetect:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;->enableAttractivenessDetect:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/video/VideoEffectExpressionConfig;->enableHappinessDetect:Z

    return-void
.end method

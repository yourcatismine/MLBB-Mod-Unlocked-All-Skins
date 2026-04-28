.class public Lcom/bytedance/watson/assist/api/a$a;
.super Ljava/lang/Object;
.source "AssistConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/watson/assist/api/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:F

.field private d:F

.field private e:F

.field private f:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "unknown"

    iput-object v0, p0, Lcom/bytedance/watson/assist/api/a$a;->a:Ljava/lang/String;

    const-string v0, "default"

    iput-object v0, p0, Lcom/bytedance/watson/assist/api/a$a;->b:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/watson/assist/api/a$a;->c:F

    iput v0, p0, Lcom/bytedance/watson/assist/api/a$a;->d:F

    iput v0, p0, Lcom/bytedance/watson/assist/api/a$a;->e:F

    iput v0, p0, Lcom/bytedance/watson/assist/api/a$a;->f:F

    return-void
.end method


# virtual methods
.method public getBigCpuCoreTimePercent()F
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a$a;->f:F

    return v0
.end method

.method public getCpuSpeed()F
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a$a;->c:F

    return v0
.end method

.method public getMiddleCpuCoreTimePercent()F
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a$a;->e:F

    return v0
.end method

.method public getSmallCpuCoreTimePercent()F
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a$a;->d:F

    return v0
.end method

.method public setBigCpuCoreTimePercent(F)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a$a;->f:F

    return-void
.end method

.method public setCpuSpeed(F)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a$a;->c:F

    return-void
.end method

.method public setMiddleCpuCoreTimePercent(F)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a$a;->e:F

    return-void
.end method

.method public setSmallCpuCoreTimePercent(F)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a$a;->d:F

    return-void
.end method

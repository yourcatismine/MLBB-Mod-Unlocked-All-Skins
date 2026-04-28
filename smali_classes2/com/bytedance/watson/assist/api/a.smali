.class public Lcom/bytedance/watson/assist/api/a;
.super Ljava/lang/Object;
.source "AssistConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/watson/assist/api/a$a;
    }
.end annotation


# static fields
.field public static DEFAULT:Lcom/bytedance/watson/assist/api/a;


# instance fields
.field private a:Z

.field private b:Z

.field private c:I

.field private d:I

.field private e:Lcom/bytedance/watson/assist/api/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/watson/assist/api/a;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/api/a;-><init>()V

    sput-object v0, Lcom/bytedance/watson/assist/api/a;->DEFAULT:Lcom/bytedance/watson/assist/api/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->b:Z

    const/16 v0, 0x25

    iput v0, p0, Lcom/bytedance/watson/assist/api/a;->c:I

    const/16 v0, 0x1e

    iput v0, p0, Lcom/bytedance/watson/assist/api/a;->d:I

    new-instance v0, Lcom/bytedance/watson/assist/api/a$a;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/api/a$a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/watson/assist/api/a;->e:Lcom/bytedance/watson/assist/api/a$a;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/watson/assist/api/a$a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->b:Z

    const/16 v0, 0x25

    iput v0, p0, Lcom/bytedance/watson/assist/api/a;->c:I

    const/16 v0, 0x1e

    iput v0, p0, Lcom/bytedance/watson/assist/api/a;->d:I

    new-instance v0, Lcom/bytedance/watson/assist/api/a$a;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/api/a$a;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/api/a;->e:Lcom/bytedance/watson/assist/api/a$a;

    return-void
.end method


# virtual methods
.method public getCpuAbnormalConfig()Lcom/bytedance/watson/assist/api/a$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/api/a;->e:Lcom/bytedance/watson/assist/api/a$a;

    return-object v0
.end method

.method public getCpuSampleBatteryLevel()I
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a;->d:I

    return v0
.end method

.method public getCpuSampleBatteryTemp()I
    .locals 1

    iget v0, p0, Lcom/bytedance/watson/assist/api/a;->c:I

    return v0
.end method

.method public isEnableCpuUsageStat()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->b:Z

    return v0
.end method

.method public isEnableProcessTimeFreqPercent()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/watson/assist/api/a;->a:Z

    return v0
.end method

.method public setCpuAbnormalConfig(Lcom/bytedance/watson/assist/api/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/watson/assist/api/a;->e:Lcom/bytedance/watson/assist/api/a$a;

    return-void
.end method

.method public setCpuSampleBatteryLevel(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a;->d:I

    return-void
.end method

.method public setCpuSampleBatteryTemp(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/watson/assist/api/a;->c:I

    return-void
.end method

.method public setEnableCpuUsageStat(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/watson/assist/api/a;->b:Z

    return-void
.end method

.method public setEnableProcessTimeFreqPercent(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/watson/assist/api/a;->a:Z

    return-void
.end method

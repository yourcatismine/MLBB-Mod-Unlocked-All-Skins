.class public Lcom/bytedance/apm/samplers/c;
.super Ljava/lang/Object;
.source "SamplerHelper.java"


# static fields
.field private static a:Lcom/bytedance/apm/samplers/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/samplers/a;

    invoke-direct {v0}, Lcom/bytedance/apm/samplers/a;-><init>()V

    sput-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0}, Lcom/bytedance/apm/samplers/b;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getMetricSwitch(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0}, Lcom/bytedance/apm/samplers/b;->getMetricSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getPerfAllowSwitch(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0}, Lcom/bytedance/apm/samplers/b;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/samplers/b;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getPerfSecondStageSwitch(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0}, Lcom/bytedance/apm/samplers/b;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getServiceSwitch(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    invoke-interface {v0, p0}, Lcom/bytedance/apm/samplers/b;->getServiceSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static setSampler(Lcom/bytedance/apm/samplers/b;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/samplers/c;->a:Lcom/bytedance/apm/samplers/b;

    return-void
.end method

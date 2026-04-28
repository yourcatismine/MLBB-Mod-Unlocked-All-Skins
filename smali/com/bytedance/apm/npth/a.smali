.class public Lcom/bytedance/apm/npth/a;
.super Ljava/lang/Object;
.source "NpthUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/npth/a$a;,
        Lcom/bytedance/apm/npth/a$c;,
        Lcom/bytedance/apm/npth/a$b;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/apm/npth/a$c;

.field private static b:Lcom/bytedance/apm/npth/a$b;

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addNpthTags(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm/npth/a;->a:Lcom/bytedance/apm/npth/a$c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/bytedance/apm/npth/a$c;->addTags(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public static addNpthUserData(Lcom/bytedance/apm/npth/a$a;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/npth/a;->a:Lcom/bytedance/apm/npth/a$c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/bytedance/apm/npth/a$c;->addAttachUserData(Lcom/bytedance/apm/npth/a$a;)V

    :cond_0
    return-void
.end method

.method public static setMonitorListener(Lcom/bytedance/apm/npth/a$b;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/npth/a;->b:Lcom/bytedance/apm/npth/a$b;

    return-void
.end method

.method public static setNpthCallback(Lcom/bytedance/apm/npth/a$c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/npth/a;->a:Lcom/bytedance/apm/npth/a$c;

    return-void
.end method

.method public static startMonitor()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/npth/a;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm/npth/a;->b:Lcom/bytedance/apm/npth/a$b;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/apm/npth/a$b;->startMonitor()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/npth/a;->c:Z

    :cond_1
    return-void
.end method

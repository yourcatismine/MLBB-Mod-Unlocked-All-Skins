.class public Lcom/bytedance/apm/logging/a;
.super Ljava/lang/Object;
.source "ApmAlogHelper.java"


# static fields
.field private static a:Z = true

.field private static b:Z

.field private static c:Lcom/bytedance/apm/logging/c;

.field private static d:Lcom/bytedance/apm/logging/c;

.field private static volatile e:Lcom/bytedance/apm6/foundation/b;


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

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/logging/a;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/logging/a;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static feedbackI(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/logging/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static getApmLogger()Lcom/bytedance/apm/logging/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    return-object v0
.end method

.method public static getInnerLogger()Lcom/bytedance/apm/logging/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/a;->d:Lcom/bytedance/apm/logging/c;

    return-object v0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/logging/a;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static isFeedbackALogEnabled()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/logging/a;->b:Z

    return v0
.end method

.method public static isUnSampleEnable()Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/a;->e:Lcom/bytedance/apm6/foundation/b;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static onUnSampleLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/a;->e:Lcom/bytedance/apm6/foundation/b;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/a;->e:Lcom/bytedance/apm6/foundation/b;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm6/foundation/b;->onLog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setApmInnerAlog(Lcom/bytedance/apm/logging/c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/logging/a;->d:Lcom/bytedance/apm/logging/c;

    return-void
.end method

.method public static setApmLogger(Lcom/bytedance/apm/logging/c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/logging/a;->c:Lcom/bytedance/apm/logging/c;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/apm/logging/a;->a:Z

    :cond_0
    return-void
.end method

.method public static setEnable(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/logging/a;->a:Z

    return-void
.end method

.method public static setFeedbackALogEnabled(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/logging/a;->b:Z

    return-void
.end method

.method public static setUnSampleListener(Lcom/bytedance/apm6/foundation/b;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/logging/a;->e:Lcom/bytedance/apm6/foundation/b;

    return-void
.end method

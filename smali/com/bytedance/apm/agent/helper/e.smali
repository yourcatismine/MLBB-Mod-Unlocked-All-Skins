.class public Lcom/bytedance/apm/agent/helper/e;
.super Ljava/lang/Object;
.source "TraceDebug.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/agent/helper/e$a;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/apm/agent/helper/e$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLogListener()Lcom/bytedance/apm/agent/helper/e$a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/helper/e;->a:Lcom/bytedance/apm/agent/helper/e$a;

    return-object v0
.end method

.method public static notifyLogListener(Lcom/bytedance/apm/agent/tracing/d;J)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/helper/e;->a:Lcom/bytedance/apm/agent/helper/e$a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/bytedance/apm/agent/tracing/d;->methodName:Ljava/lang/String;

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/apm/agent/helper/e$a;->log(Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public static setLogListener(Lcom/bytedance/apm/agent/helper/e$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/agent/helper/e;->a:Lcom/bytedance/apm/agent/helper/e$a;

    return-void
.end method

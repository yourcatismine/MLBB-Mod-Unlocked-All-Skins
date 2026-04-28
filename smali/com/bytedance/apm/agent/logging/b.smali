.class public Lcom/bytedance/apm/agent/logging/b;
.super Ljava/lang/Object;
.source "AgentLogManager.java"


# static fields
.field private static a:Lcom/bytedance/apm/agent/logging/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/agent/logging/e;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/logging/e;-><init>()V

    sput-object v0, Lcom/bytedance/apm/agent/logging/b;->a:Lcom/bytedance/apm/agent/logging/e;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAgentLog()Lcom/bytedance/apm/agent/logging/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/logging/b;->a:Lcom/bytedance/apm/agent/logging/e;

    return-object v0
.end method

.method public static setAgentLog(Lcom/bytedance/apm/agent/logging/a;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/logging/b;->a:Lcom/bytedance/apm/agent/logging/e;

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/agent/logging/e;->setImpl(Lcom/bytedance/apm/agent/logging/a;)V

    return-void
.end method

.class public Lcom/muf/sdk/service/crash/LogService;
.super Ljava/lang/Object;
.source "LogService.java"


# static fields
.field private static logger:Lcom/muf/sdk/api/crash/Logger;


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

.method public static E(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/service/crash/LogService;->logger:Lcom/muf/sdk/api/crash/Logger;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0, p0, p1}, Lcom/muf/sdk/api/crash/Logger;->E(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static I(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/service/crash/LogService;->logger:Lcom/muf/sdk/api/crash/Logger;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0, p0, p1}, Lcom/muf/sdk/api/crash/Logger;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static SetLogService(Lcom/muf/sdk/api/crash/Logger;)V
    .locals 0

    sput-object p0, Lcom/muf/sdk/service/crash/LogService;->logger:Lcom/muf/sdk/api/crash/Logger;

    return-void
.end method

.method public static W(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/muf/sdk/service/crash/LogService;->logger:Lcom/muf/sdk/api/crash/Logger;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0, p0, p1}, Lcom/muf/sdk/api/crash/Logger;->W(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

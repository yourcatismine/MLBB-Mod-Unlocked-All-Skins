.class Lgsdk/impl/crash/isolate/a$3;
.super Lcom/bytedance/common/utility/k;
.source "AppLogInitHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgsdk/impl/crash/isolate/a;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/ttgame/module/crash/INetworkClient;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/INetworkClient;)V
    .locals 0

    iput-object p1, p0, Lgsdk/impl/crash/isolate/a$3;->a:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    invoke-direct {p0}, Lcom/bytedance/common/utility/k;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    iget-object p3, p0, Lgsdk/impl/crash/isolate/a$3;->a:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    invoke-interface {p3, p1, p2}, Lcom/bytedance/ttgame/module/crash/INetworkClient;->get(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public post(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    iget-object p4, p0, Lgsdk/impl/crash/isolate/a$3;->a:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    invoke-interface {p4, p1, p2, p3}, Lcom/bytedance/ttgame/module/crash/INetworkClient;->post(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/common/utility/k$a;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    iget-object p4, p0, Lgsdk/impl/crash/isolate/a$3;->a:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    invoke-interface {p4, p1, p2, p3}, Lcom/bytedance/ttgame/module/crash/INetworkClient;->post(Ljava/lang/String;[BLjava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

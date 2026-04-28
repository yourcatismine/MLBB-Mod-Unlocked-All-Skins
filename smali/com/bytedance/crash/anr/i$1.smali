.class Lcom/bytedance/crash/anr/i$1;
.super Ljava/lang/Object;
.source "AnrDataCallbackList.java"

# interfaces
.implements Lcom/bytedance/crash/anr/h$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/anr/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/anr/i;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/i;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addCustomResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-static {v0}, Lcom/bytedance/crash/anr/i;->e(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addFeature(Ljava/lang/String;F)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-static {v0}, Lcom/bytedance/crash/anr/i;->d(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addFeature(Ljava/lang/String;J)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-static {v0}, Lcom/bytedance/crash/anr/i;->c(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addFeature(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-static {v0}, Lcom/bytedance/crash/anr/i;->b(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addResult(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i$1;->a:Lcom/bytedance/crash/anr/i;

    invoke-static {v0}, Lcom/bytedance/crash/anr/i;->a(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

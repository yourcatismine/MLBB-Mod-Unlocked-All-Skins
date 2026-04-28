.class final Lcom/bytedance/apm6/hub/a$15;
.super Ljava/lang/Object;
.source "Apm.java"

# interfaces
.implements Lcom/bytedance/apm6/service/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/a;->init(Lcom/bytedance/apm6/hub/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/apm6/service/b<",
        "Lcom/bytedance/apm6/service/lifecycle/a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/bytedance/apm6/service/lifecycle/a;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/foundation/a;

    invoke-direct {v0}, Lcom/bytedance/apm6/foundation/a;-><init>()V

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/a$15;->create()Lcom/bytedance/apm6/service/lifecycle/a;

    move-result-object v0

    return-object v0
.end method

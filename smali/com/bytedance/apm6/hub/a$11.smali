.class final Lcom/bytedance/apm6/hub/a$11;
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
        "Lcom/bytedance/apm6/consumer/slardar/config/b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/hub/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/a$11;->a:Lcom/bytedance/apm6/hub/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/bytedance/apm6/consumer/slardar/config/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/a$11;->a:Lcom/bytedance/apm6/hub/b;

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/b;->i()Lcom/bytedance/apm6/consumer/slardar/config/b;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/a$11;->create()Lcom/bytedance/apm6/consumer/slardar/config/b;

    move-result-object v0

    return-object v0
.end method

.class final Lcom/bytedance/apm6/hub/a$1;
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
        "Lcom/bytedance/services/apm/api/IHttpService;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/hub/b;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/a$1;->a:Lcom/bytedance/apm6/hub/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/bytedance/services/apm/api/IHttpService;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/a$1;->a:Lcom/bytedance/apm6/hub/b;

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/b;->a()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/a$1;->create()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v0

    return-object v0
.end method

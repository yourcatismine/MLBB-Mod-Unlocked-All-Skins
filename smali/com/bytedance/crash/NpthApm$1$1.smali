.class Lcom/bytedance/crash/NpthApm$1$1;
.super Ljava/lang/Object;
.source "NpthApm.java"

# interfaces
.implements Lcom/bytedance/crash/NpthApi$CustomDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthApm$1;->addAttachUserData(Lcom/bytedance/apm/npth/a$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/npth/a$a;

.field final synthetic b:Lcom/bytedance/crash/NpthApm$1;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/NpthApm$1;Lcom/bytedance/apm/npth/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/NpthApm$1$1;->b:Lcom/bytedance/crash/NpthApm$1;

    iput-object p2, p0, Lcom/bytedance/crash/NpthApm$1$1;->a:Lcom/bytedance/apm/npth/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/NpthApm$1$1;->a:Lcom/bytedance/apm/npth/a$a;

    invoke-interface {v0}, Lcom/bytedance/apm/npth/a$a;->getUserData()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.class Lcom/bytedance/apm6/a$1$3;
.super Ljava/lang/Object;
.source "Apm6.java"

# interfaces
.implements Lcom/bytedance/apm6/service/device/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/a$1;->g()Lcom/bytedance/apm6/service/device/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/a$1;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/a$1;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/a$1$3;->a:Lcom/bytedance/apm6/a$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDeviceInfo()Lorg/json/JSONObject;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/util/g;->getInstance()Lcom/bytedance/apm/util/g;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/apm/util/g;->addConstantDeviceInfo(Lorg/json/JSONObject;)V

    return-object v0
.end method

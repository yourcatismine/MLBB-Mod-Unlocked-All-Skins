.class Lcom/bytedance/apm6/hub/config/g$1;
.super Ljava/lang/Object;
.source "SlardarHandlerConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/hub/config/internal/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/config/g;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/hub/config/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/config/g;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/g$1;->a:Lcom/bytedance/apm6/hub/config/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigChanged(Lorg/json/JSONObject;Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/g$1;->a:Lcom/bytedance/apm6/hub/config/g;

    invoke-static {v0, p1, p2}, Lcom/bytedance/apm6/hub/config/g;->a(Lcom/bytedance/apm6/hub/config/g;Lorg/json/JSONObject;Z)V

    return-void
.end method

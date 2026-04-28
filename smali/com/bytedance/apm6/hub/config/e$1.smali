.class Lcom/bytedance/apm6/hub/config/e$1;
.super Ljava/lang/Object;
.source "FluencyConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/hub/config/internal/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/config/e;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/hub/config/e;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/hub/config/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/e$1;->a:Lcom/bytedance/apm6/hub/config/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigChanged(Lorg/json/JSONObject;Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/e$1;->a:Lcom/bytedance/apm6/hub/config/e;

    invoke-static {v0, p1, p2}, Lcom/bytedance/apm6/hub/config/e;->a(Lcom/bytedance/apm6/hub/config/e;Lorg/json/JSONObject;Z)V

    return-void
.end method

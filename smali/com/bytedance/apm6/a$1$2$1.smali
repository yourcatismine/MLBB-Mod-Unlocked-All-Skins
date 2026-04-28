.class Lcom/bytedance/apm6/a$1$2$1;
.super Ljava/lang/Object;
.source "Apm6.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/a$1$2;->onResponse(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Lcom/bytedance/apm6/a$1$2;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/a$1$2;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/a$1$2$1;->b:Lcom/bytedance/apm6/a$1$2;

    iput-object p2, p0, Lcom/bytedance/apm6/a$1$2$1;->a:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/a$1$2$1;->a:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/apm6/a;->dispatchSlardarResponse(Lorg/json/JSONObject;)V

    return-void
.end method

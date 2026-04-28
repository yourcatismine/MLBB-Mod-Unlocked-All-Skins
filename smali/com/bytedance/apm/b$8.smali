.class final Lcom/bytedance/apm/b$8;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lorg/json/JSONObject;

.field final synthetic c:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$8;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/b$8;->b:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/bytedance/apm/b$8;->c:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/b$8;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/b$8;->b:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/b$8;->c:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm6/commonevent/b;->monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

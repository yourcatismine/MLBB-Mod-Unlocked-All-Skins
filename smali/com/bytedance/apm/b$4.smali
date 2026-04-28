.class final Lcom/bytedance/apm/b$4;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Lorg/json/JSONObject;

.field final synthetic e:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$4;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/b$4;->b:I

    iput-object p3, p0, Lcom/bytedance/apm/b$4;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/apm/b$4;->d:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/b$4;->e:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/b$4;->a:Ljava/lang/String;

    iget v1, p0, Lcom/bytedance/apm/b$4;->b:I

    iget-object v2, p0, Lcom/bytedance/apm/b$4;->c:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm/b$4;->d:Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/apm/b$4;->e:Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/bytedance/apm/util/l;->deepCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/apm6/commonevent/b;->monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

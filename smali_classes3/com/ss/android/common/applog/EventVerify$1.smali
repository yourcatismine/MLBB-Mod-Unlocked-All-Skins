.class Lcom/ss/android/common/applog/EventVerify$1;
.super Ljava/lang/Object;
.source "EventVerify.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/EventVerify;->loginEtWithScheme(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/android/common/applog/EventVerify;

.field final synthetic val$loginEtUrlStr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/EventVerify;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/EventVerify$1;->this$0:Lcom/ss/android/common/applog/EventVerify;

    iput-object p2, p0, Lcom/ss/android/common/applog/EventVerify$1;->val$loginEtUrlStr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object v1

    iget-object v2, p0, Lcom/ss/android/common/applog/EventVerify$1;->val$loginEtUrlStr:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v0}, Lcom/bytedance/common/utility/k;->get(Ljava/lang/String;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "login et"

    invoke-static {v2, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v1, v0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "login et resp: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v2

    goto :goto_1

    :catch_1
    nop

    :goto_1
    if-eqz v0, :cond_0

    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/android/common/applog/EventVerify$1;->this$0:Lcom/ss/android/common/applog/EventVerify;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/EventVerify;->setEnable(Z)V

    :cond_0
    return-void
.end method

.class final Lcom/bytedance/crash/entity/d$1;
.super Lcom/bytedance/crash/entity/d;
.source "EventBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/entity/d;->wrapEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/entity/d;-><init>(Ljava/lang/String;Lcom/bytedance/crash/entity/d$1;)V

    return-void
.end method


# virtual methods
.method public isEvent()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

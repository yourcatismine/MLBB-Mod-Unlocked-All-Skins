.class Lcom/bytedance/crash/anr/c$1;
.super Ljava/lang/Object;
.source "ANRManager.java"

# interfaces
.implements Lcom/bytedance/crash/entity/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/c;->buildAndSendData(Lorg/json/JSONArray;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Lcom/bytedance/crash/anr/c;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/c;JLjava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/c$1;->c:Lcom/bytedance/crash/anr/c;

    iput-wide p2, p0, Lcom/bytedance/crash/anr/c$1;->a:J

    iput-object p4, p0, Lcom/bytedance/crash/anr/c$1;->b:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public upload(Lorg/json/JSONObject;)Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v0

    iget-wide v2, p0, Lcom/bytedance/crash/anr/c$1;->a:J

    iget-object v1, p0, Lcom/bytedance/crash/anr/c$1;->c:Lcom/bytedance/crash/anr/c;

    invoke-static {v1}, Lcom/bytedance/crash/anr/c;->a(Lcom/bytedance/crash/anr/c;)Z

    move-result v4

    iget-object v5, p0, Lcom/bytedance/crash/anr/c$1;->b:Ljava/util/List;

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/upload/f;->uploadANR(Lorg/json/JSONObject;JZLjava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method

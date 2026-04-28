.class public Lcom/bytedance/crash/upload/e;
.super Ljava/lang/Object;
.source "CrashUploadAids.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static upload(Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/bytedance/crash/entity/a$a;)Z
    .locals 6

    invoke-static {p1}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "uploadFromFile with empty aid Data "

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-interface {p2, p0}, Lcom/bytedance/crash/entity/a$a;->upload(Lorg/json/JSONObject;)Z

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v3, p0}, Lcom/bytedance/crash/entity/b;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v3, v2}, Lcom/bytedance/crash/entity/b;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "uploadFromFile with aidData "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-interface {p2, v3}, Lcom/bytedance/crash/entity/a$a;->upload(Lorg/json/JSONObject;)Z

    move-result v2

    and-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

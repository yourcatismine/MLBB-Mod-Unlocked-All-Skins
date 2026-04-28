.class public Lcom/bytedance/apm/entity/d;
.super Ljava/lang/Object;
.source "ImageSample.java"


# instance fields
.field public count:I

.field public last_duration:J

.field public last_extra:Lorg/json/JSONObject;

.field public last_ip:Ljava/lang/String;

.field public last_timestamp:J

.field public last_uri:Ljava/lang/String;

.field public status:I


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;JJLorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/bytedance/apm/entity/d;->last_ip:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/apm/entity/d;->last_uri:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/apm/entity/d;->status:I

    iput-wide p4, p0, Lcom/bytedance/apm/entity/d;->last_timestamp:J

    iput-wide p6, p0, Lcom/bytedance/apm/entity/d;->last_duration:J

    iput-object p8, p0, Lcom/bytedance/apm/entity/d;->last_extra:Lorg/json/JSONObject;

    const/4 p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/entity/d;->count:I

    return-void
.end method

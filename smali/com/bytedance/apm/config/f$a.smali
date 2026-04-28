.class public final Lcom/bytedance/apm/config/f$a;
.super Ljava/lang/Object;
.source "EventConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:Lorg/json/JSONObject;

.field private d:Lorg/json/JSONObject;

.field private e:Lorg/json/JSONObject;

.field private f:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/config/f$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/config/f$a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/config/f$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/f$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/apm/config/f$a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/config/f$a;->b:I

    return p0
.end method

.method static synthetic c(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/f$a;->c:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/f$a;->d:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic e(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/f$a;->e:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic f(Lcom/bytedance/apm/config/f$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/f$a;->f:Z

    return p0
.end method


# virtual methods
.method public build()Lcom/bytedance/apm/config/f;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/f;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/config/f;-><init>(Lcom/bytedance/apm/config/f$a;)V

    return-object v0
.end method

.method public isUploadImmediate(Z)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/f$a;->f:Z

    return-object p0
.end method

.method public setCategory(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/f$a;->c:Lorg/json/JSONObject;

    return-object p0
.end method

.method public setExtraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/f$a;->e:Lorg/json/JSONObject;

    return-object p0
.end method

.method public setMetric(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/f$a;->d:Lorg/json/JSONObject;

    return-object p0
.end method

.method public setServiceName(Ljava/lang/String;)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/f$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public setStatus(I)Lcom/bytedance/apm/config/f$a;
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/config/f$a;->b:I

    return-object p0
.end method

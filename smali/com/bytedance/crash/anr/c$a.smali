.class Lcom/bytedance/crash/anr/c$a;
.super Ljava/lang/Object;
.source "ANRManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/anr/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Lorg/json/JSONObject;

.field b:Lorg/json/JSONObject;

.field c:Lorg/json/JSONArray;

.field d:Lorg/json/JSONObject;

.field e:J

.field f:Lorg/json/JSONArray;

.field g:Lorg/json/JSONArray;

.field h:Lorg/json/JSONObject;

.field i:Z

.field j:J

.field k:Z

.field l:Z

.field final synthetic m:Lcom/bytedance/crash/anr/c;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/c;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/crash/anr/c$a;->m:Lcom/bytedance/crash/anr/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/anr/c$a;->e:J

    iput-wide v0, p0, Lcom/bytedance/crash/anr/c$a;->j:J

    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->b:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->c:Lorg/json/JSONArray;

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/crash/anr/c$a;->e:J

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->f:Lorg/json/JSONArray;

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->g:Lorg/json/JSONArray;

    iput-object v0, p0, Lcom/bytedance/crash/anr/c$a;->h:Lorg/json/JSONObject;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/crash/anr/c$a;->k:Z

    return-void
.end method

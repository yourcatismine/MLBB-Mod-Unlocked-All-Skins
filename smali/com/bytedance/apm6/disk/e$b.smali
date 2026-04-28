.class Lcom/bytedance/apm6/disk/e$b;
.super Ljava/lang/Object;
.source "DiskStatistics.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/disk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/disk/e;

.field private b:Ljava/lang/String;

.field private c:I

.field public size:J


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/disk/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/apm6/disk/e;Ljava/lang/String;JI)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm6/disk/e$b;->b:Ljava/lang/String;

    iput-wide p3, p0, Lcom/bytedance/apm6/disk/e$b;->size:J

    iput p5, p0, Lcom/bytedance/apm6/disk/e$b;->c:I

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e$b;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "internal"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$b;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "external"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$b;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/e$b;->b:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .locals 4

    check-cast p1, Lcom/bytedance/apm6/disk/e$b;

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$b;->size:J

    iget-wide v2, p1, Lcom/bytedance/apm6/disk/e$b;->size:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "name"

    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e$b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "size"

    iget-wide v2, p0, Lcom/bytedance/apm6/disk/e$b;->size:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget v1, p0, Lcom/bytedance/apm6/disk/e$b;->c:I

    if-lez v1, :cond_0

    const-string v2, "num"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.class public final Lcom/bytedance/apm/block/trace/h$a;
.super Ljava/lang/Object;
.source "MethodCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/trace/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field a:I

.field b:Z

.field private c:Lcom/bytedance/apm/block/trace/h$a;

.field private d:Lcom/bytedance/apm/block/trace/h$a;

.field private e:J

.field public index:I

.field public source:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/h$a;->b:Z

    iput p1, p0, Lcom/bytedance/apm/block/trace/h$a;->index:I

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/block/trace/h$a;->e:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/h$a;->d:Lcom/bytedance/apm/block/trace/h$a;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/h$a;->c:Lcom/bytedance/apm/block/trace/h$a;

    return-object p1
.end method

.method static synthetic b(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/h$a;->c:Lcom/bytedance/apm/block/trace/h$a;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/h$a;->d:Lcom/bytedance/apm/block/trace/h$a;

    return-object p1
.end method

.method static synthetic c(Lcom/bytedance/apm/block/trace/h$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/block/trace/h$a;->e:J

    return-wide v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "index:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm/block/trace/h$a;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\tisValid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/block/trace/h$a;->b:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " source:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/h$a;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

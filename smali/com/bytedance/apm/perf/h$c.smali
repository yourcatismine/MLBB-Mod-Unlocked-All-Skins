.class Lcom/bytedance/apm/perf/h$c;
.super Ljava/lang/Object;
.source "StorageCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/perf/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/h;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:I

.field private e:Z

.field private f:J

.field private g:Z

.field public parent:Lcom/bytedance/apm/perf/h$c;

.field public size:J


# direct methods
.method private constructor <init>(Lcom/bytedance/apm/perf/h;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/perf/h;Lcom/bytedance/apm/perf/h$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/h$c;-><init>(Lcom/bytedance/apm/perf/h;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h$c;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    return p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h$c;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/h$c;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h$c;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h$c;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    return-object p1
.end method

.method private a()Z
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/perf/h$c;->d:I

    iget v1, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h$c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/h$c;->e:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/h$c;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    return v0
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/perf/h;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-wide v1, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h;J)J

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/perf/h;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-wide v1, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/h;->b(Lcom/bytedance/apm/perf/h;J)J

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    invoke-static {v1}, Lcom/bytedance/apm/perf/h;->d(Lcom/bytedance/apm/perf/h;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-wide v1, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/h;->c(Lcom/bytedance/apm/perf/h;J)J

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    invoke-static {v1}, Lcom/bytedance/apm/perf/h;->e(Lcom/bytedance/apm/perf/h;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-wide v1, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/perf/h;->d(Lcom/bytedance/apm/perf/h;J)J

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/h$c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/perf/h$c;->e:Z

    return p0
.end method


# virtual methods
.method public appendChildInfo(J)V
    .locals 7

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    iget p1, p0, Lcom/bytedance/apm/perf/h$c;->d:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/bytedance/apm/perf/h$c;->d:I

    iget-object p1, p0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/bytedance/apm/perf/h$c;->a()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/bytedance/apm/perf/h$c;->g:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    iput-boolean p2, p1, Lcom/bytedance/apm/perf/h$c;->g:Z

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    iget-object p1, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    invoke-static {p1}, Lcom/bytedance/apm/perf/h;->c(Lcom/bytedance/apm/perf/h;)J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-ltz p1, :cond_1

    iget-boolean p1, p0, Lcom/bytedance/apm/perf/h$c;->g:Z

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-object v1, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    iget v4, p0, Lcom/bytedance/apm/perf/h$c;->d:I

    iget v5, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h;Ljava/lang/String;JII)V

    iget-object p1, p0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    iput-boolean p2, p1, Lcom/bytedance/apm/perf/h$c;->g:Z

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/perf/h$c;->appendChildInfo(J)V

    iget-boolean p1, p0, Lcom/bytedance/apm/perf/h$c;->e:Z

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/perf/h$c;->a:Lcom/bytedance/apm/perf/h;

    iget-object v1, p0, Lcom/bytedance/apm/perf/h$c;->b:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/apm/perf/h$c;->size:J

    iget v4, p0, Lcom/bytedance/apm/perf/h$c;->c:I

    iget-wide v5, p0, Lcom/bytedance/apm/perf/h$c;->f:J

    invoke-static/range {v0 .. v6}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h;Ljava/lang/String;JIJ)V

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm/perf/h$c;->b()V

    :cond_3
    return-void
.end method

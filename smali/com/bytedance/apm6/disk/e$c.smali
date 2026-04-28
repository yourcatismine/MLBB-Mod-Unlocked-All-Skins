.class Lcom/bytedance/apm6/disk/e$c;
.super Ljava/lang/Object;
.source "DiskStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/disk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/disk/e;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:I

.field private e:Z

.field private f:J

.field private g:Z

.field public parent:Lcom/bytedance/apm6/disk/e$c;

.field public size:J


# direct methods
.method private constructor <init>(Lcom/bytedance/apm6/disk/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e$c;-><init>(Lcom/bytedance/apm6/disk/e;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$c;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    return p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$c;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/disk/e$c;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/e$c;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$c;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->b:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e$c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/disk/e$c;->e:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/apm6/disk/e$c;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    return v0
.end method

.method static synthetic c(Lcom/bytedance/apm6/disk/e$c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm6/disk/e$c;->e:Z

    return p0
.end method


# virtual methods
.method public appendChildInfo(JLcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;)V"
        }
    .end annotation

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iget p1, p0, Lcom/bytedance/apm6/disk/e$c;->d:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/bytedance/apm6/disk/e$c;->d:I

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm6/disk/e$c;->isFull()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/bytedance/apm6/disk/e$c;->g:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    iput-boolean p2, p1, Lcom/bytedance/apm6/disk/e$c;->g:Z

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {p1}, Lcom/bytedance/apm6/disk/e;->c(Lcom/bytedance/apm6/disk/e;)Lcom/bytedance/apm6/disk/config/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/disk/config/a;->getFolderThresholdBytes()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-ltz p1, :cond_2

    iget-boolean p1, p0, Lcom/bytedance/apm6/disk/e$c;->g:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    invoke-static {p1, v0, v1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e;J)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Lcom/bytedance/apm6/disk/e$b;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e$c;->b:Ljava/lang/String;

    iget-wide v3, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iget v5, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/disk/e$b;-><init>(Lcom/bytedance/apm6/disk/e;Ljava/lang/String;JI)V

    invoke-virtual {p4, p1}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    iput-boolean p2, p1, Lcom/bytedance/apm6/disk/e$c;->g:Z

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    invoke-virtual {p1, v0, v1, p3, p4}, Lcom/bytedance/apm6/disk/e$c;->appendChildInfo(JLcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;)V

    iget-boolean p1, p0, Lcom/bytedance/apm6/disk/e$c;->e:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/disk/e;->a(J)Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Lcom/bytedance/apm6/disk/e$d;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$c;->a:Lcom/bytedance/apm6/disk/e;

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e$c;->b:Ljava/lang/String;

    iget-wide v3, p0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iget v5, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    int-to-long v6, v5

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/apm6/disk/e$d;-><init>(Lcom/bytedance/apm6/disk/e;Ljava/lang/String;JIJ)V

    invoke-virtual {p3, p1}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    :cond_3
    return-void
.end method

.method public isFull()Z
    .locals 2

    iget v0, p0, Lcom/bytedance/apm6/disk/e$c;->d:I

    iget v1, p0, Lcom/bytedance/apm6/disk/e$c;->c:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

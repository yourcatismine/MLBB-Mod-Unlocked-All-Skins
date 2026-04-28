.class public Lcom/bytedance/apm6/disk/e;
.super Ljava/lang/Object;
.source "DiskStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/disk/e$c;,
        Lcom/bytedance/apm6/disk/e$d;,
        Lcom/bytedance/apm6/disk/e$b;,
        Lcom/bytedance/apm6/disk/e$a;
    }
.end annotation


# static fields
.field private static final a:J = 0x400L

.field private static final b:Ljava/lang/String; = "name"

.field private static final c:Ljava/lang/String; = "size"

.field private static final d:Ljava/lang/String; = "num"

.field private static final e:J = 0x400000000L

.field private static final f:J = 0x19000L

.field private static final g:J = 0x3e8L

.field private static h:Lcom/bytedance/apm6/disk/e; = null

.field private static final n:Ljava/lang/String; = "internal"

.field private static final o:Ljava/lang/String; = "external"

.field private static final p:Ljava/lang/String; = "/Android/data/"


# instance fields
.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private volatile m:Z

.field private q:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private s:Z

.field private t:Lcom/bytedance/apm6/disk/config/a;

.field private u:J

.field private v:J

.field private w:J

.field private x:J

.field private y:Lcom/bytedance/apm/listener/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/disk/e;

    invoke-direct {v0}, Lcom/bytedance/apm6/disk/e;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/disk/e;->h:Lcom/bytedance/apm6/disk/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/disk/e;->m:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->u:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->v:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->w:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->x:J

    return-void
.end method

.method private a(JLjava/math/BigDecimal;)F
    .locals 1

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(J)V

    const/4 p1, 0x4

    invoke-virtual {v0, p3, p1, p1}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private a()Lcom/bytedance/apm6/disk/d;
    .locals 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1, v0}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;Ljava/util/List;)V

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1, v0}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;Ljava/util/List;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/disk/e$a;

    iget-object v4, v3, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm6/disk/e$a;

    iget-boolean v5, v5, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    if-eqz v5, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    const/4 v4, 0x1

    :goto_1
    if-eqz v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-interface {v0, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    const-string v2, "APM-Disk"

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/disk/e$a;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "diskInfoNodes:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/bytedance/apm6/disk/e$a;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    new-instance v1, Lcom/bytedance/apm/util/ak;

    iget-object v3, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/disk/config/a;->getReportMaxTopCount()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    new-instance v3, Lcom/bytedance/apm/util/ak;

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v4}, Lcom/bytedance/apm6/disk/config/a;->getReportExceptionDirMaxCount()I

    move-result v4

    invoke-direct {v3, v4}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    new-instance v10, Lcom/bytedance/apm/util/ak;

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v4}, Lcom/bytedance/apm6/disk/config/a;->getReportMaxOutdatedCount()I

    move-result v4

    invoke-direct {v10, v4}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->j:Ljava/lang/String;

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    move-object v4, p0

    move-object v6, v1

    move-object v7, v3

    move-object v8, v10

    move-object v9, v11

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/apm6/disk/e;->a(Ljava/lang/String;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/bytedance/apm6/disk/e;->a(Ljava/util/List;)V

    invoke-interface {v11}, Ljava/util/List;->clear()V

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->l:Ljava/lang/String;

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/apm6/disk/e;->a(Ljava/lang/String;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/bytedance/apm6/disk/e;->a(Ljava/util/List;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v1}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm6/disk/e$b;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "fileListTopK:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/bytedance/apm6/disk/e$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v3}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm6/disk/e$b;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "dirListTopK:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/bytedance/apm6/disk/e$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    invoke-virtual {v10}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm6/disk/e$b;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "outdatedListTopK:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/bytedance/apm6/disk/e$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "insideDataSize:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/bytedance/apm6/disk/e;->u:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " outsideDataSize:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/bytedance/apm6/disk/e;->v:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " insideCacheSize:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/bytedance/apm6/disk/e;->w:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " outsideCacheSize:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/bytedance/apm6/disk/e;->x:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-direct {p0, v0}, Lcom/bytedance/apm6/disk/e;->c(Ljava/util/List;)V

    invoke-direct {p0, v1, v3, v10, v0}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Ljava/util/List;)Lcom/bytedance/apm6/disk/d;

    move-result-object v0

    return-object v0
.end method

.method private a(Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Ljava/util/List;)Lcom/bytedance/apm6/disk/d;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;)",
            "Lcom/bytedance/apm6/disk/d;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v2, "APM-Disk"

    const-string v0, "appUsage:"

    const/4 v3, 0x0

    :try_start_0
    iget-wide v4, v1, Lcom/bytedance/apm6/disk/e;->u:J

    iget-wide v6, v1, Lcom/bytedance/apm6/disk/e;->v:J

    add-long v9, v4, v6

    iget-wide v4, v1, Lcom/bytedance/apm6/disk/e;->w:J

    iget-wide v6, v1, Lcom/bytedance/apm6/disk/e;->x:J

    add-long/2addr v4, v6

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v6

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v11

    add-long v13, v6, v11

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v15

    const-wide v6, 0x400000000L

    cmp-long v8, v9, v6

    if-lez v8, :cond_0

    move-wide v11, v6

    goto :goto_0

    :cond_0
    move-wide v11, v9

    :goto_0
    cmp-long v8, v4, v6

    if-lez v8, :cond_1

    move-wide v4, v6

    :cond_1
    const-wide/16 v6, 0x0

    cmp-long v8, v11, v6

    if-gez v8, :cond_2

    return-object v3

    :cond_2
    iget-object v6, v1, Lcom/bytedance/apm6/disk/e;->y:Lcom/bytedance/apm/listener/e;

    if-eqz v6, :cond_3

    invoke-static/range {p1 .. p1}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v22

    invoke-static/range {p2 .. p2}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v23

    invoke-static/range {p3 .. p3}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v24

    iget-object v6, v1, Lcom/bytedance/apm6/disk/e;->y:Lcom/bytedance/apm/listener/e;

    iget-object v7, v1, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v7}, Lcom/bytedance/apm6/disk/config/a;->getDiskThresholdBytes()J

    move-result-wide v18

    move-object/from16 v17, v6

    move-wide/from16 v20, v11

    invoke-interface/range {v17 .. v24}, Lcom/bytedance/apm/listener/e;->onDetectException(JJLjava/util/List;Ljava/util/List;Ljava/util/List;)V

    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/disk/e;->b()Landroid/util/Pair;

    move-result-object v6

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm6/disk/e;->c()J

    move-result-wide v7

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v17

    if-eqz v17, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    new-instance v0, Lcom/bytedance/apm6/disk/d;

    iget-object v3, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    iget-object v3, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    new-instance v3, Ljava/math/BigDecimal;

    invoke-direct {v3, v13, v14}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-direct {v1, v7, v8, v3}, Lcom/bytedance/apm6/disk/e;->a(JLjava/math/BigDecimal;)F

    move-result v3

    move-wide/from16 v17, v7

    float-to-double v6, v3

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm/util/ak;)Lorg/json/JSONArray;

    move-result-object v25

    move-object/from16 v3, p2

    invoke-virtual {v1, v3}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm/util/ak;)Lorg/json/JSONArray;

    move-result-object v26

    move-object/from16 v3, p3

    invoke-virtual {v1, v3}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm/util/ak;)Lorg/json/JSONArray;

    move-result-object v27

    move-object/from16 v3, p4

    invoke-direct {v1, v3, v11, v12}, Lcom/bytedance/apm6/disk/e;->a(Ljava/util/List;J)Lorg/json/JSONArray;

    move-result-object v28

    move-object v8, v0

    move-wide v11, v4

    move-wide/from16 v23, v6

    invoke-direct/range {v8 .. v28}, Lcom/bytedance/apm6/disk/d;-><init>(JJJJJJJDLorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    const-string v3, "error"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x0

    return-object v2
.end method

.method private a(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    return-object p0
.end method

.method private static varargs a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "getDeclaredMethod"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, [Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;

    invoke-virtual {p0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Ljava/lang/String;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;Ljava/util/List;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$c;",
            ">;"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/bytedance/apm6/disk/e$c;

    const/4 v13, 0x0

    invoke-direct {v2, v8, v13}, Lcom/bytedance/apm6/disk/e$c;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    invoke-static {v2, v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lcom/bytedance/apm6/disk/e$c;

    invoke-direct {v0, v8, v13}, Lcom/bytedance/apm6/disk/e$c;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    iput-object v0, v2, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_11

    array-length v3, v0

    if-nez v3, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    array-length v0, v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;I)I

    new-instance v14, Ljava/util/LinkedList;

    invoke-direct {v14}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v14, v2}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {v14}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {v14}, Ljava/util/LinkedList;->size()I

    move-result v15

    const/16 v16, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v15, :cond_2

    invoke-virtual {v14}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/bytedance/apm6/disk/e$c;

    if-nez v7, :cond_3

    move-object v0, v11

    move-object v1, v12

    move-object v11, v14

    move/from16 v17, v15

    move v12, v6

    goto/16 :goto_9

    :cond_3
    invoke-static {v7}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;

    move-result-object v5

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {v8, v3}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_8

    :cond_4
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_8

    move-object/from16 p1, v14

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-direct {v8, v13, v14}, Lcom/bytedance/apm6/disk/e;->b(J)Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v4, Lcom/bytedance/apm6/disk/e$b;

    const/16 v17, 0x1

    move-object v0, v4

    move-object/from16 v18, v12

    move-wide v11, v1

    move-object/from16 v1, p0

    move-object v2, v5

    move-object/from16 v19, v3

    move-object v11, v4

    move-wide v3, v13

    move-object v12, v5

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/disk/e$b;-><init>(Lcom/bytedance/apm6/disk/e;Ljava/lang/String;JI)V

    move-object/from16 v5, p2

    invoke-virtual {v5, v11}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    goto :goto_1

    :cond_5
    move-object/from16 v19, v3

    move-object/from16 v18, v12

    move-object v12, v5

    move-object/from16 v5, p2

    :goto_1
    iget-object v0, v7, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    if-nez v0, :cond_6

    move-object/from16 v11, p1

    move-object/from16 v0, p5

    move v12, v6

    goto :goto_3

    :cond_6
    iget-object v0, v7, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-virtual {v0, v13, v14, v10, v9}, Lcom/bytedance/apm6/disk/e$c;->appendChildInfo(JLcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;)V

    iget-object v0, v7, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-static {v0}, Lcom/bytedance/apm6/disk/e$c;->c(Lcom/bytedance/apm6/disk/e$c;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-direct {v8, v0, v1}, Lcom/bytedance/apm6/disk/e;->c(J)J

    move-result-wide v20

    const-wide/16 v0, 0x0

    cmp-long v2, v20, v0

    if-lez v2, :cond_7

    invoke-virtual {v8, v13, v14}, Lcom/bytedance/apm6/disk/e;->a(J)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v11, Lcom/bytedance/apm6/disk/e$d;

    int-to-long v3, v15

    const/4 v7, 0x0

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v2, v12

    move v5, v7

    move v12, v6

    move-wide/from16 v6, v20

    invoke-direct/range {v0 .. v7}, Lcom/bytedance/apm6/disk/e$d;-><init>(Lcom/bytedance/apm6/disk/e;Ljava/lang/String;JIJ)V

    invoke-virtual {v10, v11}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    goto :goto_2

    :cond_7
    move v12, v6

    :goto_2
    move-object/from16 v11, p1

    move-object/from16 v0, p5

    :goto_3
    move/from16 v17, v15

    move-object/from16 v1, v18

    goto/16 :goto_9

    :cond_8
    move-wide v0, v1

    move-object/from16 v19, v3

    move-object/from16 v18, v12

    move-object/from16 p1, v14

    move v12, v6

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    move-wide v3, v0

    move-object/from16 v0, p5

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move-object/from16 v1, v18

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    move-object/from16 v1, v18

    :goto_4
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_e

    array-length v5, v2

    if-nez v5, :cond_a

    goto :goto_7

    :cond_a
    array-length v5, v2

    invoke-static {v7, v5}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;I)I

    array-length v5, v2

    const/4 v6, 0x0

    :goto_5
    if-ge v6, v5, :cond_d

    aget-object v11, v2, v6

    new-instance v13, Lcom/bytedance/apm6/disk/e$c;

    const/4 v14, 0x0

    invoke-direct {v13, v8, v14}, Lcom/bytedance/apm6/disk/e$c;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    iput-object v7, v13, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-static {v7}, Lcom/bytedance/apm6/disk/e$c;->c(Lcom/bytedance/apm6/disk/e$c;)Z

    move-result v14

    if-nez v14, :cond_b

    move/from16 v17, v15

    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-direct {v8, v14, v15}, Lcom/bytedance/apm6/disk/e;->c(J)J

    move-result-wide v14

    cmp-long v11, v14, v3

    if-lez v11, :cond_c

    const/4 v11, 0x1

    invoke-static {v13, v11}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;Z)Z

    invoke-static {v13, v14, v15}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;J)J

    goto :goto_6

    :cond_b
    move/from16 v17, v15

    :cond_c
    :goto_6
    move-object/from16 v11, p1

    invoke-virtual {v11, v13}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move-object/from16 p1, v11

    move/from16 v15, v17

    goto :goto_5

    :cond_d
    move-object/from16 v11, p1

    move/from16 v17, v15

    goto :goto_9

    :cond_e
    :goto_7
    move-object/from16 v11, p1

    move/from16 v17, v15

    iget-object v2, v7, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-virtual {v2, v3, v4, v10, v9}, Lcom/bytedance/apm6/disk/e$c;->appendChildInfo(JLcom/bytedance/apm/util/ak;Lcom/bytedance/apm/util/ak;)V

    goto :goto_9

    :cond_f
    :goto_8
    move-object v0, v11

    move-object v1, v12

    move-object v11, v14

    move/from16 v17, v15

    move v12, v6

    iget-object v2, v7, Lcom/bytedance/apm6/disk/e$c;->parent:Lcom/bytedance/apm6/disk/e$c;

    invoke-static {v2}, Lcom/bytedance/apm6/disk/e$c;->b(Lcom/bytedance/apm6/disk/e$c;)I

    :goto_9
    add-int/lit8 v6, v12, 0x1

    move-object v12, v1

    move-object v14, v11

    move/from16 v15, v17

    const/4 v13, 0x0

    move-object v11, v0

    goto/16 :goto_0

    :cond_10
    move-object v1, v12

    return-object v1

    :cond_11
    :goto_a
    move-object v0, v13

    return-object v0
.end method

.method private a(Ljava/util/List;J)Lorg/json/JSONArray;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;J)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p2, p3}, Ljava/math/BigDecimal;-><init>(J)V

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {p0, p3}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e$a;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iput v2, p3, Lcom/bytedance/apm6/disk/e$a;->sizeRate:F

    goto :goto_1

    :cond_0
    iget-wide v3, p3, Lcom/bytedance/apm6/disk/e$a;->size:J

    invoke-direct {p0, v3, v4, v0}, Lcom/bytedance/apm6/disk/e;->a(JLjava/math/BigDecimal;)F

    move-result v1

    iput v1, p3, Lcom/bytedance/apm6/disk/e$a;->sizeRate:F

    :goto_1
    iget-object v1, p3, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {p0, v3}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e$a;)Z

    move-result v4

    if-eqz v4, :cond_1

    iput v2, v3, Lcom/bytedance/apm6/disk/e$a;->sizeRate:F

    goto :goto_2

    :cond_1
    iget-wide v4, v3, Lcom/bytedance/apm6/disk/e$a;->size:J

    invoke-direct {p0, v4, v5, v0}, Lcom/bytedance/apm6/disk/e;->a(JLjava/math/BigDecimal;)F

    move-result v4

    iput v4, v3, Lcom/bytedance/apm6/disk/e$a;->sizeRate:F

    goto :goto_2

    :cond_2
    invoke-virtual {p3}, Lcom/bytedance/apm6/disk/e$a;->toJson()Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_3
    return-object p2

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Ljava/io/File;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-direct {p0, v2, p2}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;Ljava/util/List;)J

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private a(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$c;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/disk/e$c;

    invoke-static {v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v0, v0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->u:J

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-wide v0, v0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->v:J

    goto :goto_0

    :cond_3
    invoke-static {v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->j:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-wide v0, v0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->w:J

    goto :goto_0

    :cond_4
    invoke-static {v0}, Lcom/bytedance/apm6/disk/e$c;->a(Lcom/bytedance/apm6/disk/e$c;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->l:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-wide v0, v0, Lcom/bytedance/apm6/disk/e$c;->size:J

    iput-wide v0, p0, Lcom/bytedance/apm6/disk/e;->x:J

    goto :goto_0

    :cond_5
    return-void
.end method

.method private a(Lcom/bytedance/apm6/disk/e$a;)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e;->q:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p1, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/e;J)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/disk/e;->b(J)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/io/File;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e;->q:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e;->q:Ljava/util/List;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private b(Ljava/io/File;)J
    .locals 6

    const-wide/16 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    array-length v2, p1

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0, v4}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;)J

    move-result-wide v4

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-wide v0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-wide v0
.end method

.method private b(Ljava/io/File;Ljava/util/List;)J
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;)J"
        }
    .end annotation

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v2}, Lcom/bytedance/apm6/disk/config/a;->getFileThresholdBytes()J

    move-result-wide v5

    cmp-long v2, v0, v5

    if-gez v2, :cond_1

    return-wide v0

    :cond_1
    new-instance v2, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {v2, p0, v4}, Lcom/bytedance/apm6/disk/e$a;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    iput-boolean v3, v2, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    iput-wide v0, v2, Lcom/bytedance/apm6/disk/e$a;->size:J

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-wide v0

    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_7

    array-length v5, v2

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    new-instance v5, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {v5, p0, v4}, Lcom/bytedance/apm6/disk/e$a;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    iput-boolean v4, v5, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, v5, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    array-length p2, v2

    :goto_0
    if-ge v3, p2, :cond_6

    aget-object v4, v2, v3

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-direct {p0, v4}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_4
    invoke-direct {p0, v4, p1}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;Ljava/util/List;)J

    move-result-wide v6

    add-long/2addr v0, v6

    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    iput-wide v0, v5, Lcom/bytedance/apm6/disk/e$a;->size:J

    :cond_7
    :goto_2
    return-wide v0
.end method

.method private b()Landroid/util/Pair;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x1a

    const-string v2, "storage"

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x400

    const-wide/16 v7, 0x3e8

    if-lt v0, v1, :cond_2

    :try_start_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "storagestats"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/StorageStatsManager;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/storage/StorageManager;

    invoke-virtual {v1}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide v9, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/storage/StorageVolume;

    invoke-virtual {v11}, Landroid/os/storage/StorageVolume;->getUuid()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_0

    sget-object v11, Landroid/os/storage/StorageManager;->UUID_DEFAULT:Ljava/util/UUID;

    goto :goto_1

    :cond_0
    invoke-static {v11}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v11

    :goto_1
    invoke-virtual {v0, v11}, Landroid/app/usage/StorageStatsManager;->getTotalBytes(Ljava/util/UUID;)J

    move-result-wide v12

    add-long/2addr v3, v12

    invoke-virtual {v1, v11}, Landroid/os/storage/StorageManager;->getAllocatableBytes(Ljava/util/UUID;)J

    move-result-wide v11

    add-long/2addr v9, v11

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/util/Pair;

    div-long/2addr v3, v7

    div-long/2addr v3, v7

    mul-long v3, v3, v5

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    div-long/2addr v9, v7

    div-long/2addr v9, v7

    mul-long v9, v9, v5

    mul-long v9, v9, v5

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v1, 0x18

    const-string v9, "getPathFile"

    const/4 v10, 0x0

    if-lt v0, v1, :cond_5

    :try_start_2
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    invoke-virtual {v0}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    return-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-wide v1, v3

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/storage/StorageVolume;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    new-array v13, v10, [Ljava/lang/Class;

    invoke-static {v12, v9, v13}, Lcom/bytedance/apm6/disk/e;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    new-array v13, v10, [Ljava/lang/Object;

    invoke-virtual {v12, v11, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v12

    add-long/2addr v3, v12

    invoke-virtual {v11}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v11

    add-long/2addr v1, v11

    goto :goto_2

    :cond_4
    new-instance v0, Landroid/util/Pair;

    div-long/2addr v3, v7

    div-long/2addr v3, v7

    mul-long v3, v3, v5

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    div-long/2addr v1, v7

    div-long/2addr v1, v7

    mul-long v1, v1, v5

    mul-long v1, v1, v5

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_5
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getVolumes"

    new-array v5, v10, [Ljava/lang/Class;

    invoke-static {v1, v2, v5}, Lcom/bytedance/apm6/disk/e;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v10, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-wide v1, v3

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    new-array v7, v10, [Ljava/lang/Class;

    invoke-static {v6, v9, v7}, Lcom/bytedance/apm6/disk/e;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v10, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v6

    add-long/2addr v1, v6

    invoke-virtual {v5}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_3

    :cond_6
    new-instance v0, Landroid/util/Pair;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v0

    :catchall_0
    new-instance v0, Landroid/util/Pair;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm6/util/d;->getTotalStorageSize(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/apm6/util/d;->getTotalStorageSize(Ljava/lang/String;)J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm6/util/d;->getAvailableStorage(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    return-object p0
.end method

.method private static b(Lcom/bytedance/apm/util/ak;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/util/ak<",
            "+",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/disk/e$b;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e$b;->a(Lcom/bytedance/apm6/disk/e$b;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private b(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "internal"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string v2, "external"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private b(J)Z
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    const-wide v0, 0x400000000L

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private c()J
    .locals 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const-string v2, "APM-Disk"

    const-string v3, "storageStats.getAppBytes():"

    if-lt v0, v1, :cond_1

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "storagestats"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/usage/StorageStatsManager;

    const-string v6, "storage"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/storage/StorageManager;

    invoke-virtual {v6, v4}, Landroid/os/storage/StorageManager;->getUuidForPath(Ljava/io/File;)Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v6, 0x80

    invoke-virtual {v0, v1, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v5, v4, v0}, Landroid/app/usage/StorageStatsManager;->queryStatsForUid(Ljava/util/UUID;I)Landroid/app/usage/StorageStats;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/usage/StorageStats;->getAppBytes()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {v0}, Landroid/app/usage/StorageStats;->getAppBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;)J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e;->d()J

    move-result-wide v5

    add-long/2addr v5, v0

    iget-wide v7, p0, Lcom/bytedance/apm6/disk/e;->u:J

    add-long/2addr v5, v7

    iget-wide v7, p0, Lcom/bytedance/apm6/disk/e;->v:J

    add-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e;->d()J

    move-result-wide v2

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/bytedance/apm6/disk/e;->u:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/bytedance/apm6/disk/e;->v:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-long/2addr v0, v2

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private c(J)J
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    iget-object p1, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {p1}, Lcom/bytedance/apm6/disk/config/a;->getOutdatedIntervalMs()J

    move-result-wide p1

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    const-wide p1, 0xea515a000L

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    return-wide v0

    :cond_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method static synthetic c(Lcom/bytedance/apm6/disk/e;)Lcom/bytedance/apm6/disk/config/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    return-object p0
.end method

.method private c(Ljava/io/File;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e;->a(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const-string v1, "custom"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    new-instance v0, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {v0, p0, v2}, Lcom/bytedance/apm6/disk/e$a;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    iput-wide v3, v0, Lcom/bytedance/apm6/disk/e$a;->size:J

    iput-object v1, v0, Lcom/bytedance/apm6/disk/e$a;->reportType:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    new-instance v0, Lcom/bytedance/apm6/disk/e$a;

    invoke-direct {v0, p0, v2}, Lcom/bytedance/apm6/disk/e$a;-><init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    iput-object v1, v0, Lcom/bytedance/apm6/disk/e$a;->reportType:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/apm6/disk/e$a;->size:J

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private c(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e;->r:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/disk/e;->r:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2, p1}, Lcom/bytedance/apm6/disk/e;->c(Ljava/io/File;Ljava/util/List;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private d()J
    .locals 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const-wide/16 v2, 0x0

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getExternalMediaDirs()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v5, v0, v4

    invoke-direct {p0, v5}, Lcom/bytedance/apm6/disk/e;->b(Ljava/io/File;)J

    move-result-wide v5

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-wide v2
.end method

.method private e()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm6/disk/e;->s:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/disk/e;->s:Z

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v1

    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/apm6/disk/e;->i:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/apm6/disk/e;->j:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/bytedance/apm6/disk/e;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/apm6/disk/e;->k:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm6/disk/e;->l:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iput-boolean v0, p0, Lcom/bytedance/apm6/disk/e;->m:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/disk/e;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/disk/e;->h:Lcom/bytedance/apm6/disk/e;

    return-object v0
.end method


# virtual methods
.method a(Lcom/bytedance/apm6/disk/config/a;)Lcom/bytedance/apm6/disk/d;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/apm6/disk/e;->m:Z

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    iput-object p1, p0, Lcom/bytedance/apm6/disk/e;->t:Lcom/bytedance/apm6/disk/config/a;

    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e;->e()V

    invoke-virtual {p1}, Lcom/bytedance/apm6/disk/config/a;->getIgnoredRelativePaths()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm6/disk/e;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/disk/e;->q:Ljava/util/List;

    invoke-virtual {p1}, Lcom/bytedance/apm6/disk/config/a;->getCustomRelativePaths()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e;->r:Ljava/util/List;

    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e;->a()Lcom/bytedance/apm6/disk/d;

    move-result-object p1

    return-object p1
.end method

.method a(Lcom/bytedance/apm/util/ak;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm6/disk/e$b;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/disk/e$b;

    invoke-virtual {v1}, Lcom/bytedance/apm6/disk/e$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method a(J)Z
    .locals 3

    const-wide/32 v0, 0x6400000

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    const-wide v0, 0x400000000L

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setListener(Lcom/bytedance/apm/listener/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e;->y:Lcom/bytedance/apm/listener/e;

    return-void
.end method

.class public Lcom/bytedance/apm/battery/dao/tmp/a;
.super Lcom/bytedance/apm/battery/dao/a;
.source "BatteryTmpLogDao.java"

# interfaces
.implements Lcom/bytedance/apm/battery/dao/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/apm/battery/dao/a<",
        "Lcom/bytedance/apm/entity/b;",
        ">;",
        "Lcom/bytedance/apm/battery/dao/a$a<",
        "Lcom/bytedance/apm/entity/b;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile b:Lcom/bytedance/apm/battery/dao/tmp/a; = null

.field private static c:Ljava/lang/String; = "_id <= ? "

.field private static final d:[Ljava/lang/String;

.field private static e:Ljava/lang/String;

.field private static f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const-string v0, "_id"

    const-string v1, "front"

    const-string v2, "type"

    const-string v3, "timestamp"

    const-string v4, "accumulation"

    const-string/jumbo v5, "version_id"

    const-string v6, "source"

    const-string v7, "status"

    const-string v8, "scene"

    const-string v9, "process"

    const-string v10, "main_process"

    const-string v11, "sid"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->d:[Ljava/lang/String;

    const-string v0, "main_process = 1 AND delete_flag = 0"

    sput-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->e:Ljava/lang/String;

    const-string v0, "main_process = 0 AND delete_flag = 0 AND timestamp <= ? "

    sput-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->f:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/dao/a;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/battery/dao/tmp/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->b:Lcom/bytedance/apm/battery/dao/tmp/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/battery/dao/tmp/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/battery/dao/tmp/a;->b:Lcom/bytedance/apm/battery/dao/tmp/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/battery/dao/tmp/a;

    invoke-direct {v1}, Lcom/bytedance/apm/battery/dao/tmp/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm/battery/dao/tmp/a;->b:Lcom/bytedance/apm/battery/dao/tmp/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->b:Lcom/bytedance/apm/battery/dao/tmp/a;

    return-object v0
.end method


# virtual methods
.method public get(Lcom/bytedance/apm/battery/dao/a$b;)Lcom/bytedance/apm/entity/b;
    .locals 23

    move-object/from16 v0, p1

    const-string v1, "_id"

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "front"

    invoke-virtual {v0, v3}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string v5, "type"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v5, "timestamp"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v5, "accumulation"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    const-string/jumbo v5, "version_id"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v5, "source"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v5, "status"

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/battery/dao/a$b;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "scene"

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/battery/dao/a$b;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v7, "main_process"

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/battery/dao/a$b;->getInt(Ljava/lang/String;)I

    move-result v7

    move/from16 v17, v7

    const-string v7, "process"

    invoke-virtual {v0, v7}, Lcom/bytedance/apm/battery/dao/a$b;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v0, Lcom/bytedance/apm/entity/b;

    const/16 v18, 0x0

    move-wide/from16 v19, v1

    const-wide/16 v21, 0x0

    cmp-long v2, v3, v21

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    cmp-long v3, v5, v21

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    move-object v6, v0

    move-object v5, v7

    move/from16 v4, v17

    move v7, v2

    move-wide v1, v11

    move v11, v3

    move-object/from16 v12, v16

    invoke-direct/range {v6 .. v15}, Lcom/bytedance/apm/entity/b;-><init>(ZJLjava/lang/String;ZLjava/lang/String;JLjava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/bytedance/apm/entity/b;->setProcessName(Ljava/lang/String;)V

    move-wide/from16 v5, v19

    invoke-virtual {v0, v5, v6}, Lcom/bytedance/apm/entity/b;->setId(J)V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/entity/b;->setVersionId(J)V

    const/4 v1, 0x1

    if-ne v4, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lcom/bytedance/apm/entity/b;->setMainProcess(Z)V

    const-string v1, "sid"

    move-object v2, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/battery/dao/a$b;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/bytedance/apm/entity/b;->setStartUuid(Ljava/lang/String;)V

    return-object v2
.end method

.method public bridge synthetic get(Lcom/bytedance/apm/battery/dao/a$b;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/battery/dao/tmp/a;->get(Lcom/bytedance/apm/battery/dao/a$b;)Lcom/bytedance/apm/entity/b;

    move-result-object p1

    return-object p1
.end method

.method public getColumns()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/battery/dao/tmp/a;->d:[Ljava/lang/String;

    return-object v0
.end method

.method public getContentValues(Lcom/bytedance/apm/entity/b;)Landroid/content/ContentValues;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "front"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "source"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "type"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "accumulation"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getVersionId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "version_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isStatus()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "scene"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getScene()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isMainProcess()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "main_process"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "process"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "sid"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic getContentValues(Ljava/lang/Object;)Landroid/content/ContentValues;
    .locals 0

    check-cast p1, Lcom/bytedance/apm/entity/b;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/battery/dao/tmp/a;->getContentValues(Lcom/bytedance/apm/entity/b;)Landroid/content/ContentValues;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized getLogs(ZJ)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZJ)",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/entity/b;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_0

    :try_start_0
    sget-object p1, Lcom/bytedance/apm/battery/dao/tmp/a;->e:Ljava/lang/String;

    const-string p2, "_id"

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p2, p0}, Lcom/bytedance/apm/battery/dao/tmp/a;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/battery/dao/a$a;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/bytedance/apm/battery/dao/tmp/a;->f:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, v0, p3

    const-string p2, "_id"

    invoke-virtual {p0, p1, v0, p2, p0}, Lcom/bytedance/apm/battery/dao/tmp/a;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/apm/battery/dao/a$a;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getTableName()Ljava/lang/String;
    .locals 1

    const-string v0, "t_battery"

    return-object v0
.end method

.method public declared-synchronized saveLog(Lcom/bytedance/apm/entity/b;)J
    .locals 9

    monitor-enter p0

    const-wide/16 v0, -0x1

    if-nez p1, :cond_0

    monitor-exit p0

    return-wide v0

    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "front"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isFront()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "source"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getSource()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "type"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "timestamp"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getTime()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v3, "accumulation"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getAccumulation()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string/jumbo v3, "version_id"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getVersionId()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v3, "status"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isStatus()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "scene"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getScene()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "main_process"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->isMainProcess()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    :goto_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "process"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "sid"

    invoke-virtual {p1}, Lcom/bytedance/apm/entity/b;->getStartUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/bytedance/apm/battery/dao/tmp/a;->insert(Landroid/content/ContentValues;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :catch_0
    monitor-exit p0

    return-wide v0
.end method

.method public declared-synchronized updateDeleteFlag(J)V
    .locals 4

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "delete_flag"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    sget-object v1, Lcom/bytedance/apm/battery/dao/tmp/a;->c:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v2, p2

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/apm/battery/dao/tmp/a;->update(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

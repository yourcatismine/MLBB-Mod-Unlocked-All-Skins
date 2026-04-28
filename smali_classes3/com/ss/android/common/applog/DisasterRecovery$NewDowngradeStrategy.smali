.class Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;
.super Ljava/lang/Object;
.source "DisasterRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/DisasterRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NewDowngradeStrategy"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;
    }
.end annotation


# static fields
.field private static final MAX_INTERVAL_DOWN_GRADE:J = 0xa4cb80L

.field private static final MAX_INTERVAL_UP_GRADE:J = 0x1b7740L


# instance fields
.field private final TABLE_INTERVAL_COUNT:[[J

.field private mDowngradeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ss/android/common/applog/DisasterRecovery;


# direct methods
.method private constructor <init>(Lcom/ss/android/common/applog/DisasterRecovery;)V
    .locals 3

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->this$0:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x5

    new-array p1, p1, [[J

    const/4 v0, 0x3

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    aput-object v1, p1, v2

    new-array v1, v0, [J

    fill-array-data v1, :array_1

    const/4 v2, 0x1

    aput-object v1, p1, v2

    new-array v1, v0, [J

    fill-array-data v1, :array_2

    const/4 v2, 0x2

    aput-object v1, p1, v2

    new-array v1, v0, [J

    fill-array-data v1, :array_3

    aput-object v1, p1, v0

    new-array v0, v0, [J

    fill-array-data v0, :array_4

    const/4 v1, 0x4

    aput-object v0, p1, v1

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->TABLE_INTERVAL_COUNT:[[J

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    return-void

    :array_0
    .array-data 8
        0x1d4c0
        0x0
        0xc
    .end array-data

    :array_1
    .array-data 8
        0x1d4c0
        0x5
        0x1
    .end array-data

    :array_2
    .array-data 8
        0x3a980
        0x5
        0x1
    .end array-data

    :array_3
    .array-data 8
        0x75300
        0x4
        0x1
    .end array-data

    :array_4
    .array-data 8
        0xea600
        0x2
        0x1
    .end array-data
.end method

.method synthetic constructor <init>(Lcom/ss/android/common/applog/DisasterRecovery;Lcom/ss/android/common/applog/DisasterRecovery$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;-><init>(Lcom/ss/android/common/applog/DisasterRecovery;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized handleException(I[Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    monitor-enter p0

    :try_start_0
    instance-of v0, p3, Lcom/bytedance/common/utility/d;

    if-eqz v0, :cond_3

    check-cast p3, Lcom/bytedance/common/utility/d;

    invoke-virtual {p3}, Lcom/bytedance/common/utility/d;->getResponseCode()I

    move-result p3

    const/16 v0, 0x1f4

    if-lt p3, v0, :cond_3

    const/16 v0, 0x258

    if-ge p3, v0, :cond_3

    aget-object p1, p2, p1

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p3, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    iget v0, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    iget-object v1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->TABLE_INTERVAL_COUNT:[[J

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    if-ge v0, v1, :cond_2

    iget v0, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    add-int/2addr v0, v2

    iput v0, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    iput v2, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I

    iput v3, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastSendTime:J

    iput-wide v0, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastGradeChangeTime:J

    iget-object v2, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->this$0:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-static {v2}, Lcom/ss/android/common/applog/DisasterRecovery;->access$100(Lcom/ss/android/common/applog/DisasterRecovery;)Landroid/content/Context;

    move-result-object v2

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    array-length v4, p2

    :goto_0
    if-ge v3, v4, :cond_1

    aget-object v5, p2, v3

    invoke-static {v5}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    invoke-virtual {v6, p3}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->copyMemberValue(Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_downgrade_time"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_downgrade_index"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v6, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_downgrade_time"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v2, p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_downgrade_index"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    invoke-interface {v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1

    :cond_2
    iput v3, p3, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public declared-synchronized handleSuccess(I[Ljava/lang/String;)V
    .locals 10

    monitor-enter p0

    :try_start_0
    aget-object p1, p2, p1

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget v3, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I

    int-to-long v3, v3

    iget-object v5, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->TABLE_INTERVAL_COUNT:[[J

    iget v6, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    aget-object v5, v5, v6

    const/4 v6, 0x1

    aget-wide v7, v5, v6

    cmp-long v5, v3, v7

    if-gez v5, :cond_1

    iget-wide v3, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastGradeChangeTime:J

    sub-long v3, v1, v3

    const-wide/32 v7, 0x1b7740

    cmp-long v5, v3, v7

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    iget p1, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I

    add-int/2addr p1, v6

    iput p1, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I

    goto/16 :goto_2

    :cond_1
    :goto_0
    iget v3, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    if-lez v3, :cond_4

    iget v3, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    sub-int/2addr v3, v6

    iput v3, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    iput v6, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I

    iput v6, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mContinueSuccSendCount:I

    iput-wide v1, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastSendTime:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastGradeChangeTime:J

    iget-object v3, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->this$0:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-static {v3}, Lcom/ss/android/common/applog/DisasterRecovery;->access$100(Lcom/ss/android/common/applog/DisasterRecovery;)Landroid/content/Context;

    move-result-object v3

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    array-length v4, p2

    :goto_1
    if-ge v5, v4, :cond_3

    aget-object v6, p2, v5

    invoke-static {v6}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v7, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    invoke-virtual {v7, v0}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->copyMemberValue(Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_downgrade_time"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_downgrade_index"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, v7, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_downgrade_time"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v3, p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_downgrade_index"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    invoke-interface {v3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public declared-synchronized isCanSend(Ljava/lang/String;)Z
    .locals 9

    monitor-enter p0

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastSendTime:J

    sub-long v4, v2, v4

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->TABLE_INTERVAL_COUNT:[[J

    iget v6, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    aget-object v0, v0, v6

    const/4 v6, 0x0

    aget-wide v7, v0, v6

    cmp-long v0, v4, v7

    if-ltz v0, :cond_0

    iput v1, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I

    iput-wide v2, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mLastSendTime:J

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I

    int-to-long v2, v0

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->TABLE_INTERVAL_COUNT:[[J

    iget v4, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    aget-object v0, v0, v4

    const/4 v4, 0x2

    aget-wide v4, v0, v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    iget v0, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I

    add-int/2addr v0, v1

    iput v0, p1, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mHasSendCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    monitor-exit p0

    return v6

    :cond_2
    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized registerUrl(Ljava/lang/String;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;

    invoke-direct {v0, p0}, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;-><init>(Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;)V

    iget-object v1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->this$0:Lcom/ss/android/common/applog/DisasterRecovery;

    invoke-static {v1}, Lcom/ss/android/common/applog/DisasterRecovery;->access$100(Lcom/ss/android/common/applog/DisasterRecovery;)Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_downgrade_time"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/32 v4, 0xa4cb80

    cmp-long v2, v6, v4

    if-gez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_downgrade_index"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy$DowngradeRecord;->mTableIndex:I

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_downgrade_time"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_downgrade_index"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :goto_0
    iget-object v1, p0, Lcom/ss/android/common/applog/DisasterRecovery$NewDowngradeStrategy;->mDowngradeMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

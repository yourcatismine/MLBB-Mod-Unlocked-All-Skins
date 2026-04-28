.class public Lcom/ss/android/common/app/a;
.super Ljava/lang/Object;
.source "ActivityStackManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/app/a$a;
    }
.end annotation


# static fields
.field private static a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Lcom/bytedance/common/utility/collection/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/common/utility/collection/e<",
            "Lcom/ss/android/common/app/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile c:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    new-instance v0, Lcom/bytedance/common/utility/collection/e;

    invoke-direct {v0}, Lcom/bytedance/common/utility/collection/e;-><init>()V

    sput-object v0, Lcom/ss/android/common/app/a;->b:Lcom/bytedance/common/utility/collection/e;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRecorder(Lcom/ss/android/common/app/a$a;)V
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    sget-object v0, Lcom/ss/android/common/app/a;->b:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v0, p0}, Lcom/bytedance/common/utility/collection/e;->add(Ljava/lang/Object;)V

    sget-object v0, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    invoke-interface {p0}, Lcom/ss/android/common/app/a$a;->getRecorderKey()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static buildKey(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "@"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcom/ss/android/common/app/a;->c:I

    add-int/lit8 v1, p0, 0x1

    sput v1, Lcom/ss/android/common/app/a;->c:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAliveActivitiesString()Ljava/lang/String;
    .locals 6

    sget-object v0, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    const-string v1, ""

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "|"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_3
    :goto_2
    return-object v1
.end method

.method public static getFinishedActivitiesString()Ljava/lang/String;
    .locals 7

    sget-object v0, Lcom/ss/android/common/app/a;->b:Lcom/bytedance/common/utility/collection/e;

    const-string v1, ""

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/common/utility/collection/e;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/ss/android/common/app/a;->b:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v2}, Lcom/bytedance/common/utility/collection/e;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ss/android/common/app/a$a;

    if-eqz v4, :cond_2

    sget-object v5, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    invoke-interface {v4}, Lcom/ss/android/common/app/a$a;->getRecorderKey()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v4}, Lcom/ss/android/common/app/a$a;->isFinishing()Z

    move-result v5

    if-eqz v5, :cond_2

    sget-object v5, Lcom/ss/android/common/app/a;->b:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v5}, Lcom/bytedance/common/utility/collection/e;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_1

    invoke-interface {v4}, Lcom/ss/android/common/app/a$a;->getRecorderKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "|"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-interface {v4}, Lcom/ss/android/common/app/a$a;->getRecorderKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_4
    :goto_2
    return-object v1
.end method

.method public static removeRecorder(Lcom/ss/android/common/app/a$a;)V
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    sget-object v0, Lcom/ss/android/common/app/a;->a:Ljava/util/Set;

    invoke-interface {p0}, Lcom/ss/android/common/app/a$a;->getRecorderKey()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

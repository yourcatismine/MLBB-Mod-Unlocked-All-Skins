.class public Lcom/bytedance/apm/battery/dao/a$b;
.super Ljava/lang/Object;
.source "BaseDao.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/battery/dao/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field a:Landroid/database/Cursor;

.field private final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/database/Cursor;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    iput-object p2, p0, Lcom/bytedance/apm/battery/dao/a$b;->b:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Landroid/database/Cursor;Ljava/util/HashMap;Lcom/bytedance/apm/battery/dao/a$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/battery/dao/a$b;-><init>(Landroid/database/Cursor;Ljava/util/HashMap;)V

    return-void
.end method

.method private a(Ljava/lang/String;)I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/apm/battery/dao/a$b;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method


# virtual methods
.method public getBlob(Ljava/lang/String;)[B
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public getDouble(Ljava/lang/String;)D
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method public getFloat(Ljava/lang/String;)F
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getFloat(I)F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/high16 p1, -0x40800000    # -1.0f

    return p1
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, -0x1

    return p1
.end method

.method public getLong(Ljava/lang/String;)J
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getShort(Ljava/lang/String;)S
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getShort(I)S

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, -0x1

    return p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/dao/a$b;->a:Landroid/database/Cursor;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/dao/a$b;->a(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const-string p1, ""

    return-object p1
.end method

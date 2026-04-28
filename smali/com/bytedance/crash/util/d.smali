.class public final Lcom/bytedance/crash/util/d;
.super Ljava/lang/Object;
.source "AvailableCheckUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/util/d$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/util/d$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/util/d;->a:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Lcom/bytedance/crash/util/d$a;
    .locals 4

    sget-object v0, Lcom/bytedance/crash/util/d;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/util/d$a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/util/d$a;

    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/crash/util/u;->getAvailableCheckDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/bytedance/crash/util/d$a;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v1
.end method

.method private static a(ZLjava/lang/String;II)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/crash/util/d;->a(Ljava/lang/String;)Lcom/bytedance/crash/util/d$a;

    move-result-object p1

    iget v0, p1, Lcom/bytedance/crash/util/d$a;->b:I

    if-eq p2, v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/util/d$a;->a(I)V

    :cond_0
    iget p2, p1, Lcom/bytedance/crash/util/d$a;->e:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    return-void

    :cond_1
    const/4 p2, 0x0

    if-eqz p0, :cond_2

    iget p0, p1, Lcom/bytedance/crash/util/d$a;->c:I

    add-int/2addr p0, v0

    iput p0, p1, Lcom/bytedance/crash/util/d$a;->c:I

    iget p0, p1, Lcom/bytedance/crash/util/d$a;->c:I

    if-gt p3, p0, :cond_3

    iput p2, p1, Lcom/bytedance/crash/util/d$a;->d:I

    goto :goto_0

    :cond_2
    iget p0, p1, Lcom/bytedance/crash/util/d$a;->d:I

    add-int/2addr p0, v0

    iput p0, p1, Lcom/bytedance/crash/util/d$a;->d:I

    iget p0, p1, Lcom/bytedance/crash/util/d$a;->d:I

    if-gt p3, p0, :cond_3

    iput p2, p1, Lcom/bytedance/crash/util/d$a;->c:I

    iput p2, p1, Lcom/bytedance/crash/util/d$a;->e:I

    :cond_3
    :goto_0
    invoke-virtual {p1}, Lcom/bytedance/crash/util/d$a;->a()V

    return-void
.end method

.method public static check(Ljava/lang/String;I)Z
    .locals 2

    invoke-static {p0}, Lcom/bytedance/crash/util/d;->a(Ljava/lang/String;)Lcom/bytedance/crash/util/d$a;

    move-result-object p0

    iget v0, p0, Lcom/bytedance/crash/util/d$a;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget p0, p0, Lcom/bytedance/crash/util/d$a;->b:I

    if-eq p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public static fail(Ljava/lang/String;II)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed ver "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2}, Lcom/bytedance/crash/util/d;->a(ZLjava/lang/String;II)V

    return-void
.end method

.method public static success(Ljava/lang/String;II)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0, p0, p1, p2}, Lcom/bytedance/crash/util/d;->a(ZLjava/lang/String;II)V

    return-void
.end method

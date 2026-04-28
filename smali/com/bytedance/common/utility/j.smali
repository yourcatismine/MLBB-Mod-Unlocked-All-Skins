.class public final Lcom/bytedance/common/utility/j;
.super Ljava/lang/Object;
.source "LooperPrinterUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/j$a;,
        Lcom/bytedance/common/utility/j$b;
    }
.end annotation


# static fields
.field private static final a:I = 0x5

.field private static b:I = 0x5

.field private static c:Lcom/bytedance/common/utility/j$b;

.field private static d:Lcom/bytedance/common/utility/j$a;

.field private static e:Z

.field private static f:Landroid/util/Printer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/common/utility/j$a;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/j;->d:Lcom/bytedance/common/utility/j$a;

    return-object v0
.end method

.method public static addMessageLogging(Landroid/util/Printer;)V
    .locals 1

    if-eqz p0, :cond_0

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->c:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->c:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/common/utility/j$b;->e:Z

    :cond_0
    return-void
.end method

.method static synthetic b()I
    .locals 1

    sget v0, Lcom/bytedance/common/utility/j;->b:I

    return v0
.end method

.method private static c()Landroid/util/Printer;
    .locals 2

    :try_start_0
    const-string v0, "android.os.Looper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mLogging"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Printer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getPrinters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Printer;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->a:Ljava/util/List;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static init()V
    .locals 2

    sget-boolean v0, Lcom/bytedance/common/utility/j;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/common/utility/j;->e:Z

    new-instance v0, Lcom/bytedance/common/utility/j$b;

    invoke-direct {v0}, Lcom/bytedance/common/utility/j$b;-><init>()V

    sput-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    invoke-static {}, Lcom/bytedance/common/utility/j;->c()Landroid/util/Printer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/common/utility/j;->f:Landroid/util/Printer;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->a:Ljava/util/List;

    sget-object v1, Lcom/bytedance/common/utility/j;->f:Landroid/util/Printer;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    sget-object v1, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    return-void
.end method

.method public static release()V
    .locals 2

    sget-boolean v0, Lcom/bytedance/common/utility/j;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/common/utility/j;->e:Z

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    sget-object v1, Lcom/bytedance/common/utility/j;->f:Landroid/util/Printer;

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    return-void
.end method

.method public static removeMessageLogging(Landroid/util/Printer;)V
    .locals 1

    if-eqz p0, :cond_0

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->b:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    iget-object v0, v0, Lcom/bytedance/common/utility/j$b;->b:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p0, Lcom/bytedance/common/utility/j;->c:Lcom/bytedance/common/utility/j$b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/common/utility/j$b;->d:Z

    :cond_0
    return-void
.end method

.method public static setMaxCount(I)V
    .locals 0

    sput p0, Lcom/bytedance/common/utility/j;->b:I

    return-void
.end method

.method public static setPrinterLisnter(Lcom/bytedance/common/utility/j$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/j;->d:Lcom/bytedance/common/utility/j$a;

    return-void
.end method

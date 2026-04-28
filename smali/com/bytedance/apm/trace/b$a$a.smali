.class public Lcom/bytedance/apm/trace/b$a$a;
.super Ljava/lang/Object;
.source "LaunchTrace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/trace/b$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/b$a$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/b$a$a;->a:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/b$a$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/b$a$a;->b:Z

    return p0
.end method

.method static synthetic c(Lcom/bytedance/apm/trace/b$a$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/b$a$a;->c:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/apm/trace/b$a$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/b$a$a;->d:Z

    return p0
.end method


# virtual methods
.method public build()Lcom/bytedance/apm/trace/b$a;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/trace/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/apm/trace/b$a;-><init>(Lcom/bytedance/apm/trace/b$a$a;Lcom/bytedance/apm/trace/b$1;)V

    return-object v0
.end method

.method public detectBinder()Lcom/bytedance/apm/trace/b$a$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a$a;->c:Z

    return-object p0
.end method

.method public detectLock()Lcom/bytedance/apm/trace/b$a$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a$a;->b:Z

    return-object p0
.end method

.method public detectLongSleep()Lcom/bytedance/apm/trace/b$a$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a$a;->a:Z

    return-object p0
.end method

.method public detectOneMinLock()Lcom/bytedance/apm/trace/b$a$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a$a;->d:Z

    return-object p0
.end method

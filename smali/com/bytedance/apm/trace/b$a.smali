.class public Lcom/bytedance/apm/trace/b$a;
.super Ljava/lang/Object;
.source "LaunchTrace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/trace/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/b$a$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Z


# direct methods
.method private constructor <init>(Lcom/bytedance/apm/trace/b$a$a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm/trace/b$a$a;->a(Lcom/bytedance/apm/trace/b$a$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->a:Z

    invoke-static {p1}, Lcom/bytedance/apm/trace/b$a$a;->b(Lcom/bytedance/apm/trace/b$a$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->b:Z

    invoke-static {p1}, Lcom/bytedance/apm/trace/b$a$a;->c(Lcom/bytedance/apm/trace/b$a$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->c:Z

    invoke-static {p1}, Lcom/bytedance/apm/trace/b$a$a;->d(Lcom/bytedance/apm/trace/b$a$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/trace/b$a;->d:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/trace/b$a$a;Lcom/bytedance/apm/trace/b$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/b$a;-><init>(Lcom/bytedance/apm/trace/b$a$a;)V

    return-void
.end method


# virtual methods
.method public isDetectBinder()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->c:Z

    return v0
.end method

.method public isDetectLock()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->b:Z

    return v0
.end method

.method public isDetectLongSleep()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->a:Z

    return v0
.end method

.method public isDetectOneMinLock()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/b$a;->d:Z

    return v0
.end method

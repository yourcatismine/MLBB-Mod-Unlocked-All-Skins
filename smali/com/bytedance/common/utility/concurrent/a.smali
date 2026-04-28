.class public Lcom/bytedance/common/utility/concurrent/a;
.super Ljava/lang/Object;
.source "AsyncTaskUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/concurrent/a$b;,
        Lcom/bytedance/common/utility/concurrent/a$a;
    }
.end annotation


# static fields
.field static final a:Lcom/bytedance/common/utility/concurrent/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/common/utility/concurrent/a$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/common/utility/concurrent/a$b;-><init>(Lcom/bytedance/common/utility/concurrent/a$1;)V

    sput-object v0, Lcom/bytedance/common/utility/concurrent/a;->a:Lcom/bytedance/common/utility/concurrent/a$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs executeAsyncTask(Landroid/os/AsyncTask;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/AsyncTask<",
            "TT;**>;[TT;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/common/utility/concurrent/a;->a:Lcom/bytedance/common/utility/concurrent/a$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/common/utility/concurrent/a$a;->executeAsyncTask(Landroid/os/AsyncTask;[Ljava/lang/Object;)V

    return-void
.end method

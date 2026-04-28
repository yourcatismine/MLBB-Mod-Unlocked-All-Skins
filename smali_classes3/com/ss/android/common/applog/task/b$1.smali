.class Lcom/ss/android/common/applog/task/b$1;
.super Ljava/lang/Object;
.source "TaskModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/b;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/common/applog/task/b;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/task/b;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/b$1;->a:Lcom/ss/android/common/applog/task/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/task/b$1;->a:Lcom/ss/android/common/applog/task/b;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/b;->a(Lcom/ss/android/common/applog/task/b;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/b$1;->a:Lcom/ss/android/common/applog/task/b;

    invoke-virtual {v1, v0}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToDb(Lcom/ss/android/common/applog/task/d;)V

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/b$1;->a:Lcom/ss/android/common/applog/task/b;

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    return-void
.end method

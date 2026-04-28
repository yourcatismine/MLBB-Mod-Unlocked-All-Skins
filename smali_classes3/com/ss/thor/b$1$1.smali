.class Lcom/ss/thor/b$1$1;
.super Ljava/lang/Object;
.source "Thor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/thor/b$1;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Runnable;

.field final synthetic b:Lcom/ss/thor/b$1;


# direct methods
.method constructor <init>(Lcom/ss/thor/b$1;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/thor/b$1$1;->b:Lcom/ss/thor/b$1;

    iput-object p2, p0, Lcom/ss/thor/b$1$1;->a:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/ss/thor/b$1$1;->b:Lcom/ss/thor/b$1;

    iget v0, v0, Lcom/ss/thor/b$1;->a:I

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/ss/thor/b$1$1;->a:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

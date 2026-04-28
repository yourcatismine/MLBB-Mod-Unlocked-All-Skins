.class final Lcom/ss/android/deviceregister/utils/c$a;
.super Ljava/lang/Object;
.source "GaidGetUitls.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/deviceregister/utils/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/deviceregister/utils/c$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 3

    new-instance v0, Lcom/bytedance/common/utility/concurrent/e;

    iget-object v1, p0, Lcom/ss/android/deviceregister/utils/c$a;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/bytedance/common/utility/concurrent/e;-><init>(Ljava/lang/Runnable;Ljava/lang/String;Z)V

    invoke-virtual {v0}, Lcom/bytedance/common/utility/concurrent/e;->start()V

    return-void
.end method

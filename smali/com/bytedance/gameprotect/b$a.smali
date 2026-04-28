.class final Lcom/bytedance/gameprotect/b$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/gameprotect/b;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Ltt/g/p/f/n/l;->a()Ltt/g/p/f/n/l;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/gameprotect/j;->b()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ltt/g/p/f/n/l;->a(Landroid/content/Context;)V

    return-void
.end method

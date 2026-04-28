.class final Lcom/bytedance/gameprotect/h$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/gameprotect/h;->a(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/gameprotect/IEmulatorCallback;


# direct methods
.method constructor <init>(Lcom/bytedance/gameprotect/IEmulatorCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/gameprotect/h$a;->a:Lcom/bytedance/gameprotect/IEmulatorCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/gameprotect/h;->a()Lcom/bytedance/gameprotect/h;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/gameprotect/h$a;->a:Lcom/bytedance/gameprotect/IEmulatorCallback;

    invoke-static {v0, v1}, Lcom/bytedance/gameprotect/h;->a(Lcom/bytedance/gameprotect/h;Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    return-void
.end method

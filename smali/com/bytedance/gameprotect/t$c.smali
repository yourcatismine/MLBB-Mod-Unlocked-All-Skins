.class Lcom/bytedance/gameprotect/t$c;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field private a:Landroid/view/View$OnTouchListener;

.field final synthetic b:Lcom/bytedance/gameprotect/t;


# direct methods
.method public constructor <init>(Lcom/bytedance/gameprotect/t;Landroid/view/View$OnTouchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/gameprotect/t$c;->b:Lcom/bytedance/gameprotect/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/gameprotect/t$c;->a:Landroid/view/View$OnTouchListener;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/gameprotect/t$c;->b:Lcom/bytedance/gameprotect/t;

    invoke-static {v0, p2}, Lcom/bytedance/gameprotect/t;->a(Lcom/bytedance/gameprotect/t;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/gameprotect/t$c;->b:Lcom/bytedance/gameprotect/t;

    invoke-static {v0, p2}, Lcom/bytedance/gameprotect/t;->b(Lcom/bytedance/gameprotect/t;Landroid/view/MotionEvent;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gameprotect/t$c;->a:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

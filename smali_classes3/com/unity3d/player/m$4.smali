.class final Lcom/unity3d/player/m$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unity3d/player/m;->createSoftInputView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/unity3d/player/m;


# direct methods
.method constructor <init>(Lcom/unity3d/player/m;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/m$4;->a:Lcom/unity3d/player/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    const/4 p3, 0x0

    if-eq p2, p1, :cond_0

    const/4 p1, 0x4

    if-ne p2, p1, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/unity3d/player/m$4;->a:Lcom/unity3d/player/m;

    invoke-static {p1}, Lcom/unity3d/player/m;->b(Lcom/unity3d/player/m;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p3}, Lcom/unity3d/player/m;->a(Lcom/unity3d/player/m;Ljava/lang/String;Z)V

    :cond_1
    return p3
.end method

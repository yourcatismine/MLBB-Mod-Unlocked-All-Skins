.class final Lcom/unity3d/player/UnityPlayer$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unity3d/player/UnityPlayer$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/unity3d/player/UnityPlayer$2;


# direct methods
.method constructor <init>(Lcom/unity3d/player/UnityPlayer$2;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer$2$1;->a:Lcom/unity3d/player/UnityPlayer$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer$2$1;->a:Lcom/unity3d/player/UnityPlayer$2;

    iget-object v0, v0, Lcom/unity3d/player/UnityPlayer$2;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayer;->access$1400(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/j;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/unity3d/player/UnityPlayer$2$1;->a:Lcom/unity3d/player/UnityPlayer$2;

    iget-object v0, v0, Lcom/unity3d/player/UnityPlayer$2;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayer;->access$1400(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/j;

    move-result-object v0

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer$2$1;->a:Lcom/unity3d/player/UnityPlayer$2;

    iget-object v1, v1, Lcom/unity3d/player/UnityPlayer$2;->a:Lcom/unity3d/player/UnityPlayer;

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer$2$1;->a:Lcom/unity3d/player/UnityPlayer$2;

    iget-object v2, v2, Lcom/unity3d/player/UnityPlayer$2;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-static {v2}, Lcom/unity3d/player/UnityPlayer;->access$2600(Lcom/unity3d/player/UnityPlayer;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/unity3d/player/j;->a(Landroid/view/ViewGroup;I)V

    :cond_0
    return-void
.end method

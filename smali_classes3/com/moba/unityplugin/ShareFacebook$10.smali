.class Lcom/moba/unityplugin/ShareFacebook$10;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareFacebook;->Like(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;

.field final synthetic val$m_content:Ljava/lang/String;

.field final synthetic val$m_title:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$m_title:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$m_content:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "id"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v1, v1, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "facebooklike"

    const-string v3, "layout"

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v4, v4, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v2, v2, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v2, v2, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "like_view"

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v4, v4, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/facebook/share/widget/LikeView;

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$url:Ljava/lang/String;

    sget-object v4, Lcom/facebook/share/widget/LikeView$ObjectType;->PAGE:Lcom/facebook/share/widget/LikeView$ObjectType;

    invoke-virtual {v2, v3, v4}, Lcom/facebook/share/widget/LikeView;->setObjectIdAndType(Ljava/lang/String;Lcom/facebook/share/widget/LikeView$ObjectType;)V

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v2, v2, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "fb_title"

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v4, v4, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v3, v3, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "fb_content"

    iget-object v5, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v5, v5, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v0, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$m_title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->val$m_content:Ljava/lang/String;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v2, v2, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "fb_close"

    iget-object v4, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v4, v4, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/moba/unityplugin/ShareFacebook$10;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iget-object v3, v3, Lcom/moba/unityplugin/ShareFacebook;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    new-instance v1, Lcom/moba/unityplugin/ShareFacebook$10$1;

    invoke-direct {v1, p0, v2}, Lcom/moba/unityplugin/ShareFacebook$10$1;-><init>(Lcom/moba/unityplugin/ShareFacebook$10;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Like, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShareFacebook"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

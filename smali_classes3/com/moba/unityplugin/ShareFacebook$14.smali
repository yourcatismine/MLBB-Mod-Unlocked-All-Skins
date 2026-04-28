.class Lcom/moba/unityplugin/ShareFacebook$14;
.super Ljava/util/ArrayList;
.source "ShareFacebook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareFacebook;->buildSharePhotoContent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/facebook/share/model/SharePhotoContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lcom/facebook/share/model/SharePhoto;",
        ">;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;

.field final synthetic val$photo:Lcom/facebook/share/model/SharePhoto;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;Lcom/facebook/share/model/SharePhoto;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$14;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    iput-object p2, p0, Lcom/moba/unityplugin/ShareFacebook$14;->val$photo:Lcom/facebook/share/model/SharePhoto;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p2}, Lcom/moba/unityplugin/ShareFacebook$14;->add(Ljava/lang/Object;)Z

    return-void
.end method

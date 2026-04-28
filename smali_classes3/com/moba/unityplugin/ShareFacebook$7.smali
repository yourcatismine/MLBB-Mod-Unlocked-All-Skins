.class Lcom/moba/unityplugin/ShareFacebook$7;
.super Ljava/lang/Object;
.source "ShareFacebook.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareFacebook;->stopLive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareFacebook;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareFacebook$7;->this$0:Lcom/moba/unityplugin/ShareFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "ShareFacebook"

    const-string/jumbo v0, "stopLive, stoped"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

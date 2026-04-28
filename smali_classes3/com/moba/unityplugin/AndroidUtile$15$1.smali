.class Lcom/moba/unityplugin/AndroidUtile$15$1;
.super Ljava/lang/Object;
.source "AndroidUtile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AndroidUtile$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/AndroidUtile$15;

.field final synthetic val$result:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/AndroidUtile$15;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$15$1;->this$0:Lcom/moba/unityplugin/AndroidUtile$15;

    iput-object p2, p0, Lcom/moba/unityplugin/AndroidUtile$15$1;->val$result:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/AndroidUtile$15$1;->this$0:Lcom/moba/unityplugin/AndroidUtile$15;

    iget-object v0, v0, Lcom/moba/unityplugin/AndroidUtile$15;->val$callbackGameObjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/unityplugin/AndroidUtile$15$1;->this$0:Lcom/moba/unityplugin/AndroidUtile$15;

    iget-object v1, v1, Lcom/moba/unityplugin/AndroidUtile$15;->val$callbackMethodName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/AndroidUtile$15$1;->val$result:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

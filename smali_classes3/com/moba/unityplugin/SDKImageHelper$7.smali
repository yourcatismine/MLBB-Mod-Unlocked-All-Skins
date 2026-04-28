.class Lcom/moba/unityplugin/SDKImageHelper$7;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKImageHelper;->sendMessage2Unity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$functionName:Ljava/lang/String;

.field final synthetic val$gameObject:Ljava/lang/String;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$gameObject:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$functionName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$gameObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$functionName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/SDKImageHelper$7;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

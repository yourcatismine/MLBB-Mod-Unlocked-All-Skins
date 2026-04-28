.class Lcom/moba/unityplugin/SDKImageHelper$6;
.super Ljava/lang/Object;
.source "SDKImageHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SDKImageHelper;->reportException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$className:Ljava/lang/String;

.field final synthetic val$functionName:Ljava/lang/String;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$className:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$functionName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/JavaExceptionReport;->getInstance()Lcom/moba/unityplugin/JavaExceptionReport;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$className:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$functionName:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/unityplugin/SDKImageHelper$6;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/moba/unityplugin/JavaExceptionReport;->Report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

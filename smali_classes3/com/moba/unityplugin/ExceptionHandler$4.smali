.class Lcom/moba/unityplugin/ExceptionHandler$4;
.super Ljava/lang/Object;
.source "ExceptionHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ExceptionHandler;->uninstall()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ExceptionHandler;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ExceptionHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ExceptionHandler$4;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    new-instance v0, Lcom/moba/unityplugin/UninstallException;

    const-string v1, "UninstallException"

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/UninstallException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

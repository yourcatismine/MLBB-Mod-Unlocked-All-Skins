.class Lcom/moba/unityplugin/CleanMaster$2;
.super Lcom/cleanmaster/api/IBoostListener$Stub;
.source "CleanMaster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/CleanMaster;->clean(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$ICleanListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/CleanMaster;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/CleanMaster;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-direct {p0}, Lcom/cleanmaster/api/IBoostListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onBoostFinished(I)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clean, onBoostFinished, code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CleanMaster"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/moba/unityplugin/CleanMaster;->access$6(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-interface {v0, v1, p1}, Lcom/moba/unityplugin/CleanMaster$ICleanListener;->onCleanFinished(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/CleanMaster;->access$8(Lcom/moba/unityplugin/CleanMaster;Lcom/moba/unityplugin/CleanMaster$ICleanListener;)V

    :cond_1
    return-void
.end method

.method public onBoostStart()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "CleanMaster"

    const-string v1, "clean, onBoostStart"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/moba/unityplugin/CleanMaster;->access$6(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/CleanMaster$ICleanListener;->onCleanStarted(Lcom/moba/unityplugin/CleanMaster;)V

    :cond_1
    return-void
.end method

.method public onBoosting(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clean, onBoosting, pkg: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CleanMaster"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/moba/unityplugin/CleanMaster;->access$6(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/CleanMaster$2;->this$0:Lcom/moba/unityplugin/CleanMaster;

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    invoke-interface {v0, v1, p1}, Lcom/moba/unityplugin/CleanMaster$ICleanListener;->onCleanInProgress(Lcom/moba/unityplugin/CleanMaster;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

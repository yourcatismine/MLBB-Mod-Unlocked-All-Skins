.class Lcom/moba/unityplugin/InetAddressChecker$1;
.super Ljava/lang/Thread;
.source "InetAddressChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InetAddressChecker;->check()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/InetAddressChecker;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/InetAddressChecker;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, ""

    const-string v1, "InetAddressChecker"

    const/16 v2, 0xa

    :try_start_0
    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "check, setThreadPriority Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v2}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmAddress(Lcom/moba/unityplugin/InetAddressChecker;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "http://"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fputmInetAddress(Lcom/moba/unityplugin/InetAddressChecker;Ljava/net/InetAddress;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v3}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmInetAddress(Lcom/moba/unityplugin/InetAddressChecker;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v3}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmInetAddress(Lcom/moba/unityplugin/InetAddressChecker;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v3}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmInetAddress(Lcom/moba/unityplugin/InetAddressChecker;)Ljava/net/InetAddress;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v4}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmTimeout(Lcom/moba/unityplugin/InetAddressChecker;)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v3, v4}, Ljava/net/InetAddress;->isReachable(I)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-virtual {v3}, Lcom/moba/unityplugin/InetAddressChecker;->isOnline()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    const-string v4, ", Reachable: "

    const-string v5, "check: "

    if-eqz v3, :cond_2

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iget-object v2, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v0, v3}, Lcom/moba/unityplugin/InetAddressChecker;->OnCheckResult(ZLjava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "check, address: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-static {v3}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fgetmAddress(Lcom/moba/unityplugin/InetAddressChecker;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Throwable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v1, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0, v2}, Lcom/moba/unityplugin/InetAddressChecker;->OnCheckResult(ZLjava/lang/String;Z)V

    :goto_2
    iget-object v0, p0, Lcom/moba/unityplugin/InetAddressChecker$1;->this$0:Lcom/moba/unityplugin/InetAddressChecker;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/InetAddressChecker;->-$$Nest$fputmThread(Lcom/moba/unityplugin/InetAddressChecker;Ljava/lang/Thread;)V

    return-void
.end method

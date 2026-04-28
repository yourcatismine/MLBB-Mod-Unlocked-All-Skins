.class Lcom/moba/unityplugin/DynamicSOLoader$1LibraryInfoComparator;
.super Ljava/lang/Object;
.source "DynamicSOLoader.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/DynamicSOLoader;->loadSplit()I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LibraryInfoComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/moba/unityplugin/LibraryInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/DynamicSOLoader;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/DynamicSOLoader;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/DynamicSOLoader$1LibraryInfoComparator;->this$0:Lcom/moba/unityplugin/DynamicSOLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/moba/unityplugin/LibraryInfo;Lcom/moba/unityplugin/LibraryInfo;)I
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Lcom/moba/unityplugin/LibraryInfo;->getPriority()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2}, Lcom/moba/unityplugin/LibraryInfo;->getPriority()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetmLoggable()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/DynamicSOLoader;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadSplit, compare, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/moba/unityplugin/LibraryInfo;

    check-cast p2, Lcom/moba/unityplugin/LibraryInfo;

    invoke-virtual {p0, p1, p2}, Lcom/moba/unityplugin/DynamicSOLoader$1LibraryInfoComparator;->compare(Lcom/moba/unityplugin/LibraryInfo;Lcom/moba/unityplugin/LibraryInfo;)I

    move-result p1

    return p1
.end method

.class Lcom/moba/unityplugin/Utile$2;
.super Ljava/lang/Object;
.source "Utile.java"

# interfaces
.implements Lcom/moba/unityplugin/Utile$WalkDirectoryCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Utile;->moveDirectory(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$destDir:Ljava/lang/String;

.field final synthetic val$srcDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/Utile$2;->val$srcDir:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/Utile$2;->val$destDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public forEach(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/Utile$2;->val$srcDir:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/moba/unityplugin/Utile$2;->val$destDir:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->moveFile(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    return-void
.end method

.class Lcom/moba/unityplugin/Wallpaper$1$1;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Lcom/moba/unityplugin/Wallpaper$ProgressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Wallpaper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/Wallpaper$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Wallpaper$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Wallpaper$1$1;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(F)V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/Wallpaper$1$1;->this$1:Lcom/moba/unityplugin/Wallpaper$1;

    invoke-static {v0}, Lcom/moba/unityplugin/Wallpaper$1;->access$0(Lcom/moba/unityplugin/Wallpaper$1;)Lcom/moba/unityplugin/Wallpaper;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Wallpaper;->access$1(Lcom/moba/unityplugin/Wallpaper;F)V

    return-void
.end method

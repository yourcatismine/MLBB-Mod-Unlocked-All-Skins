.class public Ltt/g/p/f/n/b0;
.super Landroid/os/AsyncTask;
.source ""


# annotations
.annotation runtime Lcom/bytedance/JProtect;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Ltt/g/p/f/n/i0;


# direct methods
.method public constructor <init>(Ltt/g/p/f/n/i0;)V
    .locals 0

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p1, p0, Ltt/g/p/f/n/b0;->a:Ltt/g/p/f/n/i0;

    return-void
.end method

.method public static a(Landroid/content/Intent;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0, p1}, Ltt/g/p/f/n/j0;->a(Landroid/content/Intent;Ljava/lang/String;)Ltt/g/p/f/n/j0;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Ltt/g/p/f/n/h0;->a(Landroid/content/Intent;Ljava/lang/String;)Ltt/g/p/f/n/h0;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    new-instance p0, Ltt/g/p/f/n/b0;

    invoke-direct {p0, v0}, Ltt/g/p/f/n/b0;-><init>(Ltt/g/p/f/n/i0;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Ltt/g/p/f/n/h0;->a(Ljava/lang/String;Ljava/lang/String;)Ltt/g/p/f/n/h0;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Ltt/g/p/f/n/b0;

    invoke-direct {p1, p0}, Ltt/g/p/f/n/b0;-><init>(Ltt/g/p/f/n/i0;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    invoke-virtual {p1, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    iget-object p1, p0, Ltt/g/p/f/n/b0;->a:Ltt/g/p/f/n/i0;

    invoke-interface {p1}, Ltt/g/p/f/n/i0;->a()I

    move-result p1

    iget-object v0, p0, Ltt/g/p/f/n/b0;->a:Ltt/g/p/f/n/i0;

    invoke-interface {v0}, Ltt/g/p/f/n/i0;->b()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ltt/g/p/f/n/b0;->a(ILorg/json/JSONObject;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public a(ILorg/json/JSONObject;)V
    .locals 1

    sget-object v0, Ltt/g/p/f/n/a0;->a:Ltt/g/p/f/n/z;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Ltt/g/p/f/n/z;->a(ILorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ltt/g/p/f/n/b0;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.class public Ltt/g/p/f/n/l;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltt/g/p/f/n/l$a;,
        Ltt/g/p/f/n/l$b;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ltt/g/p/f/n/l;
    .locals 1

    invoke-static {}, Ltt/g/p/f/n/l$a;->a()Ltt/g/p/f/n/l;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 1

    new-instance v0, Ltt/g/p/f/n/k;

    invoke-direct {v0, p1}, Ltt/g/p/f/n/k;-><init>(Landroid/content/Context;)V

    return-void
.end method

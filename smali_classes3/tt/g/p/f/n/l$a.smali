.class final Ltt/g/p/f/n/l$a;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltt/g/p/f/n/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final a:Ltt/g/p/f/n/l;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ltt/g/p/f/n/l;

    invoke-direct {v0}, Ltt/g/p/f/n/l;-><init>()V

    sput-object v0, Ltt/g/p/f/n/l$a;->a:Ltt/g/p/f/n/l;

    return-void
.end method

.method static synthetic a()Ltt/g/p/f/n/l;
    .locals 1

    sget-object v0, Ltt/g/p/f/n/l$a;->a:Ltt/g/p/f/n/l;

    return-object v0
.end method

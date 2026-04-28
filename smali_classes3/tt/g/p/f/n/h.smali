.class public Ltt/g/p/f/n/h;
.super Ljava/lang/Object;
.source ""


# instance fields
.field private a:I

.field private b:[B


# direct methods
.method constructor <init>(I[BLjava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[B",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ltt/g/p/f/n/h;->a:I

    iput-object p2, p0, Ltt/g/p/f/n/h;->b:[B

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Ltt/g/p/f/n/h;->a:I

    return v0
.end method

.method public b()[B
    .locals 1

    iget-object v0, p0, Ltt/g/p/f/n/h;->b:[B

    return-object v0
.end method

.class Lcom/ss/cgpa/c$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/cgpa/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/ss/cgpa/c;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/cgpa/c;

    const v1, 0x8f3a

    const/4 v2, 0x0

    const/16 v3, 0x64

    const/16 v4, 0x12c

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/ss/cgpa/c;-><init>(IIILcom/ss/cgpa/c$a;)V

    sput-object v0, Lcom/ss/cgpa/c$b;->a:Lcom/ss/cgpa/c;

    return-void
.end method

.method static synthetic a()Lcom/ss/cgpa/c;
    .locals 1

    sget-object v0, Lcom/ss/cgpa/c$b;->a:Lcom/ss/cgpa/c;

    return-object v0
.end method

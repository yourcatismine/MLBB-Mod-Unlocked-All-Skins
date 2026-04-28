.class public Ltt/g/p/f/n/e0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation runtime Lcom/bytedance/JProtect;
.end annotation


# instance fields
.field a:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltt/g/p/f/n/e0;->a:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "transact"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    aget-object v0, p3, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    aget-object v2, p3, v1

    check-cast v2, Landroid/os/Parcel;

    if-eq v0, v1, :cond_1

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {v2}, Landroid/os/Parcel;->dataSize()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object p1, Ltt/g/p/f/n/x;->d:Ljava/lang/String;

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ltt/g/p/f/n/m0;->a()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Landroid/os/Parcel;->dataSize()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object p1, Ltt/g/p/f/n/x;->d:Ljava/lang/String;

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ltt/g/p/f/n/m0;->a()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {p1, v1}, Ltt/g/p/f/n/b0;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/os/Parcel;->setDataPosition(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    move p1, v0

    goto :goto_1

    :catchall_1
    nop

    :goto_1
    if-lez p1, :cond_2

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    :cond_2
    :goto_2
    iget-object p1, p0, Ltt/g/p/f/n/e0;->a:Landroid/os/IBinder;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
